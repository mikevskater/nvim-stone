-- stone/core/badges.lua
-- Single-purpose: badge definitions, unlock conditions, and checking logic.
-- Dependencies: none (pure domain logic — reads only progress data)

local M = {}

---@class BadgeDef
---@field id string unique identifier
---@field name string display name
---@field category string 'completion'|'skill'|'consistency'|'meta'
---@field description string what the badge is for
---@field condition fun(progress: table): boolean unlock predicate

-- ============================================================================
-- Helpers
-- ============================================================================

---Count completed lessons in progress.
---@param progress table
---@return integer
local function count_completed(progress)
  local n = 0
  for _ in pairs(progress.lessons or {}) do
    n = n + 1
  end
  return n
end

---Count completed lessons for a specific belt.
---@param progress table
---@param belt_num integer
---@return integer completed, integer total
local function belt_completion(progress, belt_num)
  local registry = require('stone.data.registry')
  local lessons = registry.get_belt_lessons(belt_num)
  local completed = 0
  for _, lesson in ipairs(lessons) do
    if (progress.lessons or {})[lesson.id] then
      completed = completed + 1
    end
  end
  return completed, #lessons
end

---Check if an entire belt is completed (all lessons done).
---@param progress table
---@param belt_num integer
---@return boolean
local function belt_done(progress, belt_num)
  local done, total = belt_completion(progress, belt_num)
  return total > 0 and done >= total
end

---Check if all lessons in a belt have 3 stars.
---@param progress table
---@param belt_num integer
---@return boolean
local function belt_three_stars(progress, belt_num)
  local registry = require('stone.data.registry')
  local lessons = registry.get_belt_lessons(belt_num)
  if #lessons == 0 then return false end
  for _, lesson in ipairs(lessons) do
    local lp = (progress.lessons or {})[lesson.id]
    if not lp or (lp.stars or 0) < 3 then
      return false
    end
  end
  return true
end

---Check if any lesson was completed with 0 hints and at or under par.
---@param progress table
---@return boolean
local function any_perfect_run(progress)
  for _, lp in pairs(progress.lessons or {}) do
    if (lp.hints_used or 1) == 0 and lp.best_keystrokes and lp.best_keystrokes <= (lp.par or math.huge) then
      return true
    end
  end
  return false
end

---Count lessons completed under par.
---@param progress table
---@return integer
local function count_under_par(progress)
  local n = 0
  for lesson_id, lp in pairs(progress.lessons or {}) do
    local registry = require('stone.data.registry')
    local lesson = registry.get(lesson_id)
    if lesson then
      local total_par = 0
      for _, ex in ipairs(lesson.exercises or {}) do
        total_par = total_par + (ex.par or 10)
      end
      if lp.best_keystrokes and lp.best_keystrokes < total_par then
        n = n + 1
      end
    end
  end
  return n
end

---Count lessons where stars were improved to 3.
---@param progress table
---@return integer
local function count_improved_to_three(progress)
  local n = 0
  for _, lp in pairs(progress.lessons or {}) do
    if (lp.stars or 0) >= 3 and (lp.attempts or 1) > 1 then
      n = n + 1
    end
  end
  return n
end

-- ============================================================================
-- Badge Definitions
-- ============================================================================

---@type BadgeDef[]
M.ALL = {
  -- === Completion Badges ===
  {
    id = 'first_steps',
    name = 'First Steps',
    category = 'completion',
    description = 'Complete your first lesson',
    condition = function(p) return count_completed(p) >= 1 end,
  },
  {
    id = 'white_belt',
    name = 'White Belt',
    category = 'completion',
    description = 'Complete all White Belt lessons',
    condition = function(p) return belt_done(p, 1) end,
  },
  {
    id = 'yellow_belt',
    name = 'Yellow Belt',
    category = 'completion',
    description = 'Complete all Yellow Belt lessons',
    condition = function(p) return belt_done(p, 2) end,
  },
  {
    id = 'orange_belt',
    name = 'Orange Belt',
    category = 'completion',
    description = 'Complete all Orange Belt lessons',
    condition = function(p) return belt_done(p, 3) end,
  },
  {
    id = 'green_belt',
    name = 'Green Belt',
    category = 'completion',
    description = 'Complete all Green Belt lessons',
    condition = function(p) return belt_done(p, 4) end,
  },
  {
    id = 'blue_belt',
    name = 'Blue Belt',
    category = 'completion',
    description = 'Complete all Blue Belt lessons',
    condition = function(p) return belt_done(p, 5) end,
  },
  {
    id = 'purple_belt',
    name = 'Purple Belt',
    category = 'completion',
    description = 'Complete all Purple Belt lessons',
    condition = function(p) return belt_done(p, 6) end,
  },
  {
    id = 'red_belt',
    name = 'Red Belt',
    category = 'completion',
    description = 'Complete all Red Belt lessons',
    condition = function(p) return belt_done(p, 7) end,
  },
  {
    id = 'brown_belt',
    name = 'Brown Belt',
    category = 'completion',
    description = 'Complete all Brown Belt lessons',
    condition = function(p) return belt_done(p, 8) end,
  },
  {
    id = 'steel_belt',
    name = 'Steel Belt',
    category = 'completion',
    description = 'Complete all Steel Belt lessons',
    condition = function(p) return belt_done(p, 9) end,
  },
  {
    id = 'black_belt',
    name = 'Black Belt',
    category = 'completion',
    description = 'Complete all Black Belt lessons',
    condition = function(p) return belt_done(p, 10) end,
  },
  {
    id = 'diamond_belt',
    name = 'Diamond Belt',
    category = 'completion',
    description = 'Complete all Diamond Belt lessons',
    condition = function(p) return belt_done(p, 11) end,
  },
  {
    id = 'master_belt',
    name = 'Master Belt',
    category = 'completion',
    description = 'Complete all Master Belt lessons',
    condition = function(p) return belt_done(p, 12) end,
  },
  {
    id = 'half_century',
    name = 'Half Century',
    category = 'completion',
    description = 'Complete 50 lessons',
    condition = function(p) return count_completed(p) >= 50 end,
  },
  {
    id = 'centurion',
    name = 'Centurion',
    category = 'completion',
    description = 'Complete 100 lessons',
    condition = function(p) return count_completed(p) >= 100 end,
  },
  {
    id = 'completionist',
    name = 'Completionist',
    category = 'completion',
    description = 'Complete all 152 lessons',
    condition = function(p) return count_completed(p) >= 152 end,
  },

  -- === Skill Badges ===
  {
    id = 'speed_demon',
    name = 'Speed Demon',
    category = 'skill',
    description = 'Complete a lesson at par with 0 hints',
    condition = function(p) return any_perfect_run(p) end,
  },
  {
    id = 'sharpshooter',
    name = 'Sharpshooter',
    category = 'skill',
    description = 'Earn ★★★ on every lesson in a belt',
    condition = function(p)
      for i = 1, 12 do
        if belt_three_stars(p, i) then return true end
      end
      return false
    end,
  },
  {
    id = 'under_par',
    name = 'Under Par',
    category = 'skill',
    description = 'Complete 10 exercises under par keystrokes',
    condition = function(p) return count_under_par(p) >= 10 end,
  },
  {
    id = 'perfectionist',
    name = 'Perfectionist',
    category = 'skill',
    description = 'Earn ★★★ on all completed lessons',
    condition = function(p)
      local n = 0
      for _, lp in pairs(p.lessons or {}) do
        n = n + 1
        if (lp.stars or 0) < 3 then return false end
      end
      return n >= 10 -- meaningful only with 10+ lessons
    end,
  },

  -- === Consistency Badges ===
  {
    id = 'warming_up',
    name = 'Warming Up',
    category = 'consistency',
    description = 'Maintain a 3-day streak',
    condition = function(p)
      return (p.streak and p.streak.longest or 0) >= 3
    end,
  },
  {
    id = 'on_fire',
    name = 'On Fire',
    category = 'consistency',
    description = 'Maintain a 7-day streak',
    condition = function(p)
      return (p.streak and p.streak.longest or 0) >= 7
    end,
  },
  {
    id = 'iron_discipline',
    name = 'Iron Discipline',
    category = 'consistency',
    description = 'Maintain a 30-day streak',
    condition = function(p)
      return (p.streak and p.streak.longest or 0) >= 30
    end,
  },
  {
    id = 'century_streak',
    name = 'Century',
    category = 'consistency',
    description = 'Maintain a 100-day streak',
    condition = function(p)
      return (p.streak and p.streak.longest or 0) >= 100
    end,
  },
  {
    id = 'year_of_vim',
    name = 'Year of Vim',
    category = 'consistency',
    description = 'Maintain a 365-day streak',
    condition = function(p)
      return (p.streak and p.streak.longest or 0) >= 365
    end,
  },
  {
    id = 'marathon',
    name = 'Marathon',
    category = 'consistency',
    description = 'Complete 10 lessons in a single session',
    condition = function(p)
      return (p.session_stats and p.session_stats.max_lessons_in_session or 0) >= 10
    end,
  },
  {
    id = 'comeback_kid',
    name = 'Comeback Kid',
    category = 'consistency',
    description = 'Return after a 7+ day absence',
    condition = function(p)
      return p.streak and p.streak.had_comeback or false
    end,
  },

  -- === Meta Badges ===
  {
    id = 'improver',
    name = 'Improver',
    category = 'meta',
    description = 'Raise a lesson from ★ or ★★ to ★★★',
    condition = function(p) return count_improved_to_three(p) >= 1 end,
  },
  {
    id = 'dedicated_improver',
    name = 'Dedicated Improver',
    category = 'meta',
    description = 'Improve 10 lessons to ★★★',
    condition = function(p) return count_improved_to_three(p) >= 10 end,
  },
  {
    id = 'belt_collector',
    name = 'Belt Collector',
    category = 'meta',
    description = 'Earn 3 or more belt completion badges',
    condition = function(p)
      local belt_badges = 0
      local badges = p.badges or {}
      for i = 1, 12 do
        local belt_names = { 'white_belt', 'yellow_belt', 'orange_belt', 'green_belt',
          'blue_belt', 'purple_belt', 'red_belt', 'brown_belt', 'steel_belt',
          'black_belt', 'diamond_belt', 'master_belt' }
        if badges[belt_names[i]] then
          belt_badges = belt_badges + 1
        end
      end
      return belt_badges >= 3
    end,
  },
  {
    id = 'halfway_there',
    name = 'Halfway There',
    category = 'meta',
    description = 'Reach level 50',
    condition = function(p)
      return (p.profile and p.profile.level or 1) >= 50
    end,
  },
  {
    id = 'max_level',
    name = 'Max Level',
    category = 'meta',
    description = 'Reach level 100',
    condition = function(p)
      return (p.profile and p.profile.level or 1) >= 100
    end,
  },
  {
    id = 'reviewer',
    name = 'Reviewer',
    category = 'meta',
    description = 'Complete 10 spaced repetition drills',
    condition = function(p)
      return (p.review_stats and p.review_stats.total_drills or 0) >= 10
    end,
  },
  {
    id = 'dedicated_reviewer',
    name = 'Dedicated Reviewer',
    category = 'meta',
    description = 'Complete 50 spaced repetition drills',
    condition = function(p)
      return (p.review_stats and p.review_stats.total_drills or 0) >= 50
    end,
  },
  {
    id = 'daily_devotee',
    name = 'Daily Devotee',
    category = 'meta',
    description = 'Complete 30 daily challenges',
    condition = function(p)
      return (p.daily_stats and p.daily_stats.total_completed or 0) >= 30
    end,
  },
}

-- ============================================================================
-- Index for fast lookup
-- ============================================================================

---@type table<string, BadgeDef>
local index = {}
for _, badge in ipairs(M.ALL) do
  index[badge.id] = badge
end

-- ============================================================================
-- Public API
-- ============================================================================

---Get a badge definition by ID.
---@param badge_id string
---@return BadgeDef?
function M.get_by_id(badge_id)
  return index[badge_id]
end

---Check all badge conditions against current progress.
---Returns only *newly* unlocked badges (not already in progress.badges).
---@param progress table full progress state
---@return BadgeDef[] newly_unlocked
function M.check_all(progress)
  local earned = progress.badges or {}
  local newly_unlocked = {}

  for _, badge in ipairs(M.ALL) do
    if not earned[badge.id] then
      local ok, result = pcall(badge.condition, progress)
      if ok and result then
        table.insert(newly_unlocked, badge)
      end
    end
  end

  return newly_unlocked
end

---Get all badges grouped by category.
---@return table<string, BadgeDef[]>
function M.get_by_category()
  local cats = {}
  for _, badge in ipairs(M.ALL) do
    if not cats[badge.category] then
      cats[badge.category] = {}
    end
    table.insert(cats[badge.category], badge)
  end
  return cats
end

return M
