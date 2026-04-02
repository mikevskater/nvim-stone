-- stone/lib/debounce.lua
-- Single-purpose: debounced callback wrapper for validation triggers.
-- Dependencies: none (uses vim.defer_fn)

local M = {}

---Create a debounced version of a function.
---The function will only execute after `delay_ms` milliseconds of inactivity.
---@param fn function
---@param delay_ms integer
---@return function debounced
function M.create(fn, delay_ms)
  local timer = nil

  return function(...)
    local args = { ... }

    if timer then
      vim.fn.timer_stop(timer)
    end

    timer = vim.fn.timer_start(delay_ms, function()
      timer = nil
      fn(unpack(args))
    end)
  end
end

return M
