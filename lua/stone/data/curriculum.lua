-- stone/data/curriculum.lua
-- Single-purpose: load lesson definitions from belt modules.
-- Dependencies: none

local M = {}

---@type string[] belt names in order
M.BELT_ORDER = {
  'white', 'yellow', 'orange', 'green', 'blue', 'purple',
  'red', 'brown', 'steel', 'black', 'diamond', 'master',
}

---Load all lessons from a specific belt module.
---@param belt_name string
---@return table[]? lessons (nil if belt module doesn't exist)
function M.load_belt(belt_name)
  local ok, belt_module = pcall(require, 'stone.data.belts.' .. belt_name)
  if not ok then
    return nil
  end
  if type(belt_module) == 'table' and type(belt_module.get_lessons) == 'function' then
    return belt_module.get_lessons()
  end
  if type(belt_module) == 'table' then
    return belt_module
  end
  return nil
end

---Load all available lessons from all belt modules.
---@return table[] all_lessons
function M.load_all()
  local all = {}
  for _, belt_name in ipairs(M.BELT_ORDER) do
    local lessons = M.load_belt(belt_name)
    if lessons then
      for _, lesson in ipairs(lessons) do
        table.insert(all, lesson)
      end
    end
  end
  return all
end

return M
