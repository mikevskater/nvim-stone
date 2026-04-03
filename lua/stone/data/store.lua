-- stone/data/store.lua
-- Single-purpose: read/write progress JSON to stdpath('data')/stone/progress.json.
-- Dependencies: lib/fs, lib/json

local fs = require('stone.lib.fs')
local json = require('stone.lib.json')

local M = {}

---@type string
local data_dir

---@type string
local progress_path

---Default empty progress state for first run.
---@return table
local function empty_state()
  return {
    version = 1,
    profile = {
      total_xp = 0,
      level = 1,
      rank = 'Wanderer',
      current_belt = 1,
    },
    streak = {
      current = 0,
      longest = 0,
      last_date = nil,
      shield_available = false,
    },
    lessons = {},
    concepts = {},
    badges = {},
    spaced_rep = {},
    daily = nil,
  }
end

---Initialize paths. Called once on setup.
function M.init()
  data_dir = vim.fn.stdpath('data') .. '/stone'
  progress_path = data_dir .. '/progress.json'
end

---Load progress from disk. Creates default state if file doesn't exist.
---@return table progress
---@return boolean is_first_run
function M.load()
  if not fs.file_exists(progress_path) then
    local state = empty_state()
    M.save(state)
    return state, true
  end

  local content, read_err = fs.read_file(progress_path)
  if not content then
    vim.notify('Stone: failed to read progress: ' .. (read_err or ''), vim.log.levels.WARN)
    return empty_state(), true
  end

  local data, decode_err = json.decode(content)
  if not data then
    vim.notify('Stone: failed to parse progress: ' .. (decode_err or ''), vim.log.levels.WARN)
    return empty_state(), true
  end

  return data, false
end

---Save progress to disk with atomic write.
---@param progress table
---@return boolean success
function M.save(progress)
  fs.ensure_dir(data_dir)

  local content, encode_err = json.encode(progress)
  if not content then
    vim.notify('Stone: failed to encode progress: ' .. (encode_err or ''), vim.log.levels.ERROR)
    return false
  end

  local ok, write_err = fs.atomic_write(progress_path, content)
  if not ok then
    vim.notify('Stone: failed to save progress: ' .. (write_err or ''), vim.log.levels.ERROR)
    return false
  end

  return true
end

---Check if progress file exists (used to detect first run).
---@return boolean
function M.exists()
  if not progress_path then
    M.init()
  end
  return fs.file_exists(progress_path)
end

---Get the progress file path.
---@return string
function M.get_path()
  if not progress_path then
    M.init()
  end
  return progress_path
end

return M
