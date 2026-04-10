-- stone/ui/session_summary.lua
-- Single-purpose: session summary popup shown on quit with XP earned, lessons completed, badges.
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

---Show the session summary popup.
---@param state State
---@param on_close fun() called when popup is dismissed
function M.show(state, on_close)
  local nf = require('nvim-float')
  local float = require('nvim-float.window')

  local session_xp = state:get('session.xp_earned') or 0
  local session_lessons = state:get('session.lessons_completed') or 0
  local session_badges = state:get('session.badges_earned') or {}
  local session_best_stars = state:get('session.best_stars') or 0

  -- Skip summary if nothing was accomplished
  if session_xp == 0 and session_lessons == 0 then
    on_close()
    return
  end

  local cb = nf.content_builder()

  -- Title
  cb:blank()
  cb:header('SESSION SUMMARY')
  cb:blank()
  cb:separator()
  cb:blank()

  -- Lessons completed
  cb:spans({
    { text = '  Lessons Completed:  ', style = 'muted' },
    { text = tostring(session_lessons), style = 'stone_title' },
  })

  -- XP earned
  cb:spans({
    { text = '  XP Earned:          ', style = 'muted' },
    { text = string.format('+%d', session_xp), style = 'stone_xp' },
  })

  -- Best stars this session
  if session_best_stars > 0 then
    cb:spans({
      { text = '  Best Rating:        ', style = 'muted' },
    })
    cb:spans(star_spans(session_best_stars))
  end

  -- Current totals
  cb:blank()
  cb:separator()
  cb:blank()

  local progress = state:get('progress') or {}
  local profile = progress.profile or {}
  local streak = progress.streak or {}

  cb:spans({
    { text = '  Level ', style = 'muted' },
    { text = string.format('%d', profile.level or 1), style = 'stone_title' },
    { text = string.format('  (%s)', profile.rank or 'Wanderer'), style = 'muted' },
  })

  cb:spans({
    { text = '  Total XP:           ', style = 'muted' },
    { text = string.format('%d', profile.total_xp or 0), style = 'stone_xp' },
  })

  if (streak.current or 0) > 0 then
    cb:spans({
      { text = '  Streak:             ', style = 'muted' },
      { text = string.format('%d days', streak.current), style = 'stone_objective' },
    })
  end

  -- Badges earned this session
  if #session_badges > 0 then
    cb:blank()
    cb:separator()
    cb:blank()
    cb:styled('  Badges Unlocked', 'stone_objective')
    cb:blank()
    for _, badge in ipairs(session_badges) do
      cb:spans({
        { text = '    ★ ', style = 'stone_star_filled' },
        { text = badge.name, style = 'stone_title' },
        { text = ' — ' .. (badge.description or ''), style = 'muted' },
      })
    end
  end

  cb:blank()
  cb:separator()
  cb:blank()
  cb:styled('  Thanks for practicing!', 'stone_hint')
  cb:blank()
  cb:muted('  Press any key to close...')
  cb:blank()

  local win
  win = float.create_styled(cb, {
    width = 46,
    height = 28,
    border = 'rounded',
    title = ' Session Complete ',
    title_pos = 'center',
    keymaps = {
      ['<CR>'] = function()
        win:close()
        on_close()
      end,
      q = function() win:close() on_close() end,
      Q = function() win:close() on_close() end,
      ['<Esc>'] = function()
        win:close()
        on_close()
      end,
    },
  })
end

return M
