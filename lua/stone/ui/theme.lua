-- stone/ui/theme.lua
-- Single-purpose: register stone-specific styles and highlights with nvim-float.
-- Dependencies: nvim-float

local M = {}

---Register all stone semantic styles and highlight groups with nvim-float.
function M.register()
  local nf = require('nvim-float')

  -- Register semantic styles that map to highlight groups
  nf.register_styles({
    stone_belt_white = 'StoneBeltWhite',
    stone_belt_yellow = 'StoneBeltYellow',
    stone_belt_orange = 'StoneBeltOrange',
    stone_belt_green = 'StoneBeltGreen',
    stone_belt_blue = 'StoneBeltBlue',
    stone_belt_purple = 'StoneBeltPurple',
    stone_belt_red = 'StoneBeltRed',
    stone_belt_brown = 'StoneBeltBrown',
    stone_belt_steel = 'StoneBeltSteel',
    stone_belt_black = 'StoneBeltBlack',
    stone_belt_diamond = 'StoneBeltDiamond',
    stone_belt_master = 'StoneBeltMaster',
    stone_star_filled = 'StoneStarFilled',
    stone_star_empty = 'StoneStarEmpty',
    stone_success = 'StoneSuccess',
    stone_error = 'StoneError',
    stone_objective = 'StoneObjective',
    stone_hint = 'StoneHint',
    stone_hint_hidden = 'StoneHintHidden',
    stone_keystroke = 'StoneKeystroke',
    stone_timer = 'StoneTimer',
    stone_timer_warn = 'StoneTimerWarn',
    stone_timer_critical = 'StoneTimerCritical',
    stone_xp = 'StoneXP',
    stone_title = 'StoneTitle',
    stone_progress_filled = 'StoneProgressFilled',
    stone_progress_empty = 'StoneProgressEmpty',
    stone_hint_target = 'StoneHintTarget',
    stone_hint_delete = 'StoneHintDelete',
    stone_hint_change = 'StoneHintChange',
  })

  -- Register the actual highlight group definitions
  nf.register_highlights({
    StoneBeltWhite = { fg = '#FFFFFF' },
    StoneBeltYellow = { fg = '#FFD700' },
    StoneBeltOrange = { fg = '#FF8C00' },
    StoneBeltGreen = { fg = '#32CD32' },
    StoneBeltBlue = { fg = '#4169E1' },
    StoneBeltPurple = { fg = '#9370DB' },
    StoneBeltRed = { fg = '#DC143C' },
    StoneBeltBrown = { fg = '#8B4513' },
    StoneBeltSteel = { fg = '#708090' },
    StoneBeltBlack = { fg = '#C0C0C0', bold = true },
    StoneBeltDiamond = { fg = '#B9F2FF', bold = true },
    StoneBeltMaster = { fg = '#FFD700', bold = true },
    StoneStarFilled = { fg = '#FFD700' },
    StoneStarEmpty = { fg = '#555555' },
    StoneSuccess = { fg = '#32CD32' },
    StoneError = { fg = '#DC143C' },
    StoneObjective = { fg = '#FFD700', bold = true },
    StoneHint = { fg = '#87CEEB' },
    StoneHintHidden = { fg = '#555555' },
    StoneKeystroke = { fg = '#87CEEB' },
    StoneTimer = { fg = '#AAAAAA' },
    StoneXP = { fg = '#FFD700' },
    StoneTitle = { fg = '#FFFFFF', bold = true },
    StoneProgressFilled = { fg = '#32CD32' },
    StoneProgressEmpty = { fg = '#555555' },
    StoneTimerWarn = { fg = '#FFD700', bold = true },
    StoneTimerCritical = { fg = '#DC143C', bold = true },
    StoneSuccessFlash = { bg = '#1a3a1a' },
    StoneErrorFlash = { bg = '#3a1a1a' },
    StoneHintTarget = { bg = '#1a2a3a' },
    StoneHintDelete = { bg = '#3a1a1a', strikethrough = true },
    StoneHintChange = { bg = '#3a3a1a', underline = true },
  })
end

return M
