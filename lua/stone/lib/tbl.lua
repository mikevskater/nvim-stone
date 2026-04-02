-- stone/lib/tbl.lua
-- Single-purpose: table utilities (deep_copy, deep_equal, merge).
-- Dependencies: none

local M = {}

---Deep copy a table.
---@param t table
---@return table
function M.deep_copy(t)
  if type(t) ~= 'table' then
    return t
  end
  local copy = {}
  for k, v in pairs(t) do
    copy[M.deep_copy(k)] = M.deep_copy(v)
  end
  return setmetatable(copy, getmetatable(t))
end

---Deep equality check for two values.
---@param a any
---@param b any
---@return boolean
function M.deep_equal(a, b)
  if type(a) ~= type(b) then
    return false
  end
  if type(a) ~= 'table' then
    return a == b
  end
  for k, v in pairs(a) do
    if not M.deep_equal(v, b[k]) then
      return false
    end
  end
  for k in pairs(b) do
    if a[k] == nil then
      return false
    end
  end
  return true
end

---Shallow merge of source into target (source wins).
---@param target table
---@param source table
---@return table target
function M.merge(target, source)
  for k, v in pairs(source) do
    target[k] = v
  end
  return target
end

return M
