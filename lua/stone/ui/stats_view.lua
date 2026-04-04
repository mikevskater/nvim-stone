-- stone/ui/stats_view.lua
-- Single-purpose: statistics and analytics floating window.
-- Dependencies: nvim-float, data/registry, core/leveler, core/scheduler

local M = {}

---@type table belt number -> {name, style}
local BELTS = {
  { name = 'White',   style = 'stone_belt_white' },
  { name = 'Yellow',  style = 'stone_belt_yellow' },
  { name = 'Orange',  style = 'stone_belt_orange' },
  { name = 'Green',   style = 'stone_belt_green' },
  { name = 'Blue',    style = 'stone_belt_blue' },
  { name = 'Purple',  style = 'stone_belt_purple' },
  { name = 'Red',     style = 'stone_belt_red' },
  { name = 'Brown',   style = 'stone_belt_brown' },
  { name = 'Steel',   style = 'stone_belt_steel' },
  { name = 'Black',   style = 'stone_belt_black' },
  { name = 'Diamond', style = 'stone_belt_diamond' },
  { name = 'Master',  style = 'stone_belt_master' },
}

---Build a small progress bar.
---@param filled integer
---@param total integer
---@param width integer
---@return string
local function mini_bar(filled, total, width)
  if total == 0 then
    return string.rep('░', width)
  end
  local ratio = math.min(filled / total, 1.0)
  local full = math.floor(ratio * width)
  local empty = width - full
  return string.rep('█', full) .. string.rep('░', empty)
end

---Compute aggregate stats from progress data.
---@param progress table
---@return table stats
local function compute_stats(progress)
  local lessons = progress.lessons or {}
  local total_lessons = 0
  local total_attempts = 0
  local total_stars = 0
  local three_star_count = 0
  local total_time = 0

  for _, info in pairs(lessons) do
    total_lessons = total_lessons + 1
    total_attempts = total_attempts + (info.attempts or 1)
    total_stars = total_stars + (info.stars or 0)
    if (info.stars or 0) >= 3 then
      three_star_count = three_star_count + 1
    end
    total_time = total_time + (info.best_time_seconds or 0)
  end

  local avg_stars = total_lessons > 0 and (total_stars / total_lessons) or 0

  return {
    total_lessons = total_lessons,
    total_attempts = total_attempts,
    avg_stars = avg_stars,
    three_star_count = three_star_count,
    total_time = total_time,
  }
end

---Format seconds as human-readable duration.
---@param seconds number
---@return string
local function format_duration(seconds)
  if seconds < 60 then
    return string.format('%ds', seconds)
  elseif seconds < 3600 then
    return string.format('%dm %ds', math.floor(seconds / 60), seconds % 60)
  else
    local h = math.floor(seconds / 3600)
    local m = math.floor((seconds % 3600) / 60)
    return string.format('%dh %dm', h, m)
  end
end

---Open the stats floating window.
---@param events EventBus
---@param state State
function M.open(events, state)
  local nf = require('nvim-float')
  local registry = require('stone.data.registry')
  local progress = state:get('progress') or {}
  local profile = progress.profile or {}
  local streak = progress.streak or {}
  local spaced_rep = progress.spaced_rep or {}

  local stats = compute_stats(progress)
  local scheduler = require('stone.core.scheduler')
  local due_count = scheduler.get_due_count(spaced_rep)
  local concept_count = vim.tbl_count(spaced_rep)

  local cb = nf.content_builder()

  -- Header
  cb:blank()
  cb:header('STATS & HISTORY')
  cb:blank()

  -- Profile overview
  cb:styled('  Profile', 'stone_title')
  cb:blank()
  cb:spans({
    { text = '    Level:    ', style = 'muted' },
    { text = string.format('%d (%s)', profile.level or 1, profile.rank or 'Wanderer'), style = 'stone_xp' },
  })
  cb:spans({
    { text = '    Total XP: ', style = 'muted' },
    { text = tostring(profile.total_xp or 0), style = 'stone_xp' },
  })
  cb:spans({
    { text = '    Lessons:  ', style = 'muted' },
    { text = string.format('%d completed  (%d attempts total)', stats.total_lessons, stats.total_attempts), style = 'label' },
  })
  cb:spans({
    { text = '    Avg Stars: ', style = 'muted' },
    { text = string.format('%.1f / 3.0', stats.avg_stars), style = 'stone_star_filled' },
    { text = string.format('   (%d perfect)', stats.three_star_count), style = 'muted' },
  })
  if stats.total_time > 0 then
    cb:spans({
      { text = '    Time:     ', style = 'muted' },
      { text = format_duration(stats.total_time), style = 'label' },
    })
  end
  cb:blank()
  cb:separator()
  cb:blank()

  -- Streak section
  cb:styled('  Streak', 'stone_title')
  cb:blank()
  cb:spans({
    { text = '    Current:  ', style = 'muted' },
    { text = string.format('%d days', streak.current or 0), style = (streak.current or 0) > 0 and 'stone_success' or 'muted' },
  })
  cb:spans({
    { text = '    Longest:  ', style = 'muted' },
    { text = string.format('%d days', streak.longest or 0), style = 'stone_objective' },
  })
  cb:spans({
    { text = '    Shield:   ', style = 'muted' },
    { text = streak.shield_available and 'Available' or 'Recharging (reach 7-day streak)', style = streak.shield_available and 'stone_success' or 'stone_hint' },
  })
  cb:blank()
  cb:separator()
  cb:blank()

  -- Spaced repetition section
  cb:styled('  Spaced Repetition', 'stone_title')
  cb:blank()
  cb:spans({
    { text = '    Concepts tracked: ', style = 'muted' },
    { text = tostring(concept_count), style = 'label' },
  })
  cb:spans({
    { text = '    Due for review:   ', style = 'muted' },
    { text = tostring(due_count), style = due_count > 0 and 'stone_objective' or 'stone_success' },
  })
  cb:blank()
  cb:separator()
  cb:blank()

  -- Belt completion
  cb:styled('  Belt Progress', 'stone_title')
  cb:blank()

  for belt_num, belt_info in ipairs(BELTS) do
    local belt_lessons = registry.get_belt_lessons(belt_num)
    if #belt_lessons == 0 then
      break
    end

    local completed = 0
    local lesson_progress = progress.lessons or {}
    for _, lesson in ipairs(belt_lessons) do
      if lesson_progress[lesson.id] then
        completed = completed + 1
      end
    end

    local bar = mini_bar(completed, #belt_lessons, 12)
    cb:spans({
      { text = '    ', style = 'muted' },
      { text = string.format('%-8s', belt_info.name), style = belt_info.style },
      { text = bar .. ' ', style = completed == #belt_lessons and 'stone_success' or 'stone_progress_filled' },
      { text = string.format('%d/%d', completed, #belt_lessons), style = 'muted' },
    })
  end

  cb:blank()

  -- Footer
  cb:muted('  Press q to close')

  -- Open floating window
  local float = require('nvim-float.window')
  float.create_styled(cb, {
    width = 55,
    height = 40,
    border = 'rounded',
    title = ' Stats & History ',
    title_pos = 'center',
  })
end

return M
