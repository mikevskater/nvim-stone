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

---@type integer[] secondary workspace buffers created for multi-buffer exercises
local secondary_bufs = {}

---@type integer[] secondary workspace windows (splits) for multi-buffer exercises
local secondary_wins = {}

---@type string? temp file path backing the workspace buffer

---@type string[] temp file paths for secondary buffers

---@type boolean
local active = false

---@type StoneKeyboardTracker?
local keyboard_tracker = nil

---@type function[] subscriptions that drive keyboard-pane lifecycle
local keyboard_unsubs = {}

---@type StoneConfig? cached so toggle/event handlers see live config values
local keyboard_config = nil

---Open a new lesson session with native split layout.
---Lesson pane position is controlled by config.ui.lesson_position ('left' or 'right').
---@param events EventBus
---@param state State
---@param config StoneConfig
function M.open(events, state, config)
  if active then
    return
  end

  local lesson_position = (config.ui and config.ui.lesson_position) or 'left'
  local lesson_width_pct = (config.ui and config.ui.lesson_width) or 0.35
  local lesson_width = math.floor(vim.o.columns * lesson_width_pct)

  -- Open a new tab so the session is isolated from the user's workspace
  vim.cmd('tabnew')
  session_tab = vim.api.nvim_get_current_tabpage()

  -- The new tab gives us one window — this becomes the initial pane
  local initial_win = vim.api.nvim_get_current_win()
  local initial_buf = vim.api.nvim_get_current_buf()

  -- Use a unique name to avoid E95 on re-open
  local session_id = vim.loop.hrtime()

  -- Create lesson pane via vertical split
  local split_cmd = lesson_position == 'left'
    and ('topleft vertical ' .. lesson_width .. 'split')
    or ('botright vertical ' .. lesson_width .. 'split')
  vim.cmd(split_cmd)

  -- After split: current window is the new lesson pane
  lesson_win = vim.api.nvim_get_current_win()
  lesson_buf = vim.api.nvim_create_buf(false, true) -- nofile scratch buffer
  vim.api.nvim_win_set_buf(lesson_win, lesson_buf)

  -- The initial window becomes the workspace
  workspace_win = initial_win

  -- Create a scratch-style buffer with buftype=acwrite so :w, :wq, ZZ all
  -- succeed via a BufWriteCmd intercept. We deliberately avoid a real file —
  -- a real tempfile would be re-validated by :checktime on FocusGained, and
  -- if the nvim temp dir is cleaned between focus events, Vim emits E211.
  vim.api.nvim_set_current_win(workspace_win)
  workspace_buf = vim.api.nvim_create_buf(false, false)
  vim.api.nvim_win_set_buf(workspace_win, workspace_buf)

  vim.api.nvim_buf_set_option(workspace_buf, 'buftype', 'acwrite')
  vim.api.nvim_buf_set_option(workspace_buf, 'bufhidden', 'wipe')
  vim.api.nvim_buf_set_option(workspace_buf, 'buflisted', false)
  vim.api.nvim_buf_set_option(workspace_buf, 'swapfile', false)
  pcall(vim.api.nvim_buf_set_name, workspace_buf, 'stone://workspace/' .. session_id)

  -- Absorb :w / :wq writes silently so the user can press them without error.
  vim.api.nvim_create_autocmd('BufWriteCmd', {
    group = vim.api.nvim_create_augroup('stone_workspace_write_' .. session_id, { clear = true }),
    buffer = workspace_buf,
    callback = function()
      pcall(vim.api.nvim_buf_set_option, workspace_buf, 'modified', false)
    end,
  })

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

  -- Focus the workspace pane
  vim.api.nvim_set_current_win(workspace_win)

  -- Intercept quit commands so they don't close the session.
  -- :w works naturally (writes to the temp file), but :q/:wq/:q! must be caught.
  -- We use a CmdlineLeave autocmd to silently absorb quit commands when the
  -- workspace buffer is focused, since buffer-local user commands cannot start
  -- with a lowercase letter.
  vim.api.nvim_create_autocmd('CmdlineLeave', {
    group = vim.api.nvim_create_augroup('stone_quit_intercept', { clear = true }),
    callback = function()
      local cmdtype = vim.fn.getcmdtype()
      if cmdtype ~= ':' then return end

      local cmd = vim.fn.getcmdline()
      -- Match q, q!, wq, wq!, x, x! (with optional leading whitespace)
      if not cmd:match('^%s*[qx]!?$') and not cmd:match('^%s*wq!?$') then
        return
      end

      -- Only intercept when the workspace buffer is active
      local cur_buf = vim.api.nvim_get_current_buf()
      if cur_buf ~= workspace_buf then return end

      -- Replace the quit command: write if needed, then swallow the quit
      vim.schedule(function()
        if cmd:match('w') then
          pcall(vim.cmd, 'silent! write')
        end
      end)

      -- Clear the command line so the original command doesn't execute
      vim.fn.setcmdline('')
    end,
  })

  -- ZZ and ZQ are Normal-mode equivalents — remap on the buffer.
  vim.keymap.set('n', 'ZZ', function()
    pcall(vim.cmd, 'silent! write')
  end, { buffer = workspace_buf, desc = 'Stone: intercept ZZ' })
  vim.keymap.set('n', 'ZQ', '<Nop>', { buffer = workspace_buf, desc = 'Stone: intercept ZQ' })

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

  -- Phase 8: keyboard visualization pane (additive, opt-out via config).
  -- Defers pane creation until the first exercise:start so the intro phase
  -- isn't visually cluttered. The tracker is created up-front so it can
  -- observe lesson:start / exercise:start / key:pressed across the session.
  local kb_enabled = config and config.keyboard and config.keyboard.enabled
  if kb_enabled == nil then kb_enabled = true end
  if kb_enabled then
    M._init_keyboard_subsystem(events, config, state)
  end
end

---Initialize the keyboard subsystem for the active session: register colors,
---spawn a single tracker, and subscribe pane lifecycle to exercise events.
---The pane itself is opened lazily on the first exercise:start.
---@param events EventBus
---@param config StoneConfig
---@param state State
function M._init_keyboard_subsystem(events, config, state)
  keyboard_config = config
  local kb = config.keyboard or {}

  pcall(function()
    require('stone.keyboard.colors').register({
      upcoming = kb.upcoming,
      colors = kb.colors,
    })
  end)

  -- Subscribe pane lifecycle FIRST so the pane is open (and listening on
  -- keyboard:highlight) before the tracker's own exercise:start handler
  -- fires its initial highlight emit. EventBus dispatches in subscription
  -- order, so this ordering is what makes the first key light up on the
  -- very first frame instead of after the user presses something.
  table.insert(keyboard_unsubs, events:on('exercise:start', function()
    if keyboard_config and keyboard_config.keyboard
       and keyboard_config.keyboard.enabled ~= false then
      M.open_keyboard_pane(events, keyboard_config)
    end
  end))

  table.insert(keyboard_unsubs, events:on('lesson:complete', function()
    M.close_keyboard_pane()
  end))

  -- Resolve geometry up-front so the tracker can use it for side-aware
  -- modifier highlighting (right-shift for left-hand keys, etc.).
  local geom_name = kb.geometry or 'ansi_101'
  local geom_ok, geometry = pcall(require, 'stone.keyboard.geometry.' .. geom_name)
  if not geom_ok then geometry = nil end

  local Tracker = require('stone.keyboard.tracker')
  keyboard_tracker = Tracker.new(events, {
    upcoming = kb.upcoming or 5,
    geometry = geometry,
  })

  -- Optional input-blocker: reverts buffer changes from incorrect keystrokes
  -- when an exercise has expected_keystrokes. The tracker still emits
  -- keyboard:miss for visualization + stats; the blocker just undoes the
  -- buffer effect.
  if kb.block_incorrect ~= false and state then
    require('stone.engine.block').start(events, state)
  end
end

---Open the keyboard pane (idempotent). Requires an active session and a
---tracker initialized via _init_keyboard_subsystem. Respects config.keyboard.min_height.
---@param events EventBus
---@param config StoneConfig
---@param state State?
---@return boolean opened true if the pane was newly created
function M.open_keyboard_pane(events, config, state)
  if not active or not workspace_win or not vim.api.nvim_win_is_valid(workspace_win) then
    return false
  end
  local pane_ok, keyboard_pane = pcall(require, 'stone.ui.keyboard_pane')
  if not pane_ok then return false end
  if keyboard_pane.is_active() then return false end

  local kb = (config and config.keyboard) or {}
  local min_height = kb.min_height or 30
  if vim.o.lines < min_height then return false end

  local geom_name = kb.geometry or 'ansi_101'
  local geom_ok, geometry = pcall(require, 'stone.keyboard.geometry.' .. geom_name)
  if not geom_ok then return false end

  -- Lazy tracker init for the toggle-during-disabled-session case: if a user
  -- starts a session with keyboard.enabled=false and later toggles it on, the
  -- subsystem wasn't initialized at session.open time. Bootstrap it now.
  if not keyboard_tracker then
    M._init_keyboard_subsystem(events, config, state)
  end

  keyboard_pane.open(workspace_win, events, geometry, {
    height = kb.height,
    miss_flash_ms = kb.miss_flash_ms,
  })
  return true
end

---Close the keyboard pane. Tracker stays alive so the next exercise:start
---can re-open the pane mid-session. Tracker is disposed only on session close.
function M.close_keyboard_pane()
  pcall(function() require('stone.ui.keyboard_pane').close() end)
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

  -- Bounce focus back to workspace if the lesson pane gains focus
  if lesson_buf then
    vim.api.nvim_create_autocmd('BufEnter', {
      group = augroup,
      buffer = lesson_buf,
      callback = function()
        if workspace_win and vim.api.nvim_win_is_valid(workspace_win) then
          vim.schedule(function()
            if workspace_win and vim.api.nvim_win_is_valid(workspace_win) then
              pcall(vim.api.nvim_set_current_win, workspace_win)
            end
          end)
        end
      end,
    })
  end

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

---Create secondary buffers for a multi-buffer exercise.
---Each entry in `buffers` is { name: string, content: string|string[], filetype?: string }.
---If `layout` is specified, opens splits; otherwise buffers are loaded but hidden.
---@param events EventBus
---@param state State
---@param buffers table[] list of secondary buffer definitions
---@param layout? string 'vsplit'|'hsplit'|nil (nil = hidden buffers only)
function M.create_secondary_buffers(events, state, buffers, layout)
  if not active or not workspace_win or not vim.api.nvim_win_is_valid(workspace_win) then
    return
  end

  local session_id = vim.loop.hrtime()

  for i, buf_def in ipairs(buffers) do
    -- Create a scratch buffer with buftype=acwrite. Same rationale as the
    -- workspace buffer: no real file means no E211 from :checktime when the
    -- user returns to nvim after losing focus.
    local lines = buf_def.content or { '' }
    if type(lines) == 'string' then
      lines = vim.split(lines, '\n', { plain = true })
    end

    local buf = vim.api.nvim_create_buf(false, false)
    vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)
    vim.api.nvim_buf_set_option(buf, 'buftype', 'acwrite')
    vim.api.nvim_buf_set_option(buf, 'bufhidden', 'wipe')
    vim.api.nvim_buf_set_option(buf, 'buflisted', false)
    vim.api.nvim_buf_set_option(buf, 'swapfile', false)
    pcall(vim.api.nvim_buf_set_name, buf, 'stone://secondary/' .. session_id .. '/' .. i)

    if buf_def.filetype then
      vim.api.nvim_buf_set_option(buf, 'filetype', buf_def.filetype)
    end

    vim.api.nvim_create_autocmd('BufWriteCmd', {
      group = vim.api.nvim_create_augroup('stone_secondary_write_' .. session_id .. '_' .. i, { clear = true }),
      buffer = buf,
      callback = function()
        pcall(vim.api.nvim_buf_set_option, buf, 'modified', false)
      end,
    })

    table.insert(secondary_bufs, buf)

    -- Optionally open in a split
    if layout then
      -- Focus the workspace window before splitting
      vim.api.nvim_set_current_win(workspace_win)
      local split_cmd = layout == 'hsplit' and 'split' or 'vsplit'
      vim.cmd(split_cmd)
      local win = vim.api.nvim_get_current_win()
      vim.api.nvim_win_set_buf(win, buf)
      table.insert(secondary_wins, win)
    end

    -- Register autocmds on this buffer for validation
    if augroup then
      vim.api.nvim_create_autocmd({ 'TextChanged', 'InsertLeave' }, {
        group = augroup,
        buffer = buf,
        callback = function()
          events:emit('workspace:changed')
        end,
      })
      vim.api.nvim_create_autocmd('CursorMoved', {
        group = augroup,
        buffer = buf,
        callback = function()
          events:emit('workspace:cursor_moved')
        end,
      })
    end
  end

  -- Return focus to main workspace
  if workspace_win and vim.api.nvim_win_is_valid(workspace_win) then
    vim.api.nvim_set_current_win(workspace_win)
  end

  -- Store references in state
  state:set('session.secondary_bufs', secondary_bufs)
  state:set('session.secondary_wins', secondary_wins)
end

---Clean up secondary buffers and windows from a multi-buffer exercise.
---@param state State
function M.cleanup_secondary_buffers(state)
  -- Close secondary windows first
  for _, win in ipairs(secondary_wins) do
    if vim.api.nvim_win_is_valid(win) then
      pcall(vim.api.nvim_win_close, win, true)
    end
  end
  secondary_wins = {}

  -- Delete secondary buffers
  for _, buf in ipairs(secondary_bufs) do
    if vim.api.nvim_buf_is_valid(buf) then
      pcall(vim.api.nvim_buf_delete, buf, { force = true })
    end
  end
  secondary_bufs = {}

  if state then
    state:set('session.secondary_bufs', {})
    state:set('session.secondary_wins', {})
  end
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
  for _, unsub in ipairs(keyboard_unsubs) do
    if type(unsub) == 'function' then pcall(unsub) end
  end
  keyboard_unsubs = {}
  if keyboard_tracker then
    pcall(function() keyboard_tracker:dispose() end)
    keyboard_tracker = nil
  end
  keyboard_config = nil
  pcall(function() require('stone.engine.block').stop() end)
  pcall(function() require('stone.ui.keyboard_pane').close() end)

  if augroup then
    pcall(vim.api.nvim_del_augroup_by_id, augroup)
    augroup = nil
  end
  pcall(vim.api.nvim_del_augroup_by_name, 'stone_quit_intercept')

  -- Clean up secondary buffers/windows
  for _, win in ipairs(secondary_wins) do
    if vim.api.nvim_win_is_valid(win) then
      pcall(vim.api.nvim_win_close, win, true)
    end
  end
  for _, buf in ipairs(secondary_bufs) do
    if vim.api.nvim_buf_is_valid(buf) then
      pcall(vim.api.nvim_buf_delete, buf, { force = true })
    end
  end
  secondary_bufs = {}
  secondary_wins = {}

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
