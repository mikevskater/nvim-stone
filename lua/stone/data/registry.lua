-- stone/data/registry.lua
-- Single-purpose: lesson index, lookup, and ordering queries.
-- Dependencies: data/curriculum

local curriculum = require('stone.data.curriculum')

local M = {}

---@type table<string, table> lesson_id -> lesson definition
local index = {}

---@type table[] ordered list of all lessons
local ordered = {}

---@type boolean
local loaded = false

---Build the lesson index from curriculum data.
function M.load()
  if loaded then
    return
  end

  ordered = curriculum.load_all()
  index = {}
  for _, lesson in ipairs(ordered) do
    index[lesson.id] = lesson
  end

  -- Also load test lessons as fallback
  local ok, test = pcall(require, 'stone.data.test_lessons')
  if ok then
    for _, lesson in ipairs(test.get_lessons()) do
      if not index[lesson.id] then
        index[lesson.id] = lesson
        table.insert(ordered, lesson)
      end
    end
  end

  loaded = true
end

---Get a lesson by ID.
---@param lesson_id string
---@return table? lesson
function M.get(lesson_id)
  M.load()
  return index[lesson_id]
end

---Get all lessons in order.
---@return table[]
function M.get_all()
  M.load()
  return ordered
end

---Get the next lesson after a given lesson ID.
---@param lesson_id string
---@return table? next_lesson
function M.get_next(lesson_id)
  M.load()
  for i, lesson in ipairs(ordered) do
    if lesson.id == lesson_id and i < #ordered then
      return ordered[i + 1]
    end
  end
  return nil
end

---Get all lessons for a specific belt.
---@param belt_number integer
---@return table[]
function M.get_belt_lessons(belt_number)
  M.load()
  local result = {}
  for _, lesson in ipairs(ordered) do
    if lesson.belt == belt_number then
      table.insert(result, lesson)
    end
  end
  return result
end

---Get the first incomplete lesson in an unlocked belt (for "Continue" action).
---@param progress table full progress state
---@return table? next_lesson
function M.get_next_incomplete(progress)
  M.load()
  local lesson_progress = progress.lessons or {}
  for _, lesson in ipairs(ordered) do
    if not lesson_progress[lesson.id] then
      if M.is_belt_unlocked(lesson.belt or 1, progress) then
        return lesson
      end
    end
  end
  return nil
end

---Check if a belt is unlocked based on previous belt completion.
---Belt 1 is always unlocked. Belt N+1 requires threshold% of Belt N.
---@param belt_num integer
---@param progress table full progress state
---@return boolean unlocked
function M.is_belt_unlocked(belt_num, progress)
  if belt_num <= 1 then
    return true
  end

  local config = require('stone.config').get()
  local threshold = config.scoring.belt_unlock_threshold or 0.8

  local prev_lessons = M.get_belt_lessons(belt_num - 1)
  if #prev_lessons == 0 then
    return true
  end

  local completed = 0
  local lesson_progress = progress.lessons or {}
  for _, lesson in ipairs(prev_lessons) do
    if lesson_progress[lesson.id] then
      completed = completed + 1
    end
  end

  return (completed / #prev_lessons) >= threshold
end

---Force re-index (e.g., after adding belt modules).
function M.reload()
  loaded = false
  index = {}
  ordered = {}
  M.load()
end

return M
