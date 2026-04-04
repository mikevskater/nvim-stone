-- stone/data/belts/master/init.lua
-- Master Belt: "Efficiency, Workflows & Mastery" (Lessons 12.1-12.14)
-- Collects all individual lesson files in order.

local M = {}

---Return all Master Belt lesson definitions
---@return table[] lessons
function M.get_lessons()
  return {
    require('stone.data.belts.master.lesson_01'),
    require('stone.data.belts.master.lesson_02'),
    require('stone.data.belts.master.lesson_03'),
    require('stone.data.belts.master.lesson_04'),
    require('stone.data.belts.master.lesson_05'),
    require('stone.data.belts.master.lesson_06'),
    require('stone.data.belts.master.lesson_07'),
    require('stone.data.belts.master.lesson_08'),
    require('stone.data.belts.master.lesson_09'),
    require('stone.data.belts.master.lesson_10'),
    require('stone.data.belts.master.lesson_11'),
    require('stone.data.belts.master.lesson_12'),
    require('stone.data.belts.master.lesson_13'),
    require('stone.data.belts.master.lesson_14'),
  }
end

return M
