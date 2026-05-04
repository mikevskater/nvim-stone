-- stone/keyboard/renderer.lua
-- Single-purpose: emit a ContentBuilder grid representing a keyboard
-- geometry, with each key styled per the highlight_map (or base /
-- home-row default). Pure: no `vim.api` calls, deterministic output.
-- Dependencies: nvim-float (ContentBuilder factory only, lazily required)

local M = {}

---@param key { x: number, w: number, label: string, homing: boolean? }
---@param char_per_unit number
---@return integer start_col, integer end_col
local function key_cols(key, char_per_unit)
  local s = math.floor(key.x * char_per_unit + 0.5)
  local e = math.floor((key.x + key.w) * char_per_unit + 0.5)
  return s, e
end

---@param label string
---@param width integer
---@return string
local function pad_label(label, width)
  if width <= 0 then return '' end
  if #label >= width then
    return label:sub(1, width)
  end
  local total_pad = width - #label
  local left = math.floor(total_pad / 2)
  local right = total_pad - left
  return string.rep(' ', left) .. label .. string.rep(' ', right)
end

---@param key { code: string, homing: boolean? }
---@param highlight_map table<string, string>
---@return string style_name
local function resolve_style(key, highlight_map)
  local mapped = highlight_map[key.code]
  if mapped then return mapped end
  if key.homing then return 'stone_kbd_home_row' end
  return 'stone_kbd_base'
end

---Build a ContentBuilder grid for a keyboard geometry.
---@param geometry StoneKeyboardGeometry
---@param highlight_map? table<string, string> map W3C code → style name
---@param opts? { char_per_unit?: integer, row_gap_threshold?: number, content_builder?: table }
---@return table cb ContentBuilder
function M.render(geometry, highlight_map, opts)
  opts = opts or {}
  highlight_map = highlight_map or {}
  local char_per_unit = opts.char_per_unit or 3
  local row_gap_threshold = opts.row_gap_threshold or 1.2

  ---@type table<integer, { keys: table[], y: number }>
  local rows_by_idx = {}
  for code, key in pairs(geometry.keys) do
    local entry = rows_by_idx[key.row] or { keys = {}, y = key.y }
    rows_by_idx[key.row] = entry
    table.insert(entry.keys, {
      code = code,
      x = key.x,
      w = key.w,
      label = key.label,
      homing = key.homing,
    })
  end

  local row_indices = {}
  for idx in pairs(rows_by_idx) do
    table.insert(row_indices, idx)
  end
  table.sort(row_indices)

  local cb = opts.content_builder or require('nvim-float').content_builder()
  local prev_y = nil

  for _, row_idx in ipairs(row_indices) do
    local row_data = rows_by_idx[row_idx]
    if prev_y and (row_data.y - prev_y) > row_gap_threshold then
      cb:blank()
    end
    prev_y = row_data.y

    table.sort(row_data.keys, function(a, b) return a.x < b.x end)

    local spans = {}
    local cursor_col = 0
    for _, key in ipairs(row_data.keys) do
      local s, e = key_cols(key, char_per_unit)
      if s > cursor_col then
        table.insert(spans, { text = string.rep(' ', s - cursor_col), style = nil })
      end
      table.insert(spans, {
        text = pad_label(key.label, e - s),
        style = resolve_style(key, highlight_map),
      })
      cursor_col = e
    end

    cb:spans(spans)
  end

  return cb
end

return M
