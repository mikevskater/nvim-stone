-- stone/engine/session.lua
-- Single-purpose: open and close the lesson session using nvim-float multi-panel.
-- Dependencies: nvim-float, lib/events

local M = {}

---@type table? nvim-float multi-panel state
local panel_state = nil

---@type integer? autocmd group id
local augroup = nil

---Open a new lesson session with split-view layout.
---@param events EventBus
---@param state State
---@param config StoneConfig
function M.open(events, state, config)
  if panel_state then
    return
  end

  local nf = require('nvim-float')

  panel_state = nf.create_multi_panel({
    total_width_ratio = config.ui.width,
    total_height_ratio = config.ui.height,

    layout = {
      split = 'horizontal',
      children = {
        {
          name = 'lesson',
          title = ' Lesson ',
          focusable = true,
          on_render = function(ps)
            events:emit('render:lesson_pane', { panel_state = ps })
          end,
        },
        {
          name = 'workspace',
          title = ' Workspace ',
          focusable = true,
          on_render = function(ps)
            events:emit('render:workspace', { panel_state = ps })
          end,
        },
      },
    },

    footer = ':Stone hint | :Stone reset | :Stone skip | :Stone quit',
    initial_focus = 'workspace',

    on_close = function()
      M._cleanup(events)
    end,

    augroup_name = 'stone_session',
  })

  if not panel_state then
    vim.notify('Stone: failed to create session layout', vim.log.levels.ERROR)
    return
  end

  -- Store references in state
  local workspace_panel = panel_state.panels.workspace
  local lesson_panel = panel_state.panels.lesson

  state:set('session.active', true)
  state:set('session.panel_state', panel_state)

  if workspace_panel then
    state:set('session.workspace_buf', workspace_panel.float.bufnr)
    state:set('session.workspace_win', workspace_panel.float.winid)
  end
  if lesson_panel then
    state:set('session.lesson_buf', lesson_panel.float.bufnr)
    state:set('session.lesson_win', lesson_panel.float.winid)
  end

  -- Register autocmd group for workspace buffer validation
  M._register_autocmds(events, state)

  events:emit('session:opened', {
    panel_state = panel_state,
  })
end

---Register autocmds on the workspace buffer for validation triggers.
---@param events EventBus
---@param state State
function M._register_autocmds(events, state)
  local workspace_buf = state:get('session.workspace_buf')
  if not workspace_buf then
    return
  end

  augroup = vim.api.nvim_create_augroup('stone_workspace', { clear = true })

  vim.api.nvim_create_autocmd({ 'TextChanged', 'InsertLeave' }, {
    group = augroup,
    buffer = workspace_buf,
    callback = function()
      events:emit('workspace:changed')
    end,
  })

  vim.api.nvim_create_autocmd('CursorMoved', {
    group = augroup,
    buffer = workspace_buf,
    callback = function()
      events:emit('workspace:cursor_moved')
    end,
  })
end

---Close the session and clean up.
function M.close()
  local ps = panel_state
  if ps then
    panel_state = nil
    pcall(function() ps:close() end)
  end
end

---Internal cleanup (called from on_close or close).
---@param events EventBus?
function M._cleanup(events)
  if augroup then
    pcall(vim.api.nvim_del_augroup_by_id, augroup)
    augroup = nil
  end
  panel_state = nil
  if events then
    events:emit('session:closed')
  end
end

---Check if a session is currently active.
---@return boolean
function M.is_active()
  return panel_state ~= nil
end

return M
