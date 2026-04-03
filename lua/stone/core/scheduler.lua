-- stone/core/scheduler.lua
-- Single-purpose: SM-2 inspired spaced repetition algorithm at concept level.
-- Dependencies: lib/date

local date = require('stone.lib.date')

local M = {}

---@class ConceptRepState
---@field source_lessons string[] lesson IDs that teach this concept
---@field interval_days integer days until next review
---@field ease_factor number multiplier for interval growth (starts at 2.5)
---@field next_review string YYYY-MM-DD of next scheduled review
---@field last_star integer star rating from last review (1-3)
---@field review_count integer total times reviewed

---Default ease factor for new concepts.
M.DEFAULT_EASE = 2.5

---Minimum ease factor (floor).
M.MIN_EASE = 1.3

---Initial interval in days for a new concept.
M.INITIAL_INTERVAL = 1

---Create initial tracking state for a newly completed concept.
---@param lesson_id string the lesson that introduced this concept
---@param stars integer star rating earned (1-3)
---@param today string? YYYY-MM-DD (defaults to today)
---@return ConceptRepState
function M.init_concept(lesson_id, stars, today)
  today = today or date.today()
  local interval = M.INITIAL_INTERVAL
  if stars >= 3 then
    interval = 3
  elseif stars >= 2 then
    interval = 2
  end

  local next_review = M._add_days(today, interval)

  return {
    source_lessons = { lesson_id },
    interval_days = interval,
    ease_factor = M.DEFAULT_EASE,
    next_review = next_review,
    last_star = stars,
    review_count = 0,
  }
end

---Register a lesson as a source for an existing concept (when multiple lessons teach the same concept).
---@param concept_state ConceptRepState
---@param lesson_id string
---@return ConceptRepState updated state
function M.add_source_lesson(concept_state, lesson_id)
  for _, id in ipairs(concept_state.source_lessons) do
    if id == lesson_id then
      return concept_state
    end
  end
  table.insert(concept_state.source_lessons, lesson_id)
  return concept_state
end

---Update a concept's review state after a recall drill or practice.
---
---Performance effects (from design doc):
---  ★★★: interval x 2.5, ease +0.1
---  ★★:  interval x 2.0, ease unchanged
---  ★:   interval x 1.2, ease -0.1
---  fail (0 stars): interval reset to 1, ease -0.2
---
---@param concept_state ConceptRepState
---@param stars integer star rating from review (0-3, 0 = failed)
---@param today string? YYYY-MM-DD (defaults to today)
---@return ConceptRepState updated state
function M.update_after_review(concept_state, stars, today)
  today = today or date.today()

  local new_interval
  local new_ease = concept_state.ease_factor

  if stars >= 3 then
    new_interval = math.floor(concept_state.interval_days * 2.5)
    new_ease = concept_state.ease_factor + 0.1
  elseif stars >= 2 then
    new_interval = math.floor(concept_state.interval_days * 2.0)
  elseif stars >= 1 then
    new_interval = math.max(1, math.floor(concept_state.interval_days * 1.2))
    new_ease = concept_state.ease_factor - 0.1
  else
    -- Failed review
    new_interval = 1
    new_ease = concept_state.ease_factor - 0.2
  end

  -- Enforce ease floor
  if new_ease < M.MIN_EASE then
    new_ease = M.MIN_EASE
  end

  -- Cap interval at 180 days
  if new_interval > 180 then
    new_interval = 180
  end

  return {
    source_lessons = concept_state.source_lessons,
    interval_days = new_interval,
    ease_factor = new_ease,
    next_review = M._add_days(today, new_interval),
    last_star = stars,
    review_count = concept_state.review_count + 1,
  }
end

---Calculate how overdue a concept is. Higher score = more urgent.
---
---Formula: days_overdue / (last_star * ease_factor)
---Concepts not yet due return a negative score.
---
---@param concept_state ConceptRepState
---@param today string? YYYY-MM-DD (defaults to today)
---@return number overdue_score (positive = overdue, negative = not yet due)
function M.overdue_score(concept_state, today)
  today = today or date.today()
  local days_until = date.diff_days(concept_state.next_review, today)
  if days_until == nil then
    return 0
  end

  -- days_until is positive if next_review is in the future
  -- We want days_overdue: negative days_until = overdue
  local days_overdue = -days_until

  local star_factor = math.max(concept_state.last_star, 1)
  local ease = math.max(concept_state.ease_factor, M.MIN_EASE)

  return days_overdue / (star_factor * ease)
end

---Get all overdue concepts sorted by urgency (most overdue first).
---@param spaced_rep table<string, ConceptRepState> concept_id → state
---@param today string? YYYY-MM-DD (defaults to today)
---@return table[] list of { concept_id: string, state: ConceptRepState, score: number }
function M.get_overdue(spaced_rep, today)
  today = today or date.today()
  local overdue = {}

  for concept_id, state in pairs(spaced_rep) do
    local score = M.overdue_score(state, today)
    if score > 0 then
      table.insert(overdue, {
        concept_id = concept_id,
        state = state,
        score = score,
      })
    end
  end

  -- Sort by score descending (most overdue first)
  table.sort(overdue, function(a, b)
    return a.score > b.score
  end)

  return overdue
end

---Get the count of concepts due for review.
---@param spaced_rep table<string, ConceptRepState> concept_id → state
---@param today string? YYYY-MM-DD (defaults to today)
---@return integer
function M.get_due_count(spaced_rep, today)
  today = today or date.today()
  local count = 0
  for _, state in pairs(spaced_rep) do
    if M.overdue_score(state, today) > 0 then
      count = count + 1
    end
  end
  return count
end

---Get the top N most overdue concepts for a recall drill session.
---@param spaced_rep table<string, ConceptRepState>
---@param n integer? number of concepts to return (default 3)
---@param today string? YYYY-MM-DD
---@return table[] list of { concept_id, state, score }
function M.get_drill_queue(spaced_rep, n, today)
  n = n or 3
  local overdue = M.get_overdue(spaced_rep, today)
  local result = {}
  for i = 1, math.min(n, #overdue) do
    table.insert(result, overdue[i])
  end
  return result
end

---Register all concepts from a completed lesson into the spaced_rep table.
---Only adds concepts that aren't already tracked. Existing concepts get the
---lesson added as a source.
---@param spaced_rep table<string, ConceptRepState>
---@param lesson table lesson definition (must have .id and .concepts fields)
---@param stars integer star rating earned
---@param today string? YYYY-MM-DD
---@return table<string, ConceptRepState> updated spaced_rep
function M.register_lesson_concepts(spaced_rep, lesson, stars, today)
  if not lesson.concepts then
    return spaced_rep
  end

  for _, concept_id in ipairs(lesson.concepts) do
    if spaced_rep[concept_id] then
      M.add_source_lesson(spaced_rep[concept_id], lesson.id)
    else
      spaced_rep[concept_id] = M.init_concept(lesson.id, stars, today)
    end
  end

  return spaced_rep
end

---Add days to a YYYY-MM-DD date string.
---@param date_str string
---@param days integer
---@return string YYYY-MM-DD
function M._add_days(date_str, days)
  local epoch = date.parse(date_str)
  if not epoch then
    return date_str
  end
  local future = epoch + (days * 86400)
  return os.date('%Y-%m-%d', future)
end

return M
