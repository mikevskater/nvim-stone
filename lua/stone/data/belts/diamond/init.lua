-- stone/data/belts/diamond/init.lua
-- Diamond Belt: "Neovim-Specific Power" (Lessons 11.1-11.14)
-- Collects all individual lesson files in order.

local M = {}

---Return all Diamond Belt lesson definitions
---@return table[] lessons
function M.get_lessons()
  return {
    require('stone.data.belts.diamond.lesson_01'),
    require('stone.data.belts.diamond.lesson_02'),
    require('stone.data.belts.diamond.lesson_03'),
    require('stone.data.belts.diamond.lesson_04'),
    require('stone.data.belts.diamond.lesson_05'),
    require('stone.data.belts.diamond.lesson_06'),
    require('stone.data.belts.diamond.lesson_07'),
    require('stone.data.belts.diamond.lesson_08'),
    require('stone.data.belts.diamond.lesson_09'),
    require('stone.data.belts.diamond.lesson_10'),
    require('stone.data.belts.diamond.lesson_11'),
    require('stone.data.belts.diamond.lesson_12'),
    require('stone.data.belts.diamond.lesson_13'),
    require('stone.data.belts.diamond.lesson_14'),
  }
end

return M
