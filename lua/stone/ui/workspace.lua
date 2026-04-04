-- stone/ui/workspace.lua
-- Single-purpose: workspace pane setup and status rendering.
-- Dependencies: nvim-float, lib/events

local M = {}

---@type integer? namespace for status virtual text
local ns = nil

---Set up the workspace buffer with initial content for an exercise.
---@param state State
---@param exercise table exercise definition with initial_content
function M.setup_exercise(state, exercise)
  local workspace_buf = state:get('session.workspace_buf')
  if not workspace_buf or not vim.api.nvim_buf_is_valid(workspace_buf) then
    return
  end

  -- Make buffer modifiable and set content
  vim.api.nvim_buf_set_option(workspace_buf, 'modifiable', true)

  local initial_lines = exercise.initial_content or { '' }
  if type(initial_lines) == 'string' then
    initial_lines = vim.split(initial_lines, '\n', { plain = true })
  end

  vim.api.nvim_buf_set_lines(workspace_buf, 0, -1, false, initial_lines)

  -- Set cursor to initial position if specified
  local workspace_win = state:get('session.workspace_win')
  if workspace_win and vim.api.nvim_win_is_valid(workspace_win) then
    local cursor = exercise.initial_cursor or { 1, 0 }
    pcall(vim.api.nvim_win_set_cursor, workspace_win, cursor)
  end

  -- Set filetype (reset to empty if not specified, so previous exercise's filetype doesn't bleed)
  vim.api.nvim_buf_set_option(workspace_buf, 'filetype', exercise.filetype or '')
end

---Update the status virtual text on the workspace buffer.
---@param state State
---@param info table { keystrokes: integer, par: integer?, elapsed: integer?, countdown: integer?, urgency: string? }
function M.update_status(state, info)
  local workspace_buf = state:get('session.workspace_buf')
  if not workspace_buf or not vim.api.nvim_buf_is_valid(workspace_buf) then
    return
  end

  if not ns then
    ns = vim.api.nvim_create_namespace('stone_workspace_status')
  end

  -- Clear previous status
  vim.api.nvim_buf_clear_namespace(workspace_buf, ns, 0, -1)

  -- Build status chunks
  local chunks = {
    { string.format(' Keystrokes: %d', info.keystrokes), 'StoneKeystroke' },
  }
  if info.par then
    table.insert(chunks, { string.format('  Par: %d', info.par), 'StoneTimer' })
  end

  if info.countdown then
    -- Timed challenge mode: show countdown with urgency coloring
    local timer_hl = 'StoneTimer'
    if info.urgency == 'critical' then
      timer_hl = 'StoneTimerCritical'
    elseif info.urgency == 'warn' then
      timer_hl = 'StoneTimerWarn'
    end
    local minutes = math.floor(info.countdown / 60)
    local seconds = info.countdown % 60
    table.insert(chunks, { string.format('  %d:%02d', minutes, seconds), timer_hl })
  elseif info.elapsed then
    table.insert(chunks, { string.format('  Time: %ds', info.elapsed), 'StoneTimer' })
  end

  -- Place as virtual text on line 0
  vim.api.nvim_buf_set_extmark(workspace_buf, ns, 0, 0, {
    virt_text = chunks,
    virt_text_pos = 'right_align',
  })
end

---@type integer? namespace for flash extmarks (separate from status)
local flash_ns = nil

---@type integer? timer handle for clearing flash
local flash_timer = nil

---Show success feedback on the workspace with auto-clear.
---@param state State
function M.show_success(state)
  local workspace_buf = state:get('session.workspace_buf')
  if not workspace_buf or not vim.api.nvim_buf_is_valid(workspace_buf) then
    return
  end

  if not flash_ns then
    flash_ns = vim.api.nvim_create_namespace('stone_workspace_flash')
  end

  -- Clear any previous flash
  vim.api.nvim_buf_clear_namespace(workspace_buf, flash_ns, 0, -1)
  if flash_timer then
    vim.fn.timer_stop(flash_timer)
    flash_timer = nil
  end

  local line_count = vim.api.nvim_buf_line_count(workspace_buf)
  vim.api.nvim_buf_set_extmark(workspace_buf, flash_ns, math.max(0, line_count - 1), 0, {
    virt_text = { { ' ✓ Correct!', 'StoneSuccess' } },
    virt_text_pos = 'eol',
  })

  -- Highlight all lines briefly with success
  for i = 0, line_count - 1 do
    vim.api.nvim_buf_set_extmark(workspace_buf, flash_ns, i, 0, {
      line_hl_group = 'StoneSuccessFlash',
    })
  end

  -- Clear the line highlight after 400ms (keep the checkmark)
  flash_timer = vim.fn.timer_start(400, function()
    vim.schedule(function()
      if workspace_buf and vim.api.nvim_buf_is_valid(workspace_buf) and flash_ns then
        vim.api.nvim_buf_clear_namespace(workspace_buf, flash_ns, 0, -1)
        -- Re-add just the checkmark without line highlight
        local lc = vim.api.nvim_buf_line_count(workspace_buf)
        vim.api.nvim_buf_set_extmark(workspace_buf, flash_ns, math.max(0, lc - 1), 0, {
          virt_text = { { ' ✓ Correct!', 'StoneSuccess' } },
          virt_text_pos = 'eol',
        })
      end
    end)
    flash_timer = nil
  end)
end

---Show error feedback flash on the workspace (brief red flash).
---@param state State
function M.show_error(state)
  local workspace_buf = state:get('session.workspace_buf')
  if not workspace_buf or not vim.api.nvim_buf_is_valid(workspace_buf) then
    return
  end

  if not flash_ns then
    flash_ns = vim.api.nvim_create_namespace('stone_workspace_flash')
  end

  -- Clear any previous flash
  vim.api.nvim_buf_clear_namespace(workspace_buf, flash_ns, 0, -1)
  if flash_timer then
    vim.fn.timer_stop(flash_timer)
    flash_timer = nil
  end

  local line_count = vim.api.nvim_buf_line_count(workspace_buf)

  -- Highlight all lines with error flash
  for i = 0, line_count - 1 do
    vim.api.nvim_buf_set_extmark(workspace_buf, flash_ns, i, 0, {
      line_hl_group = 'StoneErrorFlash',
    })
  end

  -- Clear after 300ms
  flash_timer = vim.fn.timer_start(300, function()
    vim.schedule(function()
      if workspace_buf and vim.api.nvim_buf_is_valid(workspace_buf) and flash_ns then
        vim.api.nvim_buf_clear_namespace(workspace_buf, flash_ns, 0, -1)
      end
    end)
    flash_timer = nil
  end)
end

---Clear all workspace status virtual text.
---@param state State
function M.clear_status(state)
  local workspace_buf = state:get('session.workspace_buf')
  if not workspace_buf or not vim.api.nvim_buf_is_valid(workspace_buf) then
    return
  end

  if ns then
    vim.api.nvim_buf_clear_namespace(workspace_buf, ns, 0, -1)
  end
end

return M
