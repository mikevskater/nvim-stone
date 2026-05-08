-- stone/config.lua
-- Single-purpose: default configuration and user config merge logic.
-- Dependencies: none

---@class StoneConfig
---@field ui StoneUiConfig
---@field cache StoneCacheConfig
---@field scoring StoneScoringConfig
---@field notifications StoneNotifyConfig
---@field statusline boolean
---@field keymaps StoneKeymapConfig
---@field keyboard StoneKeyboardConfig

---@class StoneUiConfig
---@field lesson_position 'left'|'right'
---@field lesson_width number
---@field width number
---@field height number
---@field border string

---@class StoneCacheConfig
---@field ttl integer

---@class StoneScoringConfig
---@field xp_multiplier number
---@field belt_unlock_threshold number

---@class StoneNotifyConfig
---@field enabled boolean
---@field use_nvim_notify boolean

---@class StoneKeymapConfig
---@field hint string
---@field reset string
---@field skip string
---@field quit string

---@class StoneKeyboardConfig
---@field enabled boolean Master toggle for the keyboard pane.
---@field layout 'qwerty'|'dvorak'|'colemak' Char→key resolution table. Day-one: qwerty.
---@field geometry 'ansi_101'|'matrix'|'glove80' Physical key layout.
---@field upcoming integer Total visible key groups (next + fades). 1 = only the next key, 5 = next + 4 fades.
---@field height integer? Pane row height. nil = auto-derive from geometry.
---@field min_height integer Suppress pane when &lines < this value.
---@field miss_flash_ms integer Duration of the miss-flash highlight on the actual key.
---@field colors StoneKeyboardColorsConfig Partial overrides for the named single-color slots (next/base/hit/miss/home_row).
---@field upcoming_palette StoneKeyboardPaletteEntry[]? Per-position colors for +1, +2, ... Cycles if shorter than the upcoming count. nil = built-in distinct-hue palette.
---@field show_legend boolean When true, the keyboard pane appends a one-line legend mapping each color to its position label (now / +1 / +2 ...). Auto-hidden when only one upcoming position is visible.
---@field show_home_row boolean Highlight the home row keys with a tinted background.
---@field show_finger_colors boolean Color keys by finger assignment (not yet implemented).
---@field block_incorrect boolean When true, a wrong keystroke is reverted from the workspace buffer (still counted + flashed). Off when no expected_keystrokes is active.

---@class StoneKeyboardColorsConfig
---@field next_bg string?
---@field next_fg string?
---@field base_bg string?
---@field base_fg string?
---@field hit_bg string?
---@field hit_fg string?
---@field miss_bg string?
---@field miss_fg string?
---@field home_row_bg string?
---@field home_row_fg string?

---@class StoneKeyboardPaletteEntry
---@field bg string
---@field fg string

local M = {}

---@type StoneConfig
M.defaults = {
  ui = {
    lesson_position = 'left',
    lesson_width = 0.35,
    width = 0.9,
    height = 0.85,
    border = 'rounded',
  },
  cache = {
    ttl = 300,
  },
  scoring = {
    xp_multiplier = 1.0,
    belt_unlock_threshold = 0.8,
  },
  notifications = {
    enabled = true,
    use_nvim_notify = false,
  },
  statusline = false,
  keymaps = {
    hint = '<leader>sh',
    reset = '<leader>sr',
    skip = '<leader>ss',
    quit = '<leader>sq',
  },
  keyboard = {
    enabled = true,
    layout = 'qwerty',
    geometry = 'glove80',
    upcoming = 5,
    height = nil,
    min_height = 30,
    miss_flash_ms = 200,
    colors = {},
    upcoming_palette = nil,
    show_legend = true,
    show_home_row = true,
    show_finger_colors = true,
    block_incorrect = true,
  },
}

---@type StoneConfig
M.values = vim.deepcopy(M.defaults)

---Merge user config with defaults and store result.
---@param user_config table?
---@return StoneConfig
function M.merge(user_config)
  if user_config then
    M.values = vim.tbl_deep_extend('force', vim.deepcopy(M.defaults), user_config)
  else
    M.values = vim.deepcopy(M.defaults)
  end
  return M.values
end

---Get current config.
---@return StoneConfig
function M.get()
  return M.values
end

return M
