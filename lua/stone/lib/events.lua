-- stone/lib/events.lua
-- Single-purpose: pub/sub event bus for decoupled inter-module communication.
-- Dependencies: none

---@class EventBus
---@field _listeners table<string, function[]>
local EventBus = {}
EventBus.__index = EventBus

---Create a new event bus instance.
---@return EventBus
function EventBus.new()
  return setmetatable({ _listeners = {} }, EventBus)
end

---Subscribe to an event. Returns an unsubscribe function.
---@param event string
---@param callback function
---@return function unsubscribe
function EventBus:on(event, callback)
  if not self._listeners[event] then
    self._listeners[event] = {}
  end
  table.insert(self._listeners[event], callback)

  return function()
    self:off(event, callback)
  end
end

---Remove a specific listener for an event.
---@param event string
---@param callback function
function EventBus:off(event, callback)
  local listeners = self._listeners[event]
  if not listeners then
    return
  end
  for i = #listeners, 1, -1 do
    if listeners[i] == callback then
      table.remove(listeners, i)
      break
    end
  end
end

---Emit an event with optional payload. All listeners called synchronously.
---@param event string
---@param ... any payload arguments
function EventBus:emit(event, ...)
  local listeners = self._listeners[event]
  if not listeners then
    return
  end
  for i = 1, #listeners do
    listeners[i](...)
  end
end

---Remove all listeners, optionally for a specific event.
---@param event string?
function EventBus:clear(event)
  if event then
    self._listeners[event] = nil
  else
    self._listeners = {}
  end
end

return EventBus
