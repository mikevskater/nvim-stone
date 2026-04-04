-- stone/engine/session.lua
-- Single-purpose: open and close the lesson session using native Vim splits.
-- Dependencies: lib/events

local M = {}

---@type integer? autocmd group id
local augroup = nil

---@type integer? lesson pane buffer
local lesson_buf = nil

---@type integer? lesson pane window
local lesson_win = nil

---@type integer? workspace buffer
local workspace_buf = nil

---@type integer? workspace window
local workspace_win = nil

---@type integer? tabpage created for the session
local session_tab = nil

---@type boolean
local active = false

---Open a new lesson session with native split layout.
---Workspace on the left (primary), lesson pane on the right (reference).
---@param events EventBus
---@param state State
---@param config StoneConfig
function M.open(events, state, config)
  if active then
    return
  end

  -- Open a new tab so the session is isolated from the user's workspace
  vim.cmd('tabnew')
  session_tab = vim.api.nvim_get_current_tabpage()

  -- The new tab gives us one window — this becomes the workspace (left)
  workspace_win = vim.api.nvim_get_current_win()
  workspace_buf = vim.api.nvim_get_current_buf()

  -- Set up the workspace buffer as a scratch editing buffer
  vim.api.nvim_buf_set_option(workspace_buf, 'buftype', '')
  vim.api.nvim_buf_set_option(workspace_buf, 'bufhidden', 'wipe')
  vim.api.nvim_buf_set_option(workspace_buf, 'buflisted', false)
  vim.api.nvim_buf_set_option(workspace_buf, 'swapfile', false)
  -- Use a unique name to avoid E95 on re-open
  local session_id = vim.loop.hrtime()
  pcall(vim.api.nvim_buf_set_name, workspace_buf, 'stone://workspace/' .. session_id)

  -- Workspace window options
  vim.api.nvim_set_option_value('number', true, { win = workspace_win })
  vim.api.nvim_set_option_value('relativenumber', vim.o.relativenumber, { win = workspace_win })
  vim.api.nvim_set_option_value('wrap', false, { win = workspace_win })
  vim.api.nvim_set_option_value('signcolumn', 'no', { win = workspace_win })

  -- Create lesson pane on the right via vertical split
  local lesson_width = math.floor(vim.o.columns * 0.35)
  vim.cmd('botright vertical ' .. lesson_width .. 'split')
  lesson_win = vim.api.nvim_get_current_win()
  lesson_buf = vim.api.nvim_create_buf(false, true) -- nofile scratch buffer
  vim.api.nvim_win_set_buf(lesson_win, lesson_buf)

  -- Configure lesson pane as readonly reference
  vim.api.nvim_buf_set_option(lesson_buf, 'buftype', 'nofile')
  vim.api.nvim_buf_set_option(lesson_buf, 'bufhidden', 'wipe')
  vim.api.nvim_buf_set_option(lesson_buf, 'buflisted', false)
  vim.api.nvim_buf_set_option(lesson_buf, 'swapfile', false)
  vim.api.nvim_buf_set_option(lesson_buf, 'modifiable', false)
  pcall(vim.api.nvim_buf_set_name, lesson_buf, 'stone://lesson/' .. session_id)

  -- Lesson pane window options — readonly, wrapped, no line numbers
  vim.api.nvim_set_option_value('wrap', true, { win = lesson_win })
  vim.api.nvim_set_option_value('linebreak', true, { win = lesson_win })
  vim.api.nvim_set_option_value('number', false, { win = lesson_win })
  vim.api.nvim_set_option_value('relativenumber', false, { win = lesson_win })
  vim.api.nvim_set_option_value('signcolumn', 'no', { win = lesson_win })
  vim.api.nvim_set_option_value('winfixwidth', true, { win = lesson_win })
  vim.api.nvim_set_option_value('cursorline', false, { win = lesson_win })

  -- Focus the workspace (left pane)
  vim.api.nvim_set_current_win(workspace_win)

  -- Disable mouse in workspace — forces keyboard-only interaction
  local mouse_maps = {
    '<LeftMouse>', '<2-LeftMouse>', '<3-LeftMouse>', '<4-LeftMouse>',
    '<RightMouse>', '<MiddleMouse>', '<ScrollWheelUp>', '<ScrollWheelDown>',
    '<LeftDrag>', '<LeftRelease>',
  }
  for _, key in ipairs(mouse_maps) do
    vim.keymap.set('n', key, '<Nop>', { buffer = workspace_buf })
    vim.keymap.set('i', key, '<Nop>', { buffer = workspace_buf })
    vim.keymap.set('v', key, '<Nop>', { buffer = workspace_buf })
  end

  -- Store references in state
  active = true
  state:set('session.active', true)
  state:set('session.workspace_buf', workspace_buf)
  state:set('session.workspace_win', workspace_win)
  state:set('session.lesson_buf', lesson_buf)
  state:set('session.lesson_win', lesson_win)
  state:set('session.tab', session_tab)

  -- Register autocmd group for workspace buffer validation
  M._register_autocmds(events, state)

  events:emit('session:opened', {})
end

---Register autocmds on the workspace buffer for validation triggers.
---@param events EventBus
---@param state State
function M._register_autocmds(events, state)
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

  -- Clean up if the session tab is closed externally
  vim.api.nvim_create_autocmd('TabClosed', {
    group = augroup,
    callback = function()
      if session_tab and not vim.api.nvim_tabpage_is_valid(session_tab) then
        M._cleanup(events)
      end
    end,
  })
end

---Close the session and clean up.
function M.close()
  if not active then
    return
  end

  -- Close the session tab (takes all windows with it)
  if session_tab and vim.api.nvim_tabpage_is_valid(session_tab) then
    -- Switch to another tab first if we're on the session tab
    local tabs = vim.api.nvim_list_tabpages()
    if #tabs > 1 then
      for _, tab in ipairs(tabs) do
        if tab ~= session_tab then
          vim.api.nvim_set_current_tabpage(tab)
          break
        end
      end
      -- Now close the session tab
      pcall(vim.cmd, 'tabclose ' .. vim.api.nvim_tabpage_get_number(session_tab))
    else
      -- Only tab — wipe buffers and reset
      if lesson_buf and vim.api.nvim_buf_is_valid(lesson_buf) then
        pcall(vim.api.nvim_buf_delete, lesson_buf, { force = true })
      end
      if workspace_buf and vim.api.nvim_buf_is_valid(workspace_buf) then
        pcall(vim.api.nvim_buf_delete, workspace_buf, { force = true })
      end
    end
  end

  M._cleanup()
end

---Internal cleanup (called from close or tab close autocmd).
---@param events EventBus?
function M._cleanup(events)
  if augroup then
    pcall(vim.api.nvim_del_augroup_by_id, augroup)
    augroup = nil
  end

  lesson_buf = nil
  lesson_win = nil
  workspace_buf = nil
  workspace_win = nil
  session_tab = nil
  active = false

  if events then
    events:emit('session:closed')
  end
end

---Check if a session is currently active.
---@return boolean
function M.is_active()
  return active
end

return M
