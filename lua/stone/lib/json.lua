-- stone/lib/json.lua
-- Single-purpose: JSON encode/decode with error handling.
-- Dependencies: none (uses vim.json)

local M = {}

---Encode a Lua value to JSON string.
---@param value any
---@return string? json
---@return string? error
function M.encode(value)
  local ok, result = pcall(vim.json.encode, value)
  if not ok then
    return nil, 'JSON encode error: ' .. tostring(result)
  end
  return result, nil
end

---Decode a JSON string to a Lua value.
---@param str string
---@return any? value
---@return string? error
function M.decode(str)
  local ok, result = pcall(vim.json.decode, str)
  if not ok then
    return nil, 'JSON decode error: ' .. tostring(result)
  end
  return result, nil
end

return M
