-- stone/data/belts/orange/init.lua
-- Orange Belt: "Text Objects & Visual Mode" (Lessons 3.1–3.14)
-- Collects all individual lesson files in order.

local M = {}

---Return all Orange Belt lesson definitions
---@return table[] lessons
function M.get_lessons()
  return {
    require('stone.data.belts.orange.lesson_01'),
    require('stone.data.belts.orange.lesson_02'),
    require('stone.data.belts.orange.lesson_03'),
    require('stone.data.belts.orange.lesson_04'),
    require('stone.data.belts.orange.lesson_05'),
    require('stone.data.belts.orange.lesson_06'),
    require('stone.data.belts.orange.lesson_07'),
    require('stone.data.belts.orange.lesson_08'),
    require('stone.data.belts.orange.lesson_09'),
    require('stone.data.belts.orange.lesson_10'),
    require('stone.data.belts.orange.lesson_11'),
    require('stone.data.belts.orange.lesson_12'),
    require('stone.data.belts.orange.lesson_13'),
    require('stone.data.belts.orange.lesson_14'),
  }
end

return M
