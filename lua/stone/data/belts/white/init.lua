-- stone/data/belts/white/init.lua
-- White Belt: "First Steps" (Lessons 1.1–1.12)
-- Collects all individual lesson files in order.

local M = {}

---Return all White Belt lesson definitions
---@return table[] lessons
function M.get_lessons()
  return {
    require('stone.data.belts.white.lesson_01'),
    require('stone.data.belts.white.lesson_02'),
    require('stone.data.belts.white.lesson_03'),
    require('stone.data.belts.white.lesson_04'),
    require('stone.data.belts.white.lesson_05'),
    require('stone.data.belts.white.lesson_06'),
    require('stone.data.belts.white.lesson_07'),
    require('stone.data.belts.white.lesson_08'),
    require('stone.data.belts.white.lesson_09'),
    require('stone.data.belts.white.lesson_10'),
    require('stone.data.belts.white.lesson_11'),
    require('stone.data.belts.white.lesson_12'),
  }
end

return M
