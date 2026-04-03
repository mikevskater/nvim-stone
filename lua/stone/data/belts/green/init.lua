-- stone/data/belts/green/init.lua
-- Green Belt: "Insert Mode Mastery" (Lessons 4.1-4.10)
-- Collects all individual lesson files in order.

local M = {}

---Return all Green Belt lesson definitions
---@return table[] lessons
function M.get_lessons()
  return {
    require('stone.data.belts.green.lesson_01'),
    require('stone.data.belts.green.lesson_02'),
    require('stone.data.belts.green.lesson_03'),
    require('stone.data.belts.green.lesson_04'),
    require('stone.data.belts.green.lesson_05'),
    require('stone.data.belts.green.lesson_06'),
    require('stone.data.belts.green.lesson_07'),
    require('stone.data.belts.green.lesson_08'),
    require('stone.data.belts.green.lesson_09'),
    require('stone.data.belts.green.lesson_10'),
  }
end

return M
