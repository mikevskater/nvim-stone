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

  state:set('current.keystrokes', 0)
  state:set('current.keystroke_log', {})
  state:set('current.command_log', {})

  -- Keystroke capture via vim.on_key
  on_key_ns = vim.on_key(function(key, typed)
    if not active or paused then
      return
    end

    -- Only count typed keys (not remapped output)
    if not typed or typed == '' then
      return
    end

    -- Ignore modifier-only keys
    local byte = typed:byte()
    if not byte then
      return
    end

    -- In multi-buffer mode, count keystrokes in any buffer within the session tab
    local session_tab = state:get('session.tab')
    if session_tab then
      local current_tab = vim.api.nvim_get_current_tabpage()
      if current_tab ~= session_tab then
        return
      end
    else
      -- Fallback: only count when workspace buffer is focused
      local workspace_buf = state:get('session.workspace_buf')
      if not workspace_buf then
        return
      end
      local current_buf = vim.api.nvim_get_current_buf()
      if current_buf ~= workspace_buf then
        return
      end
    end

    -- Don't count keystrokes in the lesson pane
    local lesson_buf = state:get('session.lesson_buf')
    if lesson_buf then
      local current_buf = vim.api.nvim_get_current_buf()
      if current_buf == lesson_buf then
        return
      end
    end

    -- First keystroke: start the timer
    if not tracking then
      tracking = true
      local timer = require('stone.engine.timer')
      timer.start()
      if events_ref then
        timer.start_live(events_ref)
      end
    end

    local count = (state:get('current.keystrokes') or 0) + 1
    state:set('current.keystrokes', count)

    -- Log the key
    local log = state:get('current.keystroke_log') or {}
    table.insert(log, typed)
    state:set('current.keystroke_log', log)

    events:emit('key:pressed', { key = typed, count = count })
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
