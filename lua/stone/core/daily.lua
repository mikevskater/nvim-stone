-- stone/core/daily.lua
-- Single-purpose: date-seeded daily challenge generation (pure logic).
-- Dependencies: lib/date

local date = require('stone.lib.date')

local M = {}

---@class DailyChallenge
---@field id string synthetic ID (e.g., "daily:2026-04-03")
---@field title string
---@field belt_name string
---@field belt integer
---@field concepts string[]
---@field estimated_minutes integer
---@field exercises table[]
---@field xp_base integer 75% of source belt XP
---@field is_daily boolean always true
---@field date string YYYY-MM-DD the challenge is for
---@field source_concept string the concept being challenged
---@field keys_introduced string[]?

---@class DailyState
---@field last_date string? YYYY-MM-DD of last completed daily
---@field completed_count integer total dailies completed
---@field streak integer consecutive days with daily completed

---Simple deterministic hash from a string to an integer.
---Used to seed daily challenge selection from the date.
---@param str string
---@return integer hash (positive)
function M._hash(str)
  local h = 5381
  for i = 1, #str do
    h = ((h * 33) + str:byte(i)) % 2147483647
  end
  return h
end

---Select a concept for today's daily challenge.
---Deterministic: same date + same concepts = same selection.
---@param today string YYYY-MM-DD
---@param concept_ids string[] list of eligible concept IDs (from completed lessons)
---@return string? concept_id (nil if no concepts available)
function M.select_concept(today, concept_ids)
  if #concept_ids == 0 then
    return nil
  end

  -- Sort for deterministic ordering regardless of table iteration order
  local sorted = {}
  for _, id in ipairs(concept_ids) do
    table.insert(sorted, id)
  end
  table.sort(sorted)

  local hash = M._hash(today)
  local index = (hash % #sorted) + 1
  return sorted[index]
end

---Pick exercises for a daily challenge from source lessons.
---Selects 2-3 exercises deterministically based on date seed.
---@param today string YYYY-MM-DD
---@param source_lessons table[] lesson definitions that teach the concept
---@param max_exercises integer? (default 3)
---@return table[] selected exercises (copies)
function M._pick_exercises(today, source_lessons, max_exercises)
  max_exercises = max_exercises or 3
  local candidates = {}

  for _, lesson in ipairs(source_lessons) do
    if lesson.exercises then
      for _, exercise in ipairs(lesson.exercises) do
        table.insert(candidates, {
          exercise = exercise,
          lesson_id = lesson.id,
          belt = lesson.belt or 1,
        })
      end
    end
  end

  if #candidates == 0 then
    return {}
  end

  -- Deterministic shuffle using date hash
  local hash = M._hash(today .. ':exercises')
  local picked = {}

  if #candidates <= max_exercises then
    for _, c in ipairs(candidates) do
      table.insert(picked, M._copy_exercise(c.exercise))
    end
    return picked
  end

  -- Pick exercises spread across the candidate pool using hash offsets
  local used = {}
  for i = 1, max_exercises do
    local idx = ((hash + i * 7919) % #candidates) + 1
    -- Find next unused index
    local attempts = 0
    while used[idx] and attempts < #candidates do
      idx = (idx % #candidates) + 1
      attempts = attempts + 1
    end
    if not used[idx] then
      used[idx] = true
      table.insert(picked, M._copy_exercise(candidates[idx].exercise))
    end
  end

  return picked
end

---Generate the daily challenge for a given date.
---@param today string YYYY-MM-DD
---@param concept_ids string[] all eligible concept IDs
---@param concept_lessons table<string, string[]> concept_id → list of lesson IDs
---@param lesson_lookup fun(lesson_id: string): table? resolves lesson ID → definition
---@return DailyChallenge? nil if no concepts or exercises available
function M.generate(today, concept_ids, concept_lessons, lesson_lookup)
  local concept_id = M.select_concept(today, concept_ids)
  if not concept_id then
    return nil
  end

  -- Resolve source lessons for this concept
  local lesson_ids = concept_lessons[concept_id] or {}
  local source_lessons = {}
  for _, lid in ipairs(lesson_ids) do
    local lesson = lesson_lookup(lid)
    if lesson then
      table.insert(source_lessons, lesson)
    end
  end

  if #source_lessons == 0 then
    return nil
  end

  local exercises = M._pick_exercises(today, source_lessons, 3)
  if #exercises == 0 then
    return nil
  end

  -- Derive belt info from first source lesson
  local ref_lesson = source_lessons[1]
  local belt = ref_lesson.belt or 1
  local belt_name = ref_lesson.belt_name or 'white'

  -- Collect keys from source lessons
  local keys = {}
  local seen_keys = {}
  for _, lesson in ipairs(source_lessons) do
    for _, k in ipairs(lesson.keys_introduced or {}) do
      if not seen_keys[k] then
        seen_keys[k] = true
        table.insert(keys, k)
      end
    end
  end

  -- Daily XP is 75% of the source belt's base XP (per design doc)
  local xp_base = math.floor((ref_lesson.xp_base or 100) * 0.75)

  -- Format concept name for display
  local display_name = concept_id:gsub('%-', ' ')
  display_name = display_name:sub(1, 1):upper() .. display_name:sub(2)

  ---@type DailyChallenge
  local challenge = {
    id = 'daily:' .. today,
    title = 'Daily Challenge: ' .. display_name,
    belt_name = belt_name,
    belt = belt,
    concepts = { concept_id },
    estimated_minutes = 2,
    exercises = exercises,
    xp_base = xp_base,
    is_daily = true,
    date = today,
    source_concept = concept_id,
    keys_introduced = #keys > 0 and keys or nil,
    intro = {
      text = string.format(
        "Today's challenge focuses on \"%s\". Complete %d exercise%s to earn your daily XP!",
        display_name,
        #exercises,
        #exercises == 1 and '' or 's'
      ),
      key_takeaways = {},
    },
    summary = {
      text = string.format("Daily challenge complete! You practiced \"%s\".", display_name),
      key_takeaways = {},
    },
  }

  return challenge
end

---Check if the daily challenge has already been completed today.
---@param daily_state DailyState?
---@param today string? YYYY-MM-DD (defaults to today)
---@return boolean
function M.is_completed_today(daily_state, today)
  if not daily_state or not daily_state.last_date then
    return false
  end
  today = today or date.today()
  return date.same_day(daily_state.last_date, today)
end

---Update daily state after completing a daily challenge.
---@param daily_state DailyState?
---@param today string? YYYY-MM-DD (defaults to today)
---@return DailyState updated state
function M.record_completion(daily_state, today)
  today = today or date.today()

  daily_state = daily_state or {
    last_date = nil,
    completed_count = 0,
    streak = 0,
  }

  local new_streak
  if daily_state.last_date and date.is_next_day(today, daily_state.last_date) then
    new_streak = daily_state.streak + 1
  elseif daily_state.last_date and date.same_day(today, daily_state.last_date) then
    -- Already completed today, keep streak
    new_streak = daily_state.streak
  else
    new_streak = 1
  end

  return {
    last_date = today,
    completed_count = daily_state.completed_count + 1,
    streak = new_streak,
  }
end

---Build the concept→lessons mapping from spaced_rep state.
---Convenience function to extract concept_lessons from progress data.
---@param spaced_rep table<string, ConceptRepState>
---@return string[] concept_ids list of all concept IDs
---@return table<string, string[]> concept_lessons concept_id → source lesson IDs
function M.extract_concepts(spaced_rep)
  local concept_ids = {}
  local concept_lessons = {}

  for concept_id, state in pairs(spaced_rep) do
    table.insert(concept_ids, concept_id)
    concept_lessons[concept_id] = state.source_lessons or {}
  end

  return concept_ids, concept_lessons
end

---Shallow-copy an exercise table.
---@param exercise table
---@return table copy
function M._copy_exercise(exercise)
  local copy = {}
  for k, v in pairs(exercise) do
    if type(v) == 'table' then
      local t = {}
      for k2, v2 in pairs(v) do
        t[k2] = v2
      end
      copy[k] = t
    else
      copy[k] = v
    end
  end
  return copy
end

return M
