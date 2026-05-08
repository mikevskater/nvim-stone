-- stone/keyboard/colors.lua
-- Single-purpose: register keyboard-pane highlight groups and styles
-- (gradient generated from config) with nvim-float.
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

---@class StoneKeyboardColorOpts
---@field upcoming integer? Total visible groups (next + fade levels, default 5)
---@field colors table? Partial StoneKeyboardColorConfig overriding defaults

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

---@param hex string
---@return integer, integer, integer
local function parse_hex(hex)
  hex = hex:gsub('^#', '')
  return tonumber(hex:sub(1, 2), 16),
         tonumber(hex:sub(3, 4), 16),
         tonumber(hex:sub(5, 6), 16)
end

---@param r integer
---@param g integer
---@param b integer
---@return string
local function format_hex(r, g, b)
  return string.format('#%02X%02X%02X', r, g, b)
end

---Linear interpolate between two hex colors.
---@param a_hex string
---@param b_hex string
---@param t number 0..1 (0=a, 1=b)
---@return string
local function lerp_hex(a_hex, b_hex, t)
  local ar, ag, ab = parse_hex(a_hex)
  local br, bg, bb = parse_hex(b_hex)
  return format_hex(
    math.floor(ar + (br - ar) * t + 0.5),
    math.floor(ag + (bg - ag) * t + 0.5),
    math.floor(ab + (bb - ab) * t + 0.5)
  )
end

---Register keyboard-pane styles and highlight groups with nvim-float.
---@param opts StoneKeyboardColorOpts?
function M.register(opts)
  opts = opts or {}
  local upcoming = opts.upcoming or 5
  local colors = vim.tbl_extend('force', DEFAULT_COLORS, opts.colors or {})

  local styles = {
    stone_kbd_next     = 'StoneKbdNext',
    stone_kbd_base     = 'StoneKbdBase',
    stone_kbd_hit      = 'StoneKbdHit',
    stone_kbd_miss     = 'StoneKbdMiss',
    stone_kbd_home_row = 'StoneKbdHomeRow',
  }
  -- `upcoming` is the total visible group count (next + fades). Fade levels
  -- needed = upcoming - 1.
  local fade_levels = math.max(0, upcoming - 1)
  for i = 1, fade_levels do
    styles['stone_kbd_upcoming_' .. i] = 'StoneKbdUpcoming' .. i
  end

  local highlights = {
    StoneKbdNext    = { bg = colors.next_bg,     fg = colors.next_fg, bold = true },
    StoneKbdBase    = { bg = colors.base_bg,     fg = colors.base_fg },
    StoneKbdHit     = { bg = colors.hit_bg,      fg = colors.hit_fg, bold = true },
    StoneKbdMiss    = { bg = colors.miss_bg,     fg = colors.miss_fg, bold = true },
    StoneKbdHomeRow = { bg = colors.home_row_bg, fg = colors.home_row_fg },
  }
  for i = 1, fade_levels do
    local t = i / (fade_levels + 1)
    highlights['StoneKbdUpcoming' .. i] = {
      bg = lerp_hex(colors.next_bg, colors.base_bg, t),
      fg = lerp_hex(colors.next_fg, colors.base_fg, t),
    }
  end

  local nf = require('nvim-float')
  nf.register_styles(styles)
  nf.register_highlights(highlights)
end

return M
