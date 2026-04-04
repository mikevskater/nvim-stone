-- stone/data/belts/red/init.lua
-- Red Belt: "Windows, Buffers & Tabs" (Lessons 7.1-7.12)
-- Collects all individual lesson files in order.

local M = {}

---Return all Red Belt lesson definitions
---@return table[] lessons
function M.get_lessons()
  return {
    require('stone.data.belts.red.lesson_01'),
    require('stone.data.belts.red.lesson_02'),
    require('stone.data.belts.red.lesson_03'),
    require('stone.data.belts.red.lesson_04'),
    require('stone.data.belts.red.lesson_05'),
    require('stone.data.belts.red.lesson_06'),
    require('stone.data.belts.red.lesson_07'),
    require('stone.data.belts.red.lesson_08'),
    require('stone.data.belts.red.lesson_09'),
    require('stone.data.belts.red.lesson_10'),
    require('stone.data.belts.red.lesson_11'),
    require('stone.data.belts.red.lesson_12'),
  }
end

return M
