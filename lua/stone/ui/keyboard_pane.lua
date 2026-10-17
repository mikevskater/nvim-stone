-- stone/ui/keyboard_pane.lua
-- Single-purpose: keyboard-pane lifecycle. Creates an extra :split inside
-- the workspace window with winfixheight=true and modifiable=false, mutes
-- cursor visibility via winhighlight. Renders the gradient on
-- keyboard:highlight and overlays transient hit/miss flashes on
-- keyboard:hit / keyboard:miss for miss_flash_ms.
-- Dependencies: stone.keyboard.renderer (lazy), lib/events

local M = {}

---@type integer?
local pane_buf = nil
---@type integer?
local pane_win = nil
---@type function?
local unsub_highlight = nil
---@type function?
local unsub_hit = nil
---@type function?
local unsub_miss = nil
---@type function?
local unsub_freeplay = nil
---@type StoneKeyboardGeometry?
local current_geometry = nil
---@type table?
local pane_opts = nil
---@type integer?
local namespace = nil
---@type integer?
local pane_augroup = nil

---@type table<string, string> last gradient map received from the tracker
local current_map = {}
---@type table<string, string> per-key transient overlays (hit/miss flashes)
local flash_overlays = {}
---@type table<string, integer> monotonic flash id per key — guards stale timers
local flash_seq = {}
---@type integer
local flash_ms = 200

---Merge the gradient map with any active flash overlays. Overlays win.
---@return table<string, string>
local function merged_map()
  if next(flash_overlays) == nil then return current_map end
  local out = {}
  for k, v in pairs(current_map) do out[k] = v end
  for k, v in pairs(flash_overlays) do out[k] = v end
  return out
end

---Count how many distinct upcoming positions are visible in the gradient.
---Returns 0 if no `next` style is set, 1 if only `next`, 2 if next + +1, etc.
---Sparse maps are tolerated: we use the highest +N suffix present.
---@return integer
local function visible_position_count()
  local has_next = false
  local max_upcoming = 0
  for _, style in pairs(current_map) do
    if style == 'stone_kbd_next' then
      has_next = true
    else
      local n = style:match('^stone_kbd_upcoming_(%d+)$')
      if n then
        n = tonumber(n)
        if n and n > max_upcoming then max_upcoming = n end
      end
    end
  end
  if not has_next and max_upcoming == 0 then return 0 end
  return max_upcoming + (has_next and 1 or 0)
end

---Append a legend row to the ContentBuilder mapping each visible position
---to its color. Skipped when only the `next` key is highlighted (1 position
---= no ambiguity to clarify) or when show_legend is disabled.
---@param cb table ContentBuilder
---@param positions integer how many positions to legend (>= 2)
local function append_legend(cb, positions)
  if positions < 2 then return end
  cb:blank()
  local spans = { { text = '  ', style = nil } }
  table.insert(spans, { text = ' now ', style = 'stone_kbd_next' })
  for i = 1, positions - 1 do
    table.insert(spans, { text = ' ', style = nil })
    local label = string.format(' +%d ', i)
    table.insert(spans, { text = label, style = 'stone_kbd_upcoming_' .. i })
  end
  cb:spans(spans)
end

---Render the current geometry + highlight_map into the pane buffer.
---@param highlight_map table<string, string>
local function render(highlight_map)
  if not pane_buf or not vim.api.nvim_buf_is_valid(pane_buf) then return end
  if not current_geometry then return end

  local renderer = require('stone.keyboard.renderer')
  local cb = renderer.render(current_geometry, highlight_map or {}, pane_opts)

  if pane_opts and pane_opts.show_legend ~= false then
    append_legend(cb, visible_position_count())
  end

  vim.api.nvim_buf_set_option(pane_buf, 'modifiable', true)
  cb:render_to_buffer(pane_buf, namespace)
  vim.api.nvim_buf_set_option(pane_buf, 'modifiable', false)

  -- Force a screen refresh. Without this, vim defers visual updates while
  -- it's waiting for more input — cmdline mode (':' commands) and count-
  -- buffering (e.g. '5j') leave the keyboard pane visually frozen until
  -- the input completes. The buffer is updated regardless; this just makes
  -- the redraw happen now.
  pcall(vim.cmd, 'redraw')
end

---@type integer monotonic id used to coalesce render schedules
local render_seq = 0

---Schedule a render on the next event-loop tick. Called from event handlers
---that fire inside vim.on_key — we don't want to mutate the pane buffer or
---force a `:redraw` while Vim is mid-operator-motion (e.g. between `c` and
---`w` of `cw`). Doing so risks interrupting Vim's input-processing state
---machine and has been observed to drop the user out of insert mode after
---an operator like `cw` completes. Coalescing keeps us at one render per
---tick even when several events fire back-to-back (hit + highlight + flash
---clear all stack up during fast typing).
---
---Synchronous rendering from here is also unsafe for a second reason: this
---function transitively runs inside keyblock's `<expr>` mapping resolver,
---and `<expr>` evaluation holds `textlock` — `nvim_buf_set_lines` throws
---E565 ("Not allowed to change text or change window") when mutated under
---textlock. `vim.schedule` defers the buffer write out of that context.
local function schedule_render()
  render_seq = render_seq + 1
  local seq = render_seq
  vim.schedule(function()
    if render_seq ~= seq then return end
    render(merged_map())
  end)
end

---Apply a transient flash overlay to one key, then clear it after flash_ms.
---Newer flashes on the same key supersede older ones — the older timer's
---clear becomes a no-op via the seq check.
---@param code string W3C key code (matches geometry key id)
---@param style string highlight style name (e.g. 'stone_kbd_hit')
local function flash(code, style)
  if not code then return end
  flash_overlays[code] = style
  flash_seq[code] = (flash_seq[code] or 0) + 1
  local seq = flash_seq[code]
  schedule_render()

  vim.defer_fn(function()
    if flash_seq[code] == seq then
      flash_overlays[code] = nil
      schedule_render()
    end
  end, flash_ms)
end

---Open the keyboard pane below the given workspace window and subscribe
---to keyboard:highlight events. Idempotent — does nothing if already open.
---@param workspace_win integer
---@param events EventBus
---@param geometry StoneKeyboardGeometry
---@param opts? { height?: integer, char_per_unit?: integer, row_gap_threshold?: number, miss_flash_ms?: integer, show_legend?: boolean }
function M.open(workspace_win, events, geometry, opts)
  if pane_win and vim.api.nvim_win_is_valid(pane_win) then
    return
  end
  if not workspace_win or not vim.api.nvim_win_is_valid(workspace_win) then
    return
  end

  opts = opts or {}
  current_geometry = geometry
  pane_opts = opts
  flash_ms = opts.miss_flash_ms or 200
  current_map = {}
  flash_overlays = {}
  flash_seq = {}
  namespace = vim.api.nvim_create_namespace('stone_keyboard_pane')

  -- Reserve two extra rows for the legend (blank separator + legend line)
  -- when auto-deriving height. Explicit opts.height is respected as-is.
  local legend_rows = (opts.show_legend ~= false) and 2 or 0
  local height = opts.height
    or (math.max(7, math.ceil(geometry.meta.units_tall)) + legend_rows)

  vim.api.nvim_set_current_win(workspace_win)
  vim.cmd('belowright ' .. height .. 'split')

  pane_win = vim.api.nvim_get_current_win()
  pane_buf = vim.api.nvim_create_buf(false, true)
  vim.api.nvim_win_set_buf(pane_win, pane_buf)

  vim.api.nvim_buf_set_option(pane_buf, 'buftype', 'nofile')
  vim.api.nvim_buf_set_option(pane_buf, 'bufhidden', 'wipe')
  vim.api.nvim_buf_set_option(pane_buf, 'buflisted', false)
  vim.api.nvim_buf_set_option(pane_buf, 'swapfile', false)
  vim.api.nvim_buf_set_option(pane_buf, 'modifiable', false)
  pcall(vim.api.nvim_buf_set_name, pane_buf, 'stone://keyboard')

  vim.api.nvim_set_option_value('winfixheight', true, { win = pane_win })
  vim.api.nvim_set_option_value('number', false, { win = pane_win })
  vim.api.nvim_set_option_value('relativenumber', false, { win = pane_win })
  vim.api.nvim_set_option_value('signcolumn', 'no', { win = pane_win })
  vim.api.nvim_set_option_value('cursorline', false, { win = pane_win })
  vim.api.nvim_set_option_value('cursorcolumn', false, { win = pane_win })
  vim.api.nvim_set_option_value('wrap', false, { win = pane_win })
  vim.api.nvim_set_option_value('foldcolumn', '0', { win = pane_win })
  vim.api.nvim_set_option_value('winhighlight',
    'CursorLine:Normal,Cursor:Normal,CursorColumn:Normal',
    { win = pane_win })

  pane_augroup = vim.api.nvim_create_augroup('stone_keyboard_pane', { clear = true })
  vim.api.nvim_create_autocmd('BufEnter', {
    group = pane_augroup,
    buffer = pane_buf,
    callback = function()
      if workspace_win and vim.api.nvim_win_is_valid(workspace_win) then
        vim.schedule(function()
          if vim.api.nvim_win_is_valid(workspace_win) then
            pcall(vim.api.nvim_set_current_win, workspace_win)
          end
        end)
      end
    end,
  })

  if vim.api.nvim_win_is_valid(workspace_win) then
    vim.api.nvim_set_current_win(workspace_win)
  end

  unsub_highlight = events:on('keyboard:highlight', function(data)
    current_map = (data and data.map) or {}
    schedule_render()
  end)

  unsub_hit = events:on('keyboard:hit', function(data)
    flash(data and data.code, 'stone_kbd_hit')
  end)

  unsub_miss = events:on('keyboard:miss', function(data)
    flash(data and data.code, 'stone_kbd_miss')
  end)

  -- Free-play: flash actual keypresses when no expected_keystrokes is active
  -- (after lesson completion or for un-backfilled lessons). Reuses the hit
  -- style so it reads as "yep, that key was pressed."
  unsub_freeplay = events:on('keyboard:freeplay', function(data)
    flash(data and data.code, 'stone_kbd_hit')
  end)

  render(merged_map())
end

---Manually trigger a re-render with a given highlight map.
---@param highlight_map table<string, string>
function M.update(highlight_map)
  current_map = highlight_map or {}
  render(merged_map())
end

---Close the keyboard pane and clean up.
function M.close()
  if unsub_highlight then unsub_highlight(); unsub_highlight = nil end
  if unsub_hit       then unsub_hit();       unsub_hit       = nil end
  if unsub_miss      then unsub_miss();      unsub_miss      = nil end
  if unsub_freeplay  then unsub_freeplay();  unsub_freeplay  = nil end
  if pane_augroup then
    pcall(vim.api.nvim_del_augroup_by_id, pane_augroup)
    pane_augroup = nil
  end
  if pane_win and vim.api.nvim_win_is_valid(pane_win) then
    pcall(vim.api.nvim_win_close, pane_win, true)
  end
  if pane_buf and vim.api.nvim_buf_is_valid(pane_buf) then
    pcall(vim.api.nvim_buf_delete, pane_buf, { force = true })
  end
  pane_buf = nil
  pane_win = nil
  current_geometry = nil
  pane_opts = nil
  namespace = nil
  current_map = {}
  flash_overlays = {}
  flash_seq = {}
end

---@return boolean
function M.is_active()
  return pane_win ~= nil and vim.api.nvim_win_is_valid(pane_win)
end

---@return integer?
function M.get_buf() return pane_buf end

---@return integer?
function M.get_win() return pane_win end

return M
