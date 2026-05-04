-- stone/ui/keyboard_pane.lua
-- Single-purpose: keyboard-pane lifecycle. Creates an extra :split inside
-- the workspace window with winfixheight=true and modifiable=false, mutes
-- cursor visibility via winhighlight, and re-renders on keyboard:highlight.
-- Dependencies: stone.keyboard.renderer (lazy), lib/events

local M = {}

---@type integer?
local pane_buf = nil
---@type integer?
local pane_win = nil
---@type function?
local unsub_highlight = nil
---@type StoneKeyboardGeometry?
local current_geometry = nil
---@type table?
local pane_opts = nil
---@type integer?
local namespace = nil
---@type integer?
local pane_augroup = nil

---Render the current geometry + highlight_map into the pane buffer.
---@param highlight_map table<string, string>
local function render(highlight_map)
  if not pane_buf or not vim.api.nvim_buf_is_valid(pane_buf) then return end
  if not current_geometry then return end

  local renderer = require('stone.keyboard.renderer')
  local cb = renderer.render(current_geometry, highlight_map or {}, pane_opts)

  vim.api.nvim_buf_set_option(pane_buf, 'modifiable', true)
  cb:render_to_buffer(pane_buf, namespace)
  vim.api.nvim_buf_set_option(pane_buf, 'modifiable', false)
end

---Open the keyboard pane below the given workspace window and subscribe
---to keyboard:highlight events. Idempotent — does nothing if already open.
---@param workspace_win integer
---@param events EventBus
---@param geometry StoneKeyboardGeometry
---@param opts? { height?: integer, char_per_unit?: integer, row_gap_threshold?: number }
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
  namespace = vim.api.nvim_create_namespace('stone_keyboard_pane')

  local height = opts.height or math.max(7, math.ceil(geometry.meta.units_tall))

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
    render(data and data.map or {})
  end)

  render({})
end

---Manually trigger a re-render with a given highlight map.
---@param highlight_map table<string, string>
function M.update(highlight_map)
  render(highlight_map)
end

---Close the keyboard pane and clean up.
function M.close()
  if unsub_highlight then
    unsub_highlight()
    unsub_highlight = nil
  end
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
