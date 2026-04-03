-- stone/core/drill_generator.lua
-- Single-purpose: generate recall drill mini-lessons from overdue concepts.
-- Dependencies: none (pure logic — receives lessons as input)

local M = {}

---@class DrillLesson
---@field id string synthetic drill ID (e.g., "drill:dot-repeat")
---@field title string
---@field belt_name string
---@field belt integer
---@field concepts string[]
---@field estimated_minutes integer
---@field exercises table[]
---@field xp_base integer
---@field is_drill boolean always true
---@field source_concept string the concept being drilled
---@field keys_introduced string[]?

---Pick exercises from source lessons that are relevant to a concept.
---Selects 1-2 exercises per source lesson, preferring variety.
---@param concept_id string
---@param source_lessons table[] full lesson definitions
---@param max_exercises integer? max exercises to include (default 2)
---@return table[] selected exercises (copies with source attribution)
local function pick_exercises(concept_id, source_lessons, max_exercises)
  max_exercises = max_exercises or 2
  local candidates = {}

  for _, lesson in ipairs(source_lessons) do
    if lesson.exercises then
      for i, exercise in ipairs(lesson.exercises) do
        table.insert(candidates, {
          exercise = exercise,
          lesson_id = lesson.id,
          lesson_title = lesson.title,
          exercise_index = i,
          belt = lesson.belt or 1,
        })
      end
    end
  end

  -- If fewer candidates than max, return all
  if #candidates <= max_exercises then
    local result = {}
    for _, c in ipairs(candidates) do
      local ex = M._copy_exercise(c.exercise)
      ex._source_lesson = c.lesson_id
      table.insert(result, ex)
    end
    return result
  end

  -- Pick exercises spread across source lessons
  -- Strategy: one from each lesson, then fill remaining from longest lessons
  local by_lesson = {}
  for _, c in ipairs(candidates) do
    if not by_lesson[c.lesson_id] then
      by_lesson[c.lesson_id] = {}
    end
    table.insert(by_lesson[c.lesson_id], c)
  end

  local picked = {}
  local lesson_ids = {}
  for lid, _ in pairs(by_lesson) do
    table.insert(lesson_ids, lid)
  end

  -- One exercise per lesson (pick from the middle — not the trivial first one)
  for _, lid in ipairs(lesson_ids) do
    if #picked >= max_exercises then
      break
    end
    local exs = by_lesson[lid]
    local pick_idx = math.min(2, #exs) -- prefer 2nd exercise if available
    local c = exs[pick_idx]
    local ex = M._copy_exercise(c.exercise)
    ex._source_lesson = c.lesson_id
    table.insert(picked, ex)
  end

  -- Fill remaining slots from lessons with most exercises
  if #picked < max_exercises then
    for _, lid in ipairs(lesson_ids) do
      local exs = by_lesson[lid]
      for _, c in ipairs(exs) do
        if #picked >= max_exercises then
          break
        end
        -- Skip if already picked this exact exercise
        local already = false
        for _, p in ipairs(picked) do
          if p._source_lesson == c.lesson_id and p.instruction == c.exercise.instruction then
            already = true
            break
          end
        end
        if not already then
          local ex = M._copy_exercise(c.exercise)
          ex._source_lesson = c.lesson_id
          table.insert(picked, ex)
        end
      end
    end
  end

  return picked
end

---Generate a drill lesson for a single overdue concept.
---@param concept_id string
---@param concept_state ConceptRepState from scheduler
---@param source_lessons table[] full lesson definitions for source_lessons IDs
---@param max_exercises integer? (default 2)
---@return DrillLesson? nil if no exercises could be generated
function M.generate_drill(concept_id, concept_state, source_lessons, max_exercises)
  max_exercises = max_exercises or 2

  if #source_lessons == 0 then
    return nil
  end

  local exercises = pick_exercises(concept_id, source_lessons, max_exercises)
  if #exercises == 0 then
    return nil
  end

  -- Derive belt info from first source lesson
  local ref_lesson = source_lessons[1]
  local belt = ref_lesson.belt or 1
  local belt_name = ref_lesson.belt_name or 'white'

  -- Collect keys_introduced from all source lessons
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

  -- Format concept name for display
  local display_name = concept_id:gsub('%-', ' ')
  display_name = display_name:sub(1, 1):upper() .. display_name:sub(2)

  -- Drill XP is 50% of the source belt's base XP
  local xp_base = math.floor((ref_lesson.xp_base or 100) * 0.5)

  ---@type DrillLesson
  local drill = {
    id = 'drill:' .. concept_id,
    title = 'Recall: ' .. display_name,
    belt_name = belt_name,
    belt = belt,
    concepts = { concept_id },
    estimated_minutes = 1,
    exercises = exercises,
    xp_base = xp_base,
    is_drill = true,
    source_concept = concept_id,
    keys_introduced = #keys > 0 and keys or nil,
    intro = {
      text = string.format(
        'Time to review "%s"! This is a quick recall drill — %d short exercise%s to refresh your muscle memory.',
        display_name,
        #exercises,
        #exercises == 1 and '' or 's'
      ),
      key_takeaways = {},
    },
    summary = {
      text = string.format('You reviewed "%s". Keep practicing to strengthen this skill!', display_name),
      key_takeaways = {},
    },
  }

  return drill
end

---Generate drill lessons for a list of overdue concepts.
---@param drill_queue table[] from scheduler.get_drill_queue() — { concept_id, state, score }
---@param lesson_lookup fun(lesson_id: string): table? function to resolve lesson ID → definition
---@return DrillLesson[] drill lessons ready for the runner
function M.generate_drills(drill_queue, lesson_lookup)
  local drills = {}

  for _, entry in ipairs(drill_queue) do
    local source_lessons = {}
    for _, lesson_id in ipairs(entry.state.source_lessons) do
      local lesson = lesson_lookup(lesson_id)
      if lesson then
        table.insert(source_lessons, lesson)
      end
    end

    local drill = M.generate_drill(entry.concept_id, entry.state, source_lessons)
    if drill then
      table.insert(drills, drill)
    end
  end

  return drills
end

---Shallow-copy an exercise table (so drills don't mutate originals).
---@param exercise table
---@return table copy
function M._copy_exercise(exercise)
  local copy = {}
  for k, v in pairs(exercise) do
    if type(v) == 'table' then
      -- Shallow copy one level (sufficient for exercise fields)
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
