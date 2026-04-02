-- stone/core/scorer.lua
-- Single-purpose: calculate XP from keystroke count, par, hints used, and optional time.
-- Dependencies: none

local M = {}

---Keystroke multiplier based on distance from par.
---@param keystrokes integer
---@param par integer
---@return number
local function keystroke_multiplier(keystrokes, par)
  local excess = keystrokes - par
  if excess <= 0 then
    return 1.5
  elseif excess <= 5 then
    return 1.0
  elseif excess <= 10 then
    return 0.8
  elseif excess <= 20 then
    return 0.6
  else
    return 0.5
  end
end

---Hint multiplier based on number of hints revealed.
---@param hints_used integer
---@return number
local function hint_multiplier(hints_used)
  if hints_used == 0 then
    return 1.0
  elseif hints_used == 1 then
    return 0.85
  elseif hints_used == 2 then
    return 0.70
  else
    return 0.55
  end
end

---Time multiplier based on elapsed time vs time par.
---Returns 1.0 when time_par is nil (no time scoring).
---@param elapsed integer seconds elapsed
---@param time_par integer? par time in seconds (nil = skip time scoring)
---@return number
local function time_multiplier(elapsed, time_par)
  if not time_par then
    return 1.0
  end
  if elapsed <= time_par then
    return 1.15
  elseif elapsed <= time_par * 1.5 then
    return 1.0
  elseif elapsed <= time_par * 3 then
    return 0.9
  else
    return 0.85
  end
end

---Calculate XP earned for an exercise.
---@param base_xp integer base XP for the lesson
---@param keystrokes integer total keystrokes used
---@param par integer par keystroke count
---@param hints_used integer number of hints revealed
---@param elapsed integer? seconds elapsed (nil = skip time scoring)
---@param time_par integer? par time in seconds (nil = skip time scoring)
---@return integer xp earned XP (floored)
function M.calculate(base_xp, keystrokes, par, hints_used, elapsed, time_par)
  local ks_mult = keystroke_multiplier(keystrokes, par)
  local hint_mult = hint_multiplier(hints_used)
  local time_mult = time_multiplier(elapsed or 0, time_par)
  return math.floor(base_xp * ks_mult * hint_mult * time_mult)
end

-- Expose multiplier functions for testing and display
M.keystroke_multiplier = keystroke_multiplier
M.hint_multiplier = hint_multiplier
M.time_multiplier = time_multiplier

return M
