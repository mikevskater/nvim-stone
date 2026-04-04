-- stone/data/belts/black/init.lua
-- Black Belt: "Advanced Editing & Deep Vim" (Lessons 10.1-10.14)
-- Collects all individual lesson files in order.

local M = {}

---Return all Black Belt lesson definitions
---@return table[] lessons
function M.get_lessons()
  return {
    require('stone.data.belts.black.lesson_01'),
    require('stone.data.belts.black.lesson_02'),
    require('stone.data.belts.black.lesson_03'),
    require('stone.data.belts.black.lesson_04'),
    require('stone.data.belts.black.lesson_05'),
    require('stone.data.belts.black.lesson_06'),
    require('stone.data.belts.black.lesson_07'),
    require('stone.data.belts.black.lesson_08'),
    require('stone.data.belts.black.lesson_09'),
    require('stone.data.belts.black.lesson_10'),
    require('stone.data.belts.black.lesson_11'),
    require('stone.data.belts.black.lesson_12'),
    require('stone.data.belts.black.lesson_13'),
    require('stone.data.belts.black.lesson_14'),
  }
end

return M
