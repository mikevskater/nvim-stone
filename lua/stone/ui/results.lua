-- stone/ui/results.lua
-- Single-purpose: lesson completion popup showing XP, stars, stats, and badges.
-- Dependencies: nvim-float, lib/state

local M = {}

---Build star display spans.
---@param star_count integer
---@return table[] spans
local function star_spans(star_count)
  local spans = { { text = '  ', style = 'muted' } }
  for i = 1, 3 do
    if i <= star_count then
      table.insert(spans, { text = '★ ', style = 'stone_star_filled' })
    else
      table.insert(spans, { text = '☆ ', style = 'stone_star_empty' })
    end
  end
  return spans
end

---Build an XP progress bar as spans.
---@param current integer
---@param target integer
---@param width integer
---@return table[] spans
local function xp_bar(current, target, width)
  if target <= 0 then target = 1 end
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

---Show the lesson completion results popup.
---@param events EventBus
---@param state State
---@param on_continue fun() called when user chooses to continue
---@param on_dashboard fun() called when user chooses dashboard
---@param on_quit fun() called when user chooses quit
function M.show(events, state, on_continue, on_dashboard, on_quit)
  local nf = require('nvim-float')
  local float = require('nvim-float.window')

  local result = state:get('current.result')
  if not result then
    return
  end

  local cb = nf.content_builder()

  -- Title
  cb:blank()
  local title = 'LESSON COMPLETE!'
  if result.is_drill then
    title = 'DRILL COMPLETE!'
  elseif result.is_replay then
    title = 'REPLAY COMPLETE!'
  end
  cb:header(title)
  cb:blank()

  -- Lesson name
  cb:spans({
    { text = '  ', style = 'muted' },
    { text = result.lesson_title or 'Lesson', style = 'stone_title' },
  })
  cb:blank()

  -- Stars
  cb:spans(star_spans(result.stars or 0))
  cb:blank()
  cb:separator()
  cb:blank()

  -- XP earned
  local xp_label = string.format('+%d', result.xp or 0)
  if result.is_replay then
    xp_label = xp_label .. ' (replay 50%)'
  end
  cb:spans({
    { text = '  XP Earned:    ', style = 'muted' },
    { text = xp_label, style = 'stone_xp' },
  })

  -- Star improvement bonus
  if (result.improvement_xp or 0) > 0 then
    cb:spans({
      { text = '  Star Bonus:   ', style = 'muted' },
      { text = string.format('+%d (improved rating!)', result.improvement_xp), style = 'stone_star_filled' },
    })
  end

  -- Keystrokes
  local ks_style = 'muted'
  if result.keystrokes and result.par and result.keystrokes <= result.par then
    ks_style = 'stone_success'
  end
  cb:spans({
    { text = '  Keystrokes:   ', style = 'muted' },
    { text = string.format('%d', result.keystrokes or 0), style = ks_style },
    { text = string.format('  (par: %d)', result.par or 0), style = 'muted' },
  })

  -- Time
  local elapsed = result.elapsed or 0
  local mins = math.floor(elapsed / 60)
  local secs = elapsed % 60
  local time_str = mins > 0
    and string.format('%dm %ds', mins, secs)
    or string.format('%ds', secs)
  cb:spans({
    { text = '  Time:         ', style = 'muted' },
    { text = time_str, style = 'stone_timer' },
  })

  -- Hints used
  cb:spans({
    { text = '  Hints Used:   ', style = 'muted' },
    { text = string.format('%d', result.hints_used or 0), style = (result.hints_used or 0) == 0 and 'stone_success' or 'muted' },
  })

  cb:blank()
  cb:separator()
  cb:blank()

  -- Level & rank
  cb:spans({
    { text = '  Level ', style = 'muted' },
    { text = string.format('%d', result.level or 1), style = 'stone_title' },
    { text = string.format('  (%s)', result.rank or 'Wanderer'), style = 'muted' },
  })

  -- XP progress bar toward next level
  local leveler = require('stone.core.leveler')
  local xp_next = leveler.xp_for_next_level(result.level or 1)
  if xp_next > 0 then
    cb:spans(xp_bar(result.total_xp or 0, xp_next, 30))
  end

  -- Badges unlocked this session
  local new_badges = state:get('current.new_badges')
  if new_badges and #new_badges > 0 then
    cb:blank()
    cb:separator()
    cb:blank()
    cb:spans({
      { text = '  🏅 Badges Unlocked!', style = 'stone_objective' },
    })
    cb:blank()
    for _, badge in ipairs(new_badges) do
      cb:spans({
        { text = '    ★ ', style = 'stone_star_filled' },
        { text = badge.name, style = 'stone_title' },
        { text = ' — ' .. badge.description, style = 'muted' },
      })
    end
  end

  cb:blank()
  cb:separator()
  cb:blank()

  -- Action options
  local win

  cb:spans({ cb:action('  [C]  Continue to Next Lesson', {
    name = 'continue',
    on_interact = function()
      if win then win:close() end
      on_continue()
    end,
  }) })
  cb:blank()
  cb:spans({ cb:action('  [D]  Dashboard', {
    name = 'dashboard',
    on_interact = function()
      if win then win:close() end
      on_dashboard()
    end,
  }) })
  cb:blank()
  cb:spans({ cb:action('  [Q]  Quit Session', {
    name = 'quit',
    on_interact = function()
      if win then win:close() end
      on_quit()
    end,
  }) })
  cb:blank()

  win = float.create_styled(cb, {
    width = 50,
    height = 35,
    border = 'rounded',
    title = ' Results ',
    title_pos = 'center',
    keymaps = {
      j = function() win:focus_next_element() end,
      k = function() win:focus_prev_element() end,
      ['<Down>'] = function() win:focus_next_element() end,
      ['<Up>'] = function() win:focus_prev_element() end,
      ['<CR>'] = function() win:interact_at_cursor() end,
      C = function() win:close() on_continue() end,
      c = function() win:close() on_continue() end,
      D = function() win:close() on_dashboard() end,
      d = function() win:close() on_dashboard() end,
      Q = function() win:close() on_quit() end,
      q = function() win:close() on_quit() end,
    },
  })
  win:enable_element_tracking()
end

return M
