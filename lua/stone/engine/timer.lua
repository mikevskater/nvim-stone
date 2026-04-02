-- stone/engine/timer.lua
-- Single-purpose: track elapsed time per exercise.
-- Dependencies: none

local M = {}

---@type number? start time from vim.loop.hrtime()
local start_time = nil

---@type boolean
local running = false

---Start the timer.
function M.start()
  start_time = vim.loop.hrtime()
  running = true
end

---Stop the timer and return elapsed seconds.
---@return integer elapsed seconds
function M.stop()
  if not running then
    return 0
  end
  running = false
  local elapsed = M.elapsed()
  start_time = nil
  return elapsed
end

---Get current elapsed seconds without stopping.
---@return integer
function M.elapsed()
  if not start_time then
    return 0
  end
  local now = vim.loop.hrtime()
  return math.floor((now - start_time) / 1e9)
end

---Check if timer is running.
---@return boolean
function M.is_running()
  return running
end

---Reset the timer.
function M.reset()
  running = false
  start_time = nil
end

return M
