-- stone/core/streaks.lua
-- Single-purpose: streak increment/reset/shield math.
-- Dependencies: lib/date

local date = require('stone.lib.date')

local M = {}

---@class StreakState
---@field current integer
---@field longest integer
---@field last_date string? YYYY-MM-DD
---@field shield_available boolean

---@class StreakMilestone
---@field days integer
---@field bonus_xp integer
---@field badge string?

---@type StreakMilestone[]
M.MILESTONES = {
  { days = 3,   bonus_xp = 50,  badge = nil },
  { days = 7,   bonus_xp = 150, badge = 'on_fire' },
  { days = 14,  bonus_xp = 300, badge = nil },
  { days = 30,  bonus_xp = 600, badge = 'iron_discipline' },
  { days = 100, bonus_xp = 0,   badge = 'century' },
  { days = 365, bonus_xp = 0,   badge = 'year_of_vim' },
}

---Update streak state for today's activity.
---@param streak StreakState
---@param today string? YYYY-MM-DD (defaults to today)
---@return StreakState updated_streak
---@return StreakMilestone? milestone_hit (if any)
function M.update(streak, today)
  today = today or date.today()
  local last = streak.last_date

  -- Already active today
  if last and date.same_day(today, last) then
    return streak, nil
  end

  local new_streak = {
    current = streak.current,
    longest = streak.longest,
    last_date = today,
    shield_available = streak.shield_available,
  }

  if not last then
    -- First ever activity
    new_streak.current = 1
  elseif date.is_next_day(today, last) then
    -- Consecutive day
    new_streak.current = streak.current + 1
  else
    local diff = date.diff_days(today, last)
    if diff == 2 and streak.shield_available then
      -- Missed exactly one day, shield absorbs it
      new_streak.current = streak.current + 1
      new_streak.shield_available = false
    else
      -- Streak broken
      new_streak.current = 1
    end
  end

  -- Update longest
  if new_streak.current > new_streak.longest then
    new_streak.longest = new_streak.current
  end

  -- Recharge shield after 7 consecutive days
  if new_streak.current >= 7 and not new_streak.shield_available then
    new_streak.shield_available = true
  end

  -- Check for milestone
  local milestone = nil
  for _, m in ipairs(M.MILESTONES) do
    if new_streak.current == m.days then
      milestone = m
      break
    end
  end

  return new_streak, milestone
end

return M
