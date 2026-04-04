-- stone/data/belts/brown/init.lua
-- Brown Belt: "Macros & Automation" (Lessons 8.1-8.12)
-- Collects all individual lesson files in order.

local M = {}

---Return all Brown Belt lesson definitions
---@return table[] lessons
function M.get_lessons()
  return {
    require('stone.data.belts.brown.lesson_01'),
    require('stone.data.belts.brown.lesson_02'),
    require('stone.data.belts.brown.lesson_03'),
    require('stone.data.belts.brown.lesson_04'),
    require('stone.data.belts.brown.lesson_05'),
    require('stone.data.belts.brown.lesson_06'),
    require('stone.data.belts.brown.lesson_07'),
    require('stone.data.belts.brown.lesson_08'),
    require('stone.data.belts.brown.lesson_09'),
    require('stone.data.belts.brown.lesson_10'),
    require('stone.data.belts.brown.lesson_11'),
    require('stone.data.belts.brown.lesson_12'),
  }
end

return M
