-- stone/data/belts/yellow/init.lua
-- Yellow Belt: "The Grammar of Vim" (Lessons 2.1–2.14)
-- Collects all individual lesson files in order.

local M = {}

---Return all Yellow Belt lesson definitions
---@return table[] lessons
function M.get_lessons()
  return {
    require('stone.data.belts.yellow.lesson_01'),
    require('stone.data.belts.yellow.lesson_02'),
    require('stone.data.belts.yellow.lesson_03'),
    require('stone.data.belts.yellow.lesson_04'),
    require('stone.data.belts.yellow.lesson_05'),
    require('stone.data.belts.yellow.lesson_06'),
    require('stone.data.belts.yellow.lesson_07'),
    require('stone.data.belts.yellow.lesson_08'),
    require('stone.data.belts.yellow.lesson_09'),
    require('stone.data.belts.yellow.lesson_10'),
    require('stone.data.belts.yellow.lesson_11'),
    require('stone.data.belts.yellow.lesson_12'),
    require('stone.data.belts.yellow.lesson_13'),
    require('stone.data.belts.yellow.lesson_14'),
  }
end

return M
