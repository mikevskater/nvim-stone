-- stone/lib/date.lua
-- Single-purpose: date math utilities for streaks and scheduling.
-- Dependencies: none

local M = {}

---Get today's date as YYYY-MM-DD string.
---@return string
function M.today()
  return os.date('%Y-%m-%d')
end

---Get the current timestamp as ISO 8601 string.
---@return string
function M.now()
  return os.date('%Y-%m-%dT%H:%M:%SZ')
end

---Parse a YYYY-MM-DD string into a time table.
---@param date_str string
---@return integer? epoch seconds (nil if invalid)
function M.parse(date_str)
  if not date_str or #date_str < 10 then
    return nil
  end
  local y, m, d = date_str:match('^(%d+)-(%d+)-(%d+)')
  if not y then
    return nil
  end
  return os.time({ year = tonumber(y), month = tonumber(m), day = tonumber(d), hour = 0 })
end

---Calculate difference in calendar days between two YYYY-MM-DD strings.
---@param date_a string
---@param date_b string
---@return integer? days (positive if a > b, nil if either is invalid)
function M.diff_days(date_a, date_b)
  local a = M.parse(date_a)
  local b = M.parse(date_b)
  if not a or not b then
    return nil
  end
  return math.floor((a - b) / 86400)
end

---Check if two date strings are the same calendar day.
---@param date_a string
---@param date_b string
---@return boolean
function M.same_day(date_a, date_b)
  if not date_a or not date_b then
    return false
  end
  return date_a:sub(1, 10) == date_b:sub(1, 10)
end

---Check if date_a is exactly one day after date_b.
---@param date_a string
---@param date_b string
---@return boolean
function M.is_next_day(date_a, date_b)
  local diff = M.diff_days(date_a, date_b)
  return diff == 1
end

---Get the current hour (0-23).
---@return integer
function M.current_hour()
  return tonumber(os.date('%H'))
end

return M
