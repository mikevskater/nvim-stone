-- stone/lib/state.lua
-- Single-purpose: centralized mutable state with change notification.
-- Dependencies: lib/events (injected, not required)

---@class State
---@field _data table
---@field _events EventBus?
local State = {}
State.__index = State

---Create a new state container.
---@param initial table?
---@param events EventBus?
---@return State
function State.new(initial, events)
  return setmetatable({
    _data = initial or {},
    _events = events,
  }, State)
end

---Get a value by dot-path (e.g., "session.lesson_id").
---@param path string
---@return any
function State:get(path)
  local keys = vim.split(path, '.', { plain = true })
  local current = self._data
  for _, key in ipairs(keys) do
    if type(current) ~= 'table' then
      return nil
    end
    current = current[key]
  end
  return current
end

---Set a value by dot-path. Emits "state:changed" if event bus present.
---@param path string
---@param value any
function State:set(path, value)
  local keys = vim.split(path, '.', { plain = true })
  local current = self._data
  for i = 1, #keys - 1 do
    local key = keys[i]
    if type(current[key]) ~= 'table' then
      current[key] = {}
    end
    current = current[key]
  end

  local final_key = keys[#keys]
  local old_value = current[final_key]
  current[final_key] = value

  if self._events then
    self._events:emit('state:changed', {
      path = path,
      old = old_value,
      new = value,
    })
  end
end

---Get the full raw data table.
---@return table
function State:snapshot()
  return self._data
end

return State
