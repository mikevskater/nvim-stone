-- stone/ui/welcome.lua
-- Single-purpose: first-run welcome screen via nvim-float.
-- Dependencies: nvim-float, lib/events

local M = {}

---Show the welcome screen for first-time users.
---@param events EventBus
---@param state State
function M.show(events, state)
  local nf = require('nvim-float')
  local cb = nf.content_builder()

  cb:blank()
  cb:header('Welcome to nvim-stone!')
  cb:blank()
  cb:text('  Learn Vim through interactive, gamified lessons.')
  cb:text('  152 lessons across 12 belt levels — from beginner to master.')
  cb:blank()
  cb:separator()
  cb:blank()

  cb:styled('  How it works:', 'stone_title')
  cb:blank()
  cb:text('  1. Read the objective in the left pane')
  cb:text('  2. Complete the task in the right workspace')
  cb:text('  3. Earn XP, stars, and belt promotions!')
  cb:blank()

  cb:styled('  Commands:', 'stone_title')
  cb:blank()
  cb:spans({
    { text = '  :Stone          ', style = 'stone_keystroke' },
    { text = 'Open dashboard', style = 'muted' },
  })
  cb:spans({
    { text = '  :Stone hint     ', style = 'stone_keystroke' },
    { text = 'Reveal a hint', style = 'muted' },
  })
  cb:spans({
    { text = '  :Stone reset    ', style = 'stone_keystroke' },
    { text = 'Reset current exercise', style = 'muted' },
  })
  cb:spans({
    { text = '  :Stone skip     ', style = 'stone_keystroke' },
    { text = 'Skip to next lesson', style = 'muted' },
  })
  cb:spans({
    { text = '  :Stone quit     ', style = 'stone_keystroke' },
    { text = 'End session', style = 'muted' },
  })
  cb:blank()

  cb:separator()
  cb:blank()

  -- Belt preview
  cb:styled('  Belt Progression:', 'stone_title')
  cb:blank()
  local belts = {
    { name = 'White', style = 'stone_belt_white' },
    { name = 'Yellow', style = 'stone_belt_yellow' },
    { name = 'Orange', style = 'stone_belt_orange' },
    { name = 'Green', style = 'stone_belt_green' },
    { name = 'Blue', style = 'stone_belt_blue' },
    { name = 'Purple', style = 'stone_belt_purple' },
    { name = 'Red', style = 'stone_belt_red' },
    { name = 'Brown', style = 'stone_belt_brown' },
    { name = 'Steel', style = 'stone_belt_steel' },
    { name = 'Black', style = 'stone_belt_black' },
    { name = 'Diamond', style = 'stone_belt_diamond' },
    { name = 'Master', style = 'stone_belt_master' },
  }
  local belt_spans = { { text = '  ', style = 'muted' } }
  for i, belt in ipairs(belts) do
    table.insert(belt_spans, { text = belt.name, style = belt.style })
    if i < #belts then
      table.insert(belt_spans, { text = ' → ', style = 'muted' })
    end
  end
  cb:spans(belt_spans)
  cb:blank()
  cb:blank()

  cb:muted('  Press [Enter] to start your first lesson  |  [q] to close')

  local float = require('nvim-float.window')
  local win
  win = float.create_styled(cb, {
    width = 65,
    height = 35,
    border = 'rounded',
    wrap = true,
    title = ' nvim-stone ',
    title_pos = 'center',
    keymaps = {
      ['<CR>'] = function()
        win:close()
        -- Show the dashboard after welcome
        require('stone.ui.dashboard').open(events, state)
      end,
      ['q'] = function() win:close() end,
      ['Q'] = function() win:close() end,
      ['<Esc>'] = function()
        win:close()
      end,
    },
  })
end

return M
