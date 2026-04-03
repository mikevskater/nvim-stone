-- stone/ui/badge_gallery.lua
-- Single-purpose: display earned and locked badges in a categorized grid.
-- Dependencies: nvim-float, core/badges

local M = {}

---@type table category key -> display name
local CATEGORY_LABELS = {
  completion = 'Completion',
  skill = 'Skill',
  consistency = 'Consistency',
  meta = 'Meta',
}

---@type string[] category render order
local CATEGORY_ORDER = { 'completion', 'skill', 'consistency', 'meta' }

---Open the badge gallery floating window.
---@param events EventBus
---@param state State
function M.open(events, state)
  local nf = require('nvim-float')
  local float = require('nvim-float.window')
  local badges_mod = require('stone.core.badges')

  local progress = state:get('progress') or {}
  local earned = progress.badges or {}
  local by_category = badges_mod.get_by_category()

  local total_earned = 0
  for _ in pairs(earned) do
    total_earned = total_earned + 1
  end

  local cb = nf.content_builder()

  cb:blank()
  cb:header('ACHIEVEMENTS')
  cb:blank()
  cb:spans({
    { text = '  Badges earned: ', style = 'muted' },
    { text = string.format('%d / %d', total_earned, #badges_mod.ALL), style = 'stone_xp' },
  })
  cb:blank()
  cb:separator()

  for _, cat_key in ipairs(CATEGORY_ORDER) do
    local cat_badges = by_category[cat_key]
    if not cat_badges then goto next_cat end

    local cat_label = CATEGORY_LABELS[cat_key] or cat_key
    local cat_earned = 0
    for _, badge in ipairs(cat_badges) do
      if earned[badge.id] then cat_earned = cat_earned + 1 end
    end

    cb:blank()
    cb:spans({
      { text = '  ' .. cat_label, style = 'stone_title' },
      { text = string.format('  (%d/%d)', cat_earned, #cat_badges), style = 'muted' },
    })
    cb:blank()

    -- Build grid cells for this category
    local cells = {}
    for _, badge in ipairs(cat_badges) do
      local is_earned = earned[badge.id] ~= nil
      table.insert(cells, {
        text = (is_earned and '★ ' or '☆ ') .. badge.name,
        hl_group = is_earned and 'StoneSuccess' or 'StoneHintHidden',
      })
    end

    cb:grid(cells, {
      column_width = 24,
      columns = 2,
      cell_padding = 2,
    })
    cb:blank()

    -- Show descriptions of earned badges in this category
    for _, badge in ipairs(cat_badges) do
      if earned[badge.id] then
        cb:spans({
          { text = '    ★ ', style = 'stone_star_filled' },
          { text = badge.name, style = 'stone_title' },
          { text = ' — ' .. badge.description, style = 'muted' },
        })
      end
    end

    ::next_cat::
  end

  cb:blank()
  cb:separator()
  cb:blank()
  cb:muted('  q to close')

  float.create_styled(cb, {
    width = 60,
    height = 45,
    border = 'rounded',
    title = ' Achievements ',
    title_pos = 'center',
    keymaps = {},
  })
end

return M
