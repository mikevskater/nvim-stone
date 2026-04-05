-- stone/ui/notify.lua
-- Single-purpose: floating notification popups for level-up, badge, and streak events.
-- Dependencies: nvim-float, lib/events

local M = {}

---@type function[] unsubscribe handles
local unsubs = {}

---Initialize notification listeners.
---@param events EventBus
function M.init(events)
  M.cleanup()

  table.insert(unsubs, events:on('level:up', function(data)
    M.show_level_up(data.new_level, data.rank_title)
  end))

  table.insert(unsubs, events:on('badge:unlocked', function(data)
    M.show_badge(data.name)
  end))

  table.insert(unsubs, events:on('streak:milestone', function(data)
    M.show_streak_milestone(data.days, data.bonus_xp, data.badge)
  end))

  table.insert(unsubs, events:on('xp:gained', function(data)
    M.show_xp_gained(data.amount, data.stars)
  end))
end

---Show a level-up notification.
---@param level integer
---@param rank string
function M.show_level_up(level, rank)
  M._show_float({
    title = ' Level Up! ',
    lines = function(cb)
      cb:blank()
      cb:styled('  LEVEL UP!', 'stone_success')
      cb:blank()
      cb:spans({
        { text = '  Level ', style = 'label' },
        { text = tostring(level), style = 'stone_xp' },
      })
      cb:spans({
        { text = '  Rank: ', style = 'label' },
        { text = rank, style = 'stone_title' },
      })
    end,
    width = 30,
    height = 8,
    focus = true,
  })
end

---Show a badge unlock notification.
---@param badge_name string
function M.show_badge(badge_name)
  M._show_float({
    title = ' Achievement! ',
    lines = function(cb)
      cb:blank()
      cb:styled('  BADGE UNLOCKED', 'stone_objective')
      cb:blank()
      cb:spans({
        { text = '  ', style = 'muted' },
        { text = badge_name, style = 'stone_success' },
      })
    end,
    width = 35,
    height = 7,
    focus = true,
  })
end

---Show a streak milestone notification.
---@param days integer
---@param bonus_xp integer
---@param badge string?
function M.show_streak_milestone(days, bonus_xp, badge)
  M._show_float({
    title = ' Streak! ',
    lines = function(cb)
      cb:blank()
      cb:spans({
        { text = '  ', style = 'muted' },
        { text = tostring(days) .. '-day streak!', style = 'stone_objective' },
      })
      if bonus_xp > 0 then
        cb:spans({
          { text = '  Bonus: ', style = 'label' },
          { text = '+' .. tostring(bonus_xp) .. ' XP', style = 'stone_xp' },
        })
      end
      if badge then
        cb:spans({
          { text = '  Badge: ', style = 'label' },
          { text = badge, style = 'stone_success' },
        })
      end
    end,
    width = 30,
    height = (badge and 7 or 6) + 2,
    focus = true,
  })
end

---Show XP gained notification (brief toast).
---@param amount integer
---@param stars integer
function M.show_xp_gained(amount, stars)
  if amount <= 0 then
    return
  end

  local star_str = string.rep('★', stars) .. string.rep('☆', 3 - stars)
  vim.notify(
    string.format('Stone: +%d XP  %s', amount, star_str),
    vim.log.levels.INFO
  )
end

---Show a floating notification using nvim-float.
---When opts.focus is true, the popup grabs focus and waits for a keypress to dismiss.
---When opts.timeout is set (and focus is false), auto-closes after the timeout.
---@param opts table { title, lines (fn(cb)), width, height, timeout?, focus? }
function M._show_float(opts)
  -- Defer focused popups so they appear after any pending vim.schedule'd windows
  -- (e.g., results popup), ensuring they get focus on top.
  if opts.focus and not opts._deferred then
    opts._deferred = true
    vim.defer_fn(function()
      M._show_float(opts)
    end, 50)
    return
  end

  local ok, nf = pcall(require, 'nvim-float')
  if not ok then
    -- Fallback to vim.notify
    vim.notify('Stone: ' .. (opts.title or 'Notification'), vim.log.levels.INFO)
    return
  end

  local cb = nf.content_builder()
  opts.lines(cb)

  -- Add dismiss footer for focused popups
  if opts.focus then
    cb:blank()
    cb:separator()
    cb:muted('  Press any key to close...')
  end

  local float = require('nvim-float.window')

  if opts.focus then
    -- Remember the window behind us so we can restore focus on dismiss
    local prev_win = vim.api.nvim_get_current_win()

    -- Focused popup: grab cursor, dismiss on any key
    local win
    local function dismiss()
      if win and win.close then
        pcall(win.close, win)
      end
      -- Restore focus to the window that was active before (e.g., results popup)
      if prev_win and vim.api.nvim_win_is_valid(prev_win) then
        pcall(vim.api.nvim_set_current_win, prev_win)
      end
    end

    local keymaps = {}
    -- Map common keys explicitly; catch-all via buffer keymap below
    local dismiss_keys = {
      '<CR>', '<Esc>', '<Space>', 'q', 'Q',
      'a', 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i', 'j', 'k', 'l', 'm',
      'n', 'o', 'p', 'r', 's', 't', 'u', 'v', 'w', 'x', 'y', 'z',
    }
    for _, key in ipairs(dismiss_keys) do
      keymaps[key] = dismiss
    end

    win = float.create_styled(cb, {
      width = opts.width or 35,
      height = opts.height or 7,
      border = 'rounded',
      title = opts.title,
      title_pos = 'center',
      zindex = nf.ZINDEX and nf.ZINDEX.OVERLAY or 100,
      enter = true,
      keymaps = keymaps,
    })
  else
    -- Timed popup: no focus, auto-close
    local win = float.create_styled(cb, {
      width = opts.width or 35,
      height = opts.height or 7,
      border = 'rounded',
      title = opts.title,
      title_pos = 'center',
      zindex = nf.ZINDEX and nf.ZINDEX.OVERLAY or 100,
    })

    if win and opts.timeout then
      vim.fn.timer_start(opts.timeout, function()
        vim.schedule(function()
          if win and win.close then
            pcall(win.close, win)
          end
        end)
      end)
    end
  end
end

---Clean up all subscriptions.
function M.cleanup()
  for _, unsub in ipairs(unsubs) do
    unsub()
  end
  unsubs = {}
end

return M
