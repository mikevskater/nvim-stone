-- stone/engine/timed_challenge.lua
-- Single-purpose: countdown timer mode for timed challenge exercises.
-- Dependencies: engine/timer, lib/events

local M = {}

---@class StoneTimedChallengeConfig
---@field time_limit integer total seconds allowed for the exercise
---@field warn_threshold? number fraction of time remaining to show warning (default 0.5)
---@field critical_threshold? number fraction of time remaining to show critical (default 0.2)
---@field expire_action? string what happens on expiry: 'penalty' (default) or 'fail'

---@type StoneTimedChallengeConfig?
local config = nil

---@type integer? vim.fn.timer_start handle for countdown ticks
local tick_timer = nil

---@type boolean
local active = false

---@type number start time from vim.loop.hrtime()
local start_time = 0

---@type boolean whether the timer has expired
local expired = false

---Start a timed challenge for the current exercise.
---@param events EventBus
---@param state State
---@param timed_config StoneTimedChallengeConfig
function M.start(events, state, timed_config)
  M.stop()

  config = timed_config
  active = true
  expired = false
  start_time = vim.loop.hrtime()

  -- Tick every 500ms for smooth countdown
  tick_timer = vim.fn.timer_start(500, function()
    if not active then
      return
    end
    vim.schedule(function()
      if not active then
        return
      end
      local remaining = M.remaining()
      events:emit('timed:tick', {
        remaining = remaining,
        total = config.time_limit,
        urgency = M.urgency(),
      })

      if remaining <= 0 and not expired then
        expired = true
        M.stop()
        events:emit('timed:expired', {
          action = config.expire_action or 'penalty',
        })
      end
    end)
  end, { ['repeat'] = -1 })
end

---Get seconds remaining.
---@return integer
function M.remaining()
  if not active or not config then
    return 0
  end
  local elapsed = (vim.loop.hrtime() - start_time) / 1e9
  return math.max(0, math.ceil(config.time_limit - elapsed))
end

---Get elapsed seconds since start.
---@return integer
function M.elapsed()
  if not active then
    return 0
  end
  return math.floor((vim.loop.hrtime() - start_time) / 1e9)
end

---Get the current urgency level based on remaining time.
---@return string 'normal' | 'warn' | 'critical'
function M.urgency()
  if not active or not config then
    return 'normal'
  end
  local fraction = M.remaining() / config.time_limit
  local critical = config.critical_threshold or 0.2
  local warn = config.warn_threshold or 0.5
  if fraction <= critical then
    return 'critical'
  elseif fraction <= warn then
    return 'warn'
  end
  return 'normal'
end

---Stop the timed challenge.
function M.stop()
  active = false
  if tick_timer then
    vim.fn.timer_stop(tick_timer)
    tick_timer = nil
  end
end

---Check if a timed challenge is currently active.
---@return boolean
function M.is_active()
  return active
end

---Check if the timer has expired.
---@return boolean
function M.has_expired()
  return expired
end

---Get the current config.
---@return StoneTimedChallengeConfig?
function M.get_config()
  return config
end

---Reset all state.
function M.reset()
  M.stop()
  config = nil
  expired = false
  start_time = 0
end

return M
