-- stone/lib/fs.lua
-- Single-purpose: file read/write with atomic save.
-- Dependencies: none (uses vim.fn for I/O)

local M = {}

---Read entire file contents.
---@param path string
---@return string? content
---@return string? error
function M.read_file(path)
  local fd = io.open(path, 'r')
  if not fd then
    return nil, 'Cannot open file: ' .. path
  end
  local content = fd:read('*a')
  fd:close()
  return content, nil
end

---Write content to file (direct write).
---@param path string
---@param content string
---@return boolean success
---@return string? error
function M.write_file(path, content)
  local fd = io.open(path, 'w')
  if not fd then
    return false, 'Cannot open file for writing: ' .. path
  end
  fd:write(content)
  fd:close()
  return true, nil
end

---Write content atomically (write to temp, then rename).
---@param path string
---@param content string
---@return boolean success
---@return string? error
function M.atomic_write(path, content)
  local tmp_path = path .. '.tmp'

  local fd = io.open(tmp_path, 'w')
  if not fd then
    return false, 'Cannot open temp file for writing: ' .. tmp_path
  end
  fd:write(content)
  fd:flush()
  fd:close()

  -- On Windows, os.rename fails if target exists — remove it first
  os.remove(path)

  local ok, err = os.rename(tmp_path, path)
  if not ok then
    os.remove(tmp_path)
    return false, 'Cannot rename temp file: ' .. (err or 'unknown error')
  end

  return true, nil
end

---Ensure a directory exists, creating parents as needed.
---@param dir_path string
---@return boolean success
function M.ensure_dir(dir_path)
  return vim.fn.mkdir(dir_path, 'p') == 1
end

---Check if a file exists.
---@param path string
---@return boolean
function M.file_exists(path)
  return vim.fn.filereadable(path) == 1
end

---Delete a file if it exists.
---@param path string
---@return boolean success
function M.delete_file(path)
  if M.file_exists(path) then
    return os.remove(path) ~= nil
  end
  return true
end

---Check if a directory exists.
---@param path string
---@return boolean
function M.dir_exists(path)
  return vim.fn.isdirectory(path) == 1
end

return M
