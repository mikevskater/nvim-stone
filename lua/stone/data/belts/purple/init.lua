-- stone/data/belts/purple/init.lua
-- Purple Belt: "Registers & Marks" (Lessons 6.1-6.12)
-- Collects all individual lesson files in order.

local M = {}

---Return all Purple Belt lesson definitions
---@return table[] lessons
function M.get_lessons()
  return {
    require('stone.data.belts.purple.lesson_01'),
    require('stone.data.belts.purple.lesson_02'),
    require('stone.data.belts.purple.lesson_03'),
    require('stone.data.belts.purple.lesson_04'),
    require('stone.data.belts.purple.lesson_05'),
    require('stone.data.belts.purple.lesson_06'),
    require('stone.data.belts.purple.lesson_07'),
    require('stone.data.belts.purple.lesson_08'),
    require('stone.data.belts.purple.lesson_09'),
    require('stone.data.belts.purple.lesson_10'),
    require('stone.data.belts.purple.lesson_11'),
    require('stone.data.belts.purple.lesson_12'),
  }
end

return M
