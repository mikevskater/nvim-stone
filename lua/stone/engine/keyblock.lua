-- stone/engine/keyblock.lua
-- Single-purpose: prevent wrong keystrokes from reaching Vim's input
-- processing by installing buffer-local <expr> mappings on every common
-- ASCII key in normal/op-pending/visual/select + insert. The mapping
-- consults the live tracker pointer at runtime — if the typed key matches
-- the current expected byte, it passes through; otherwise it is replaced
-- with empty (a synchronous Nop). This eliminates the cursor-flash that
-- block.lua's after-the-fact restore can't avoid (e.g., a wrong 'b'
-- visibly moving the cursor back-word before being snapped back).
--
-- block.lua remains as a safety net: if a wrong key slips through (a
-- character we didn't map, or a chord we can't represent as a simple
-- mapping), block.lua's restore reverts buffer + cursor + mode.
-- Dependencies: lib/events, lib/state (read-only)

local M = {}

---@type State?
local state_ref = nil

---@type function[]
local unsubs = {}

---@type boolean
local active = false

---@type integer? buffer the mappings are installed on
local mapped_buf = nil

---@type { mode: string, lhs: string }[] mappings to remove on stop
local mapped_keys = {}

---@type table<string, true> set of byte sequences we've mapped on the
---workspace buffer. input.lua queries this to decide whether to emit a
---key:pressed for an on_key event — when keyblock has a mapping for a
---byte, the resolver is the single source of truth and on_key must stay
---out of it (otherwise we double-emit: once from the resolver, once from
---on_key for the post-mapping key, which advances the tracker pointer
---twice and consumes the next expected key — the "Hello → Helo" bug).
local mapped_bytes = {}

---@type string[][]?  current exercise's expected keystrokes
local expected_keystrokes = nil

---@type integer  index into expected_keystrokes (advances on hit)
local pointer = 1

-- Shifted-symbol lookup for QWERTY (mirrors tracker.lua so we resolve the
-- same byte the tracker compares against).
local SHIFTED = {
  ["1"] = "!", ["2"] = "@", ["3"] = "#", ["4"] = "$", ["5"] = "%",
  ["6"] = "^", ["7"] = "&", ["8"] = "*", ["9"] = "(", ["0"] = ")",
  ["-"] = "_", ["="] = "+", ["["] = "{", ["]"] = "}", ["\\"] = "|",
  [";"] = ":", ["'"] = '"', [","] = "<", ["."] = ">", ["/"] = "?",
  ["`"] = "~",
}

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
---Mirror of tracker.lua's expected_typed so we always agree on what the
---next byte should be.
---@param keystroke string[]
---@return string?
local function expected_byte(keystroke)
  local has_shift, has_ctrl, has_alt = false, false, false
  local main = nil
  for _, name in ipairs(keystroke) do
    if name == 'shift' then has_shift = true
    elseif name == 'ctrl' then has_ctrl = true
    elseif name == 'alt' then has_alt = true
    elseif name == 'meta' then -- skip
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

---Resolve the key byte we currently expect, or nil if there is no
---armed expectation (free-play, exercise complete, or pointer past end).
---@return string?
local function current_expected()
  if not expected_keystrokes then return nil end
  if pointer > #expected_keystrokes then return nil end
  return expected_byte(expected_keystrokes[pointer])
end

---Decision function called by every <expr> mapping we install. Returns the
---key to feed to Vim — either the original (when it's the expected next
---key, or `:` for ex-command escape, or any key during free-play) or empty
---(a synchronous no-op).
---
---When `expected_keystrokes` is armed, the resolver records the keystroke
---directly via input.record_keystroke for BOTH passthrough and blocked
---keys. We do this because Neovim's vim.on_key fires for the post-mapping
---key with `typed = ''` (since the dispatched key "came from a mapping"),
---which means input.lua's on_key listener — which gates emission on
---`typed != ''` — naturally skips it. So the resolver is the only point
---where the keystroke is reliably observable. Free-play keys (no
---expectation armed) keep going through the on_key path as before.
---
---Exposed via M so the keymap closure can reach it.
---@param key string the literal byte the mapping was installed for
---@return string
function M._resolve(key)
  local exp = current_expected()
  if exp == nil then return key end       -- no expectation → free play (on_key handles emit)

  local function record()
    if not state_ref then return end
    local ok, input = pcall(require, 'stone.engine.input')
    if ok and input.record_keystroke and input._is_workspace_focus(state_ref) then
      input.record_keystroke(state_ref, key)
    end
  end

  -- Always-allowed escape hatches: still record so the tracker can decide
  -- whether to mark them as freeplay vs miss vs hit.
  if key == ':' then record(); return key end
  if key == "\27" then record(); return key end

  -- Match: pass through and record (the user's correct keystroke must be
  -- observed by the tracker so it advances the pointer).
  if key == exp then record(); return key end

  -- Wrong key: record + swallow.
  record()
  return ''
end

---Install a buffer-local <expr> mapping for a single key in the given
---short-mode strings (e.g. '' for normal+visual+select+op-pending, 'i'
---for insert).
---@param bufnr integer
---@param lhs string  the literal key bytes the mapping fires on
---@param modes string[]
---Map of keymap-lhs notation (e.g. '<CR>') to the actual typed byte on_key
---would observe (e.g. '\r'). Used to populate mapped_bytes correctly so the
---input.lua skip-check matches what on_key actually sees.
local LHS_TO_BYTE = {
  ['<Space>'] = ' ',
  ['<Tab>']   = '\t',
  ['<CR>']    = '\r',
  ['<BS>']    = '\b',
}

local function install(bufnr, lhs, modes)
  for _, mode in ipairs(modes) do
    local ok = pcall(vim.keymap.set, mode, lhs, function()
      return M._resolve(LHS_TO_BYTE[lhs] or lhs)
    end, {
      buffer = bufnr,
      expr = true,
      nowait = true,
      silent = true,
      desc = 'stone: keyblock',
    })
    if ok then
      table.insert(mapped_keys, { mode = mode, lhs = lhs })
      mapped_bytes[LHS_TO_BYTE[lhs] or lhs] = true
    end
  end
end

---Install mappings for every ASCII key we want to gate. Skips ':' (ex
---command escape) and the literal Esc byte (mode-exit escape) which are
---always allowed by _resolve anyway.
---@param bufnr integer
local function install_all(bufnr)
  -- Modes covered, enumerated explicitly rather than via the '' shorthand.
  -- '' expands internally to multiple modes and the expansion does not
  -- always round-trip cleanly through set/del — observed symptom is
  -- E31 ("No such mapping <bs> for mode x") on lesson change when del('')
  -- tries to remove from a mode the matching set('') never installed.
  -- Listing modes individually keeps mapped_keys 1:1 with what's actually
  -- installed, so each pcall'd del targets exactly what we put there.
  --   n = normal
  --   v = visual + select (covers x and s for the operator-motion phases
  --       of `cw` etc., plus plain visual commands)
  --   o = operator-pending
  --   i = insert (so wrong chars don't get inserted into the buffer)
  local pending_modes = { 'n', 'v', 'o', 'i' }

  -- Letters
  for c = string.byte('a'), string.byte('z') do
    local lower = string.char(c)
    install(bufnr, lower, pending_modes)
    install(bufnr, lower:upper(), pending_modes)
  end

  -- Digits
  for c = string.byte('0'), string.byte('9') do
    install(bufnr, string.char(c), pending_modes)
  end

  -- Common punctuation. Order matters less here than completeness:
  -- anything we miss falls back to block.lua's restore behavior.
  local punct = {
    '.', ',', ';', '/', '?', '!', '@', '#', '$', '%', '^', '&', '*',
    '(', ')', '-', '_', '=', '+', '[', ']', '{', '}', '|', '\\',
    "'", '"', '`', '~', '<', '>',
  }
  for _, p in ipairs(punct) do
    install(bufnr, p, pending_modes)
  end

  -- Common whitespace / control keys. Vim's keymap engine accepts the
  -- canonical <Key> notation here; the resolver compares against the
  -- corresponding byte (handled by SPECIAL_BYTES lookup elsewhere).
  install(bufnr, '<Space>', pending_modes)
  install(bufnr, '<Tab>', pending_modes)
  install(bufnr, '<CR>', pending_modes)
  install(bufnr, '<BS>', pending_modes)
end

---Remove every mapping we installed.
local function uninstall_all()
  if mapped_buf and vim.api.nvim_buf_is_valid(mapped_buf) then
    for _, m in ipairs(mapped_keys) do
      pcall(vim.keymap.del, m.mode, m.lhs, { buffer = mapped_buf })
    end
  end
  mapped_keys = {}
  mapped_bytes = {}
  mapped_buf = nil
end

---Refresh mappings on the current workspace buffer. Call when the
---workspace_buf in state has changed or when arming a new exercise.
local function refresh_mappings()
  uninstall_all()
  if not state_ref then return end
  local bufnr = state_ref:get('session.workspace_buf')
  if not bufnr or not vim.api.nvim_buf_is_valid(bufnr) then return end
  mapped_buf = bufnr
  install_all(bufnr)
end

---Start the key blocker. Idempotent — calling twice is a no-op.
---@param events EventBus
---@param state State
function M.start(events, state)
  if active then return end
  active = true
  state_ref = state
  expected_keystrokes = nil
  pointer = 1

  table.insert(unsubs, events:on('exercise:start', function(data)
    local exercise = data and data.exercise
    expected_keystrokes = exercise and exercise.expected_keystrokes or nil
    pointer = 1
    if expected_keystrokes then
      refresh_mappings()
    else
      uninstall_all()
    end
  end))

  -- Tracker advances its own pointer on hit; we keep ours in lock-step
  -- so the <expr> resolver always agrees with the tracker about which
  -- byte should pass through next.
  table.insert(unsubs, events:on('keyboard:hit', function()
    pointer = pointer + 1
  end))

  table.insert(unsubs, events:on('lesson:start', function()
    expected_keystrokes = nil
    pointer = 1
    uninstall_all()
  end))

  -- Once the exercise is done, drop the gate so the user can experiment
  -- freely before advancing.
  table.insert(unsubs, events:on('exercise:complete', function()
    expected_keystrokes = nil
    uninstall_all()
  end))
end

---Stop the blocker and release subscriptions + mappings.
function M.stop()
  uninstall_all()
  for _, fn in ipairs(unsubs) do
    if type(fn) == 'function' then pcall(fn) end
  end
  unsubs = {}
  state_ref = nil
  expected_keystrokes = nil
  pointer = 1
  active = false
end

---@return boolean
function M.is_active() return active end

---Whether the resolver has a mapping installed for the given byte sequence.
---input.lua's on_key listener uses this to skip emission for keys the
---resolver is already handling, eliminating double-emission.
---@param byte string
---@return boolean
function M.is_mapped_byte(byte)
  return mapped_bytes[byte] == true
end

return M
