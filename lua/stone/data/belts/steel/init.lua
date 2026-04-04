-- stone/data/belts/steel/init.lua
-- Steel Belt: "Command Line & Ex Mastery" (Lessons 9.1-9.12)
-- Collects all individual lesson files in order.

local M = {}

---Return all Steel Belt lesson definitions
---@return table[] lessons
function M.get_lessons()
  return {
    require('stone.data.belts.steel.lesson_01'),
    require('stone.data.belts.steel.lesson_02'),
    require('stone.data.belts.steel.lesson_03'),
    require('stone.data.belts.steel.lesson_04'),
    require('stone.data.belts.steel.lesson_05'),
    require('stone.data.belts.steel.lesson_06'),
    require('stone.data.belts.steel.lesson_07'),
    require('stone.data.belts.steel.lesson_08'),
    require('stone.data.belts.steel.lesson_09'),
    require('stone.data.belts.steel.lesson_10'),
    require('stone.data.belts.steel.lesson_11'),
    require('stone.data.belts.steel.lesson_12'),
  }
end

return M
