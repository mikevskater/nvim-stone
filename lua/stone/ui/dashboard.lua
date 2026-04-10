-- stone/ui/dashboard.lua
-- Single-purpose: render the main menu dashboard as a floating window.
-- Dependencies: nvim-float, lib/events, lib/state, data/store, data/registry, core/leveler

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

---Build an XP progress bar as spans.
---@param current integer current XP
---@param target integer XP for next level
---@param width integer bar width in characters
---@return table[] spans
local function build_progress_bar(current, target, width)
  if target <= 0 then
    target = 1
  end
  local ratio = math.min(current / target, 1.0)
  local filled = math.floor(ratio * width)
  local empty = width - filled

  return {
    { text = '  ', style = 'muted' },
    { text = string.rep('█', filled), style = 'stone_progress_filled' },
    { text = string.rep('░', empty), style = 'stone_progress_empty' },
    { text = string.format('  %d / %d XP', current, target), style = 'stone_xp' },
  }
end

---Get recent lesson history (last 3 completed lessons).
---@param progress table
---@return table[] list of {id, title, stars, completed}
local function get_recent_lessons(progress)
  local lesson_data = progress.lessons or {}
  local registry = require('stone.data.registry')
  local recent = {}

  for lesson_id, info in pairs(lesson_data) do
    local lesson = registry.get(lesson_id)
    if lesson and info.completed then
      table.insert(recent, {
        id = lesson_id,
        title = lesson.title or lesson_id,
        stars = info.stars or 0,
        timestamp = info.timestamp or 0,
      })
    end
  end

  -- Sort by timestamp descending
  table.sort(recent, function(a, b)
    return a.timestamp > b.timestamp
  end)

  -- Return last 3
  local result = {}
  for i = 1, math.min(3, #recent) do
    result[i] = recent[i]
  end
  return result
end

---Get the next lesson info for "Continue" display.
---Prefers the last-opened lesson if it hasn't been completed yet.
---@param progress table
---@return table? lesson
local function get_continue_lesson(progress)
  local registry = require('stone.data.registry')
  local last_id = progress.current_lesson_id
  if last_id then
    local last_lesson = registry.get(last_id)
    if last_lesson then
      local lesson_progress = progress.lessons or {}
      if not lesson_progress[last_id] then
        return last_lesson
      end
    end
  end
  return registry.get_next_incomplete(progress)
end

---Open the dashboard floating window.
---@param events EventBus
---@param state State
function M.open(events, state)
  local nf = require('nvim-float')
  local progress = state:get('progress') or {}
  local profile = progress.profile or {}
  local streak = progress.streak or {}

  local belt_num = profile.current_belt or 1
  local belt = BELTS[belt_num] or BELTS[1]
  local level = profile.level or 1
  local rank = profile.rank or 'Wanderer'
  local total_xp = profile.total_xp or 0
  local streak_days = streak.current or 0

  local cb = nf.content_builder()

  -- Header
  cb:blank()
  cb:header('NVIM-STONE')
  cb:blank()

  -- Profile section
  cb:spans({
    { text = '  Belt:   ', style = 'muted' },
    { text = belt.name, style = belt.style },
  })
  cb:spans({
    { text = '  Level:  ', style = 'muted' },
    { text = string.format('%d (%s)', level, rank), style = 'stone_title' },
  })
  cb:spans({
    { text = '  XP:     ', style = 'muted' },
    { text = tostring(total_xp), style = 'stone_xp' },
  })
  cb:spans({
    { text = '  Streak: ', style = 'muted' },
    { text = string.format('%d days', streak_days), style = streak_days > 0 and 'stone_success' or 'muted' },
  })
  cb:blank()

  -- XP progress bar
  local leveler = require('stone.core.leveler')
  local xp_next = leveler.xp_for_next_level(level)
  cb:spans(build_progress_bar(total_xp, xp_next > 0 and xp_next or total_xp, 40))
  cb:blank()
  cb:separator()
  cb:blank()

  -- Continue lesson info
  local next_lesson = get_continue_lesson(progress)
  local continue_label = '  [C]  Continue Learning'
  if next_lesson then
    local resume = progress.current_lesson_state
    if resume and resume.exercise_index and resume.exercise_index > 1 then
      continue_label = string.format(
        '  [C]  Continue  ->  %s (ex %d/%d)',
        next_lesson.title or next_lesson.id,
        resume.exercise_index,
        #next_lesson.exercises
      )
    else
      continue_label = string.format('  [C]  Continue Learning  ->  %s', next_lesson.title or next_lesson.id)
    end
  end

  -- Menu actions
  local win

  local function close_and(fn)
    return function()
      if win then win:close() end
      fn()
    end
  end

  -- Build recall drill label with overdue count
  local scheduler = require('stone.core.scheduler')
  local spaced_rep = progress.spaced_rep or {}
  local due_count = scheduler.get_due_count(spaced_rep)
  local recall_label = '  [R]  Recall Drill'
  if due_count > 0 then
    recall_label = string.format('  [R]  Recall Drill  (%d due)', due_count)
  end

  -- Build daily challenge label with status
  local daily_mod = require('stone.core.daily')
  local daily_state = progress.daily or nil
  local daily_label = '  [D]  Daily Challenge'
  if daily_mod.is_completed_today(daily_state) then
    daily_label = '  [D]  Daily Challenge  (completed today!)'
  elseif #(vim.tbl_keys(spaced_rep)) > 0 then
    daily_label = '  [D]  Daily Challenge  (available!)'
  end

  local actions = {
    { key = 'C', label = continue_label, event = 'dashboard:continue', ready = true },
    { key = 'B', label = '  [B]  Browse Curriculum', event = 'dashboard:browse', ready = true },
    { key = 'P', label = '  [P]  Practice Arena', event = 'dashboard:practice', ready = true },
    { key = 'D', label = daily_label, event = 'dashboard:daily', ready = true },
    { key = 'R', label = recall_label, event = 'dashboard:recall', ready = true },
    { key = 'A', label = '  [A]  Achievements', event = 'dashboard:achievements', ready = true },
    { key = 'S', label = '  [S]  Stats & History', event = 'dashboard:stats', ready = true },
  }

  for _, action in ipairs(actions) do
    cb:spans({ cb:action(action.label, {
      name = action.key:lower(),
      on_interact = function()
        if action.ready then
          if win then win:close() end
          events:emit(action.event)
        else
          vim.notify('Stone: ' .. action.label:match('%]%s+(.+)') .. ' — coming soon', vim.log.levels.INFO)
        end
      end,
    }) })
    cb:blank()
  end

  -- Recent lessons
  local recent = get_recent_lessons(progress)
  if #recent > 0 then
    cb:separator()
    cb:blank()
    cb:styled('  Recent:', 'stone_title')
    cb:blank()
    for _, lesson in ipairs(recent) do
      local star_str = string.rep('★', lesson.stars) .. string.rep('☆', 3 - lesson.stars)
      cb:spans({
        { text = '  ', style = 'muted' },
        { text = star_str .. ' ', style = 'stone_star_filled' },
        { text = lesson.title, style = 'muted' },
      })
    end
    cb:blank()
  end

  -- Footer hint
  cb:muted('  Press a key to navigate  |  q to close')

  -- Build keymaps for hotkeys (both uppercase and lowercase)
  local keymaps = {}
  for _, action in ipairs(actions) do
    local a = action
    local handler = function()
      if a.ready then
        if win then win:close() end
        events:emit(a.event)
      else
        vim.notify('Stone: ' .. a.label:match('%]%s+(.+)') .. ' — coming soon', vim.log.levels.INFO)
      end
    end
    keymaps[a.key] = handler
    keymaps[a.key:lower()] = handler
  end

  -- Open floating window
  local float = require('nvim-float.window')
  win = float.create_styled(cb, {
    width = 60,
    height = 35,
    border = 'rounded',
    title = ' nvim-stone ',
    title_pos = 'center',
    keymaps = keymaps,
  })
end

return M
