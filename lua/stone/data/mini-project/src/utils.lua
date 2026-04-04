-- Mini-project utility module
-- Used as context for Diamond Belt exercises

local M = {}

---Capitalize the first letter of a string.
---@param str string
---@return string
function M.capitalize(str)
  if str == "" then return "" end
  return str:sub(1, 1):upper() .. str:sub(2)
end

---Remove leading and trailing whitespace.
---@param str string
---@return string
function M.trim(str)
  return str:match("^%s*(.-)%s*$")
end

---Split a string by a delimiter.
---@param str string
---@param sep string
---@return string[]
function M.split(str, sep)
  local result = {}
  for part in str:gmatch("([^" .. sep .. "]+)") do
    table.insert(result, part)
  end
  return result
end

return M
