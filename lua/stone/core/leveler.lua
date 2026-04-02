-- stone/core/leveler.lua
-- Single-purpose: level thresholds and rank title lookup from total XP.
-- Dependencies: none

local M = {}

---@type table[] sorted {level, xp, rank} thresholds
M.THRESHOLDS = {
  { level = 1,   xp = 0,       rank = 'Wanderer' },
  { level = 2,   xp = 200,     rank = 'Wanderer' },
  { level = 3,   xp = 500,     rank = 'Wanderer' },
  { level = 4,   xp = 900,     rank = 'Wanderer' },
  { level = 5,   xp = 1400,    rank = 'Wanderer' },
  { level = 6,   xp = 2000,    rank = 'Initiate' },
  { level = 10,  xp = 4500,    rank = 'Initiate' },
  { level = 15,  xp = 9000,    rank = 'Practitioner' },
  { level = 20,  xp = 15000,   rank = 'Practitioner' },
  { level = 25,  xp = 22000,   rank = 'Adept' },
  { level = 30,  xp = 30000,   rank = 'Adept' },
  { level = 40,  xp = 50000,   rank = 'Journeyman' },
  { level = 50,  xp = 75000,   rank = 'Journeyman' },
  { level = 60,  xp = 100000,  rank = 'Expert' },
  { level = 70,  xp = 130000,  rank = 'Expert' },
  { level = 80,  xp = 165000,  rank = 'Master' },
  { level = 90,  xp = 200000,  rank = 'Grandmaster' },
  { level = 100, xp = 250000,  rank = 'Grandmaster' },
}

---Calculate level and rank from total XP.
---@param total_xp integer
---@return integer level
---@return string rank
function M.calculate(total_xp)
  local level = 1
  local rank = 'Wanderer'

  for _, threshold in ipairs(M.THRESHOLDS) do
    if total_xp >= threshold.xp then
      level = threshold.level
      rank = threshold.rank
    else
      break
    end
  end

  -- Interpolate levels between thresholds
  for i = 1, #M.THRESHOLDS - 1 do
    local curr = M.THRESHOLDS[i]
    local next_t = M.THRESHOLDS[i + 1]
    if total_xp >= curr.xp and total_xp < next_t.xp then
      local level_range = next_t.level - curr.level
      local xp_range = next_t.xp - curr.xp
      local xp_into = total_xp - curr.xp
      local extra = math.floor((xp_into / xp_range) * level_range)
      level = curr.level + extra
      rank = curr.rank
      break
    end
  end

  return level, rank
end

---Get XP required for the next level.
---@param current_level integer
---@return integer xp_required (0 if at max)
function M.xp_for_next_level(current_level)
  for _, threshold in ipairs(M.THRESHOLDS) do
    if threshold.level > current_level then
      return threshold.xp
    end
  end
  return 0
end

return M
