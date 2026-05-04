-- stone/keyboard/tracker.lua
-- Single-purpose: stateful keyboard-pane tracker. Subscribes to
-- lesson:start / exercise:start / key:pressed, maintains a pointer into
-- the active exercise's `expected_keystrokes`, computes the upcoming-N
-- highlight map, and emits keyboard:hit / keyboard:miss / keyboard:highlight.
-- Pure logic: no `vim.api` calls.
-- Dependencies: stone.keyboard.layouts.qwerty (default layout), EventBus

local M = {}

local DEFAULT_LAYOUT = require('stone.keyboard.layouts.qwerty')

-- Shifted-symbol lookup for QWERTY (used to translate `{"shift",";"}` → ":").
local SHIFTED = {
  ["1"] = "!", ["2"] = "@", ["3"] = "#", ["4"] = "$", ["5"] = "%",
  ["6"] = "^", ["7"] = "&", ["8"] = "*", ["9"] = "(", ["0"] = ")",
  ["-"] = "_", ["="] = "+", ["["] = "{", ["]"] = "}", ["\\"] = "|",
  [";"] = ":", ["'"] = '"', [","] = "<", ["."] = ">", ["/"] = "?",
  ["`"] = "~",
}

-- Special-key vocabulary → the typed byte sequence Vim sees for that key.
local SPECIAL_BYTES = {
  escape    = "\27",
  enter     = "\r",
  tab       = "\t",
  space     = " ",
  backspace = "\b",
  delete    = "\127",
}

local MODIFIERS = { shift = true, ctrl = true, alt = true, meta = true }

---Compute the typed byte sequence Vim emits for a keystroke array.
---Returns nil for keystrokes whose physical-key→typed-byte mapping is
---ambiguous in terminal mode (function keys, arrows).
---@param keystroke string[]
---@return string?
local function expected_typed(keystroke)
  local has_shift, has_ctrl, has_alt = false, false, false
  local main = nil
  for _, name in ipairs(keystroke) do
    if name == 'shift' then has_shift = true
    elseif name == 'ctrl' then has_ctrl = true
    elseif name == 'alt' then has_alt = true
    elseif name == 'meta' then -- skip; OS-level modifier
    else
      main = name
    end
  end
  if not main then return nil end

  local base
  if SPECIAL_BYTES[main] then
    base = SPECIAL_BYTES[main]
  elseif has_shift then
    if main:match('^[a-z]$') then
      base = main:upper()
    elseif SHIFTED[main] then
      base = SHIFTED[main]
    else
      base = main
    end
  else
    base = main
  end

  if has_ctrl then
    if #base == 1 then
      local b = base:upper():byte()
      if b >= 64 and b <= 95 then
        return string.char(b - 64)
      end
    end
    return nil
  end
  if has_alt then
    return "\27" .. base
  end
  return base
end

---@class StoneKeyboardTracker
---@field events EventBus
---@field upcoming integer
---@field layout StoneKeyboardLayout
---@field expected_keystrokes string[][]?
---@field pointer integer
---@field unsubs function[]
local Tracker = {}
Tracker.__index = Tracker

---Create a tracker bound to an event bus. Subscribes immediately.
---@param events EventBus
---@param opts? { upcoming?: integer, layout?: StoneKeyboardLayout }
---@return StoneKeyboardTracker
function M.new(events, opts)
  opts = opts or {}
  local self = setmetatable({}, Tracker)
  self.events = events
  self.upcoming = opts.upcoming or 5
  self.layout = opts.layout or DEFAULT_LAYOUT
  self.expected_keystrokes = nil
  self.pointer = 1
  self.unsubs = {}

  table.insert(self.unsubs, events:on('lesson:start', function(_)
    self.expected_keystrokes = nil
    self.pointer = 1
    self:_emit_highlight()
  end))

  table.insert(self.unsubs, events:on('exercise:start', function(data)
    local exercise = data and data.exercise
    self.expected_keystrokes = exercise and exercise.expected_keystrokes or nil
    self.pointer = 1
    self:_emit_highlight()
  end))

  table.insert(self.unsubs, events:on('key:pressed', function(data)
    self:_handle_key(data)
  end))

  return self
end

function Tracker:dispose()
  for _, unsub in ipairs(self.unsubs) do
    if type(unsub) == 'function' then unsub() end
  end
  self.unsubs = {}
end

---@private
---@param data { key: string, count: integer }
function Tracker:_handle_key(data)
  if not self.expected_keystrokes or self.pointer > #self.expected_keystrokes then
    return
  end
  local expected = self.expected_keystrokes[self.pointer]
  local exp_char = expected_typed(expected)
  if not exp_char then return end

  if data.key == exp_char then
    self.events:emit('keyboard:hit', {
      code = self:_primary_code(expected),
      key = data.key,
      pointer = self.pointer,
    })
    self.pointer = self.pointer + 1
    self:_emit_highlight()
  else
    self.events:emit('keyboard:miss', {
      expected = expected,
      actual = data.key,
      code = self:_actual_code(data.key),
    })
  end
end

---@private
---@param keystroke string[]
---@return string?
function Tracker:_primary_code(keystroke)
  for _, name in ipairs(keystroke) do
    if not MODIFIERS[name] then
      local entry = self.layout.keys[name]
      if entry then return entry.code end
    end
  end
  return nil
end

---@private
---@param key string
---@return string?
function Tracker:_actual_code(key)
  local entry = self.layout.keys[key]
  if entry then return entry.code end
  if key == "\27" then return 'Escape' end
  if key == "\r" or key == "\n" then return 'Enter' end
  if key == "\t" then return 'Tab' end
  if key == "\b" then return 'Backspace' end
  if key == "\127" then return 'Delete' end
  if key == " " then return 'Space' end
  return nil
end

---@return table<string, string>
function Tracker:get_highlight_map()
  local map = {}
  if not self.expected_keystrokes then return map end

  for i = 0, self.upcoming do
    local idx = self.pointer + i
    local keystroke = self.expected_keystrokes[idx]
    if not keystroke then break end

    local style = (i == 0) and 'stone_kbd_next' or ('stone_kbd_upcoming_' .. i)

    for _, name in ipairs(keystroke) do
      local entry = self.layout.keys[name]
      if entry and not map[entry.code] then
        map[entry.code] = style
      end
    end
  end
  return map
end

---@return integer
function Tracker:get_pointer()
  return self.pointer
end

---@private
function Tracker:_emit_highlight()
  self.events:emit('keyboard:highlight', {
    map = self:get_highlight_map(),
    pointer = self.pointer,
  })
end

return M
