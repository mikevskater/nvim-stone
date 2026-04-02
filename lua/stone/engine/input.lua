-- stone/engine/input.lua
-- Single-purpose: keystroke capture via vim.on_key(), register/deregister per session.
-- Dependencies: lib/events

local M = {}

---@type function? the on_key callback handle for deregistration
local on_key_ns = nil

---@type boolean whether capture is active
local active = false

---Start capturing keystrokes.
---@param events EventBus
---@param state State
function M.start(events, state)
  if active then
    return
  end
  active = true

  state:set('current.keystrokes', 0)
  state:set('current.keystroke_log', {})

  on_key_ns = vim.on_key(function(key, typed)
    if not active then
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

    -- Only count when workspace buffer is focused
    local workspace_buf = state:get('session.workspace_buf')
    if not workspace_buf then
      return
    end
    local current_buf = vim.api.nvim_get_current_buf()
    if current_buf ~= workspace_buf then
      return
    end

    local count = (state:get('current.keystrokes') or 0) + 1
    state:set('current.keystrokes', count)

    -- Log the key
    local log = state:get('current.keystroke_log') or {}
    table.insert(log, typed)
    state:set('current.keystroke_log', log)

    events:emit('key:pressed', { key = typed, count = count })
  end)
end

---Stop capturing keystrokes.
function M.stop()
  if not active then
    return
  end
  active = false

  if on_key_ns then
    vim.on_key(nil, on_key_ns)
    on_key_ns = nil
  end
end

---Get current keystroke count.
---@param state State
---@return integer
function M.get_count(state)
  return state:get('current.keystrokes') or 0
end

---Reset keystroke count and log.
---@param state State
function M.reset(state)
  state:set('current.keystrokes', 0)
  state:set('current.keystroke_log', {})
end

return M
