-- stone/core/stars.lua
-- Single-purpose: calculate star rating from XP earned vs maximum possible.
-- Dependencies: none

local M = {}

---Maximum possible XP for a lesson (perfect run: at/under par, 0 hints, fast time).
---@param base_xp integer
---@return number
function M.max_xp(base_xp)
  return base_xp * 1.5
end

---Calculate star rating (1-3) based on XP earned vs base XP.
---@param xp_earned integer
---@param base_xp integer
---@return integer stars (0 if xp_earned is 0, otherwise 1-3)
function M.calculate(xp_earned, base_xp)
  if xp_earned <= 0 then
    return 0
  end

  local max = M.max_xp(base_xp)
  local ratio = xp_earned / max

  if ratio >= 0.90 then
    return 3
  elseif ratio >= 0.65 then
    return 2
  else
    return 1
  end
end

return M
