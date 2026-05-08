-- stone/keyboard/colors.lua
-- Single-purpose: register keyboard-pane highlight groups and styles
-- (next + per-position distinct hues) with nvim-float.
-- Dependencies: nvim-float

---@class StoneKeyboardColorConfig
---@field next_bg string
---@field next_fg string
---@field base_bg string
---@field base_fg string
---@field hit_bg string
---@field hit_fg string
---@field miss_bg string
---@field miss_fg string
---@field home_row_bg string
---@field home_row_fg string

---@class StoneKeyboardPaletteEntry
---@field bg string
---@field fg string

---@class StoneKeyboardColorOpts
---@field upcoming integer? Total visible groups (next + upcoming, default 5)
---@field colors table? Partial StoneKeyboardColorConfig overriding defaults
---@field upcoming_palette StoneKeyboardPaletteEntry[]? Per-position colors for +1, +2, ... If shorter than needed, the palette cycles.

local M = {}

---@type StoneKeyboardColorConfig
local DEFAULT_COLORS = {
  next_bg     = '#FFD700',
  next_fg     = '#000000',
  base_bg     = '#1a1a1a',
  base_fg     = '#888888',
  hit_bg      = '#32CD32',
  hit_fg      = '#000000',
  miss_bg     = '#DC143C',
  miss_fg     = '#FFFFFF',
  home_row_bg = '#2a2a3a',
  home_row_fg = '#AAAAFF',
}

---Default palette for upcoming positions (+1, +2, ...). Distinct hues so the
---order of upcoming keys reads at a glance; a brightness gradient alone made
---it hard to tell "next-but-one" from "next-but-four".
---@type StoneKeyboardPaletteEntry[]
local DEFAULT_UPCOMING_PALETTE = {
  { bg = '#FF8C00', fg = '#000000' },  -- +1: dark orange
  { bg = '#FF69B4', fg = '#000000' },  -- +2: hot pink
  { bg = '#00CED1', fg = '#000000' },  -- +3: dark turquoise
  { bg = '#7FFF00', fg = '#000000' },  -- +4: chartreuse
  { bg = '#9370DB', fg = '#FFFFFF' },  -- +5: medium purple
  { bg = '#FFA07A', fg = '#000000' },  -- +6: light salmon
  { bg = '#20B2AA', fg = '#000000' },  -- +7: light sea green
}

---Register keyboard-pane styles and highlight groups with nvim-float.
---@param opts StoneKeyboardColorOpts?
function M.register(opts)
  opts = opts or {}
  local upcoming = opts.upcoming or 5
  local colors = vim.tbl_extend('force', DEFAULT_COLORS, opts.colors or {})
  local palette = (opts.upcoming_palette and #opts.upcoming_palette > 0)
    and opts.upcoming_palette
    or DEFAULT_UPCOMING_PALETTE

  local styles = {
    stone_kbd_next     = 'StoneKbdNext',
    stone_kbd_base     = 'StoneKbdBase',
    stone_kbd_hit      = 'StoneKbdHit',
    stone_kbd_miss     = 'StoneKbdMiss',
    stone_kbd_home_row = 'StoneKbdHomeRow',
  }
  -- `upcoming` is the total visible group count (next + upcoming positions).
  -- Per-position styles needed = upcoming - 1.
  local upcoming_levels = math.max(0, upcoming - 1)
  for i = 1, upcoming_levels do
    styles['stone_kbd_upcoming_' .. i] = 'StoneKbdUpcoming' .. i
  end

  local highlights = {
    StoneKbdNext    = { bg = colors.next_bg,     fg = colors.next_fg, bold = true },
    StoneKbdBase    = { bg = colors.base_bg,     fg = colors.base_fg },
    StoneKbdHit     = { bg = colors.hit_bg,      fg = colors.hit_fg, bold = true },
    StoneKbdMiss    = { bg = colors.miss_bg,     fg = colors.miss_fg, bold = true },
    StoneKbdHomeRow = { bg = colors.home_row_bg, fg = colors.home_row_fg },
  }
  for i = 1, upcoming_levels do
    -- Cycle through the palette if upcoming_levels exceeds palette length.
    local entry = palette[((i - 1) % #palette) + 1]
    highlights['StoneKbdUpcoming' .. i] = {
      bg = entry.bg,
      fg = entry.fg,
    }
  end

  local nf = require('nvim-float')
  nf.register_styles(styles)
  nf.register_highlights(highlights)
end

return M
