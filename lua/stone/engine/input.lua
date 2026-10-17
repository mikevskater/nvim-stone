-- stone/engine/input.lua
-- Single-purpose: keystroke capture via vim.on_key(), Ex command logging, register/deregister per session.
-- Timer and keystroke counting begin on the first real keystroke per exercise,
-- giving the user time to read the prompt before the clock starts.
-- Dependencies: lib/events

local M = {}

---@type function? the on_key callback handle for deregistration
local on_key_ns = nil

---@type boolean whether capture hooks are installed
local active = false

---@type boolean whether tracking has started (first keystroke received)
local tracking = false

---@type boolean whether counting is paused (exercise completed, waiting for next)
local paused = false

---@type integer? autocmd group for command logging
local cmd_augroup = nil

---@type EventBus? cached reference for starting timer on first key
local events_ref = nil

---@type State? cached reference so module-level helpers can read session state
local state_ref = nil

---Check whether the current focus is inside the session (workspace buf or
---a multi-buffer secondary buf in the session tab) and not the lesson pane.
---Shared by both the on_key path and the keyblock-driven keystroke recorder.
---@param state State
---@return boolean
function M._is_workspace_focus(state)
  local session_tab = state:get('session.tab')
  if session_tab then
    if vim.api.nvim_get_current_tabpage() ~= session_tab then
      return false
    end
  else
    local workspace_buf = state:get('session.workspace_buf')
    if not workspace_buf then return false end
    if vim.api.nvim_get_current_buf() ~= workspace_buf then return false end
  end

  local lesson_buf = state:get('session.lesson_buf')
  if lesson_buf and vim.api.nvim_get_current_buf() == lesson_buf then
    return false
  end
  return true
end

---Record one keystroke: start the timer if this is the first key, bump the
---count, append to the log, and emit `key:pressed`. Used both by the
---vim.on_key listener (for keys that pass through Vim normally) and by
---keyblock's resolver (for keys it blocks before they reach Vim).
---@param state State
---@param typed string the byte sequence the user typed
function M.record_keystroke(state, typed)
  if not active or paused then return end
  if not events_ref then return end

  if not tracking then
    tracking = true
    local timer = require('stone.engine.timer')
    timer.start()
    timer.start_live(events_ref)
  end

  local count = (state:get('current.keystrokes') or 0) + 1
  state:set('current.keystrokes', count)

  local log = state:get('current.keystroke_log') or {}
  table.insert(log, typed)
  state:set('current.keystroke_log', log)

  events_ref:emit('key:pressed', { key = typed, count = count })
end

---Start capturing keystrokes and Ex commands.
---Hooks are installed but tracking (counting + timer) is deferred until the first keystroke.
---@param events EventBus
---@param state State
function M.start(events, state)
  if active then
    return
  end
  active = true
  tracking = false
  events_ref = events
  state_ref = state

  state:set('current.keystrokes', 0)
  state:set('current.keystroke_log', {})
  state:set('current.command_log', {})

  -- Keystroke capture via vim.on_key. Handles keys that DON'T go through
  -- a keyblock <expr> mapping — special chars, unicode, any byte we
  -- didn't enumerate. Mapped keys are recorded by keyblock's resolver
  -- directly (it's the single source of truth) and we explicitly skip
  -- them here even when on_key fires with typed=<byte>; otherwise we
  -- double-emit, the tracker advances twice per user keypress, and the
  -- next expected key gets consumed prematurely. That manifested as
  -- typing 'Hello' producing 'Helo' (the second 'l' got blocked because
  -- the pointer had skipped to expecting 'o').
  on_key_ns = vim.on_key(function(key, typed)
    if not active or paused then
      return
    end

    -- Drop mapping output and feedkeys without the 't' flag.
    if not typed or typed == '' then
      return
    end

    -- Ignore modifier-only keys
    local byte = typed:byte()
    if not byte then
      return
    end

    if not M._is_workspace_focus(state) then
      return
    end

    -- If keyblock has a mapping installed for this byte, the resolver is
    -- already recording it. Skip to avoid double-counting — but only when
    -- we're in a mode where the mapping actually fires (n/v/s/o/i). In
    -- cmdline ('c*'), confirm prompts ('r*'), or terminal ('t'), the
    -- mapping does NOT fire, so the resolver doesn't run and on_key is the
    -- only path that observes the keystroke. Without this gate, typing in
    -- ':' or '/' after entering the cmdline silently drops the keystroke
    -- and the tracker never advances.
    local kb_ok, keyblock = pcall(require, 'stone.engine.keyblock')
    if kb_ok and keyblock.is_active() and keyblock.is_mapped_byte(typed) then
      local cur_mode = vim.api.nvim_get_mode().mode
      local first = cur_mode:sub(1, 1)
      if first ~= 'c' and first ~= 'r' and first ~= 't' then
        return
      end
    end

    M.record_keystroke(state, typed)
  end)

  -- Ex command logging via CmdlineLeave
  cmd_augroup = vim.api.nvim_create_augroup('stone_cmd_log', { clear = true })
  vim.api.nvim_create_autocmd('CmdlineLeave', {
    group = cmd_augroup,
    callback = function()
      if not active or paused then
        return
      end

      local cmdtype = vim.fn.getcmdtype()
      if cmdtype ~= ':' then
        return
      end

      local cmdline = vim.fn.getcmdline()
      if cmdline and cmdline ~= '' then
        -- Ex commands also count as first interaction
        if not tracking then
          tracking = true
          local timer = require('stone.engine.timer')
          timer.start()
          if events_ref then
            timer.start_live(events_ref)
          end
        end

        local cmd_log = state:get('current.command_log') or {}
        table.insert(cmd_log, cmdline)
        state:set('current.command_log', cmd_log)
      end
    end,
  })
end

---Stop capturing keystrokes and Ex commands.
function M.stop()
  if not active then
    return
  end
  active = false
  tracking = false
  events_ref = nil
  state_ref = nil

  if on_key_ns then
    vim.on_key(nil, on_key_ns)
    on_key_ns = nil
  end

  if cmd_augroup then
    pcall(vim.api.nvim_del_augroup_by_id, cmd_augroup)
    cmd_augroup = nil
  end
end

---Get current keystroke count.
---@param state State
---@return integer
function M.get_count(state)
  return state:get('current.keystrokes') or 0
end

---Pause keystroke counting (e.g. after exercise completion).
function M.pause()
  paused = true
end

---Resume keystroke counting (e.g. when next exercise loads).
function M.resume()
  paused = false
end

---Reset keystroke count, keystroke log, command log, and tracking flag.
---Also resumes counting if paused.
---Timer is NOT started here — it starts on the next keystroke.
---@param state State
function M.reset(state)
  tracking = false
  paused = false
  state:set('current.keystrokes', 0)
  state:set('current.keystroke_log', {})
  state:set('current.command_log', {})
end

return M
