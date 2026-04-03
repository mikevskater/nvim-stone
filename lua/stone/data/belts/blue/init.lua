-- stone/data/belts/blue/init.lua
-- Blue Belt: "Search & Replace Mastery" (Lessons 5.1-5.12)
-- Collects all individual lesson files in order.

local M = {}

---Return all Blue Belt lesson definitions
---@return table[] lessons
function M.get_lessons()
  return {
    require('stone.data.belts.blue.lesson_01'),
    require('stone.data.belts.blue.lesson_02'),
    require('stone.data.belts.blue.lesson_03'),
    require('stone.data.belts.blue.lesson_04'),
    require('stone.data.belts.blue.lesson_05'),
    require('stone.data.belts.blue.lesson_06'),
    require('stone.data.belts.blue.lesson_07'),
    require('stone.data.belts.blue.lesson_08'),
    require('stone.data.belts.blue.lesson_09'),
    require('stone.data.belts.blue.lesson_10'),
    require('stone.data.belts.blue.lesson_11'),
    require('stone.data.belts.blue.lesson_12'),
  }
end

return M
