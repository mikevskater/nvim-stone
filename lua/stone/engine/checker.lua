-- stone/engine/checker.lua
-- Single-purpose: debounced validation dispatcher — checks workspace against exercise criteria.
-- Dependencies: core/validators, lib/debounce, lib/events

local validators = require('stone.core.validators')
local debounce = require('stone.lib.debounce')

local M = {}

---@type function? debounced check function
local debounced_check = nil

---@type function? unsubscribe for workspace:changed
local unsub_changed = nil

---@type function? unsubscribe for workspace:cursor_moved
local unsub_cursor = nil

---Initialize the checker and subscribe to workspace events.
---@param events EventBus
---@param state State
function M.init(events, state)
  -- Create debounced validation (50ms delay)
  debounced_check = debounce.create(function()
    M._run_checks(events, state)
  end, 50)

  unsub_changed = events:on('workspace:changed', function()
    if debounced_check then
      debounced_check()
    end
  end)

  unsub_cursor = events:on('workspace:cursor_moved', function()
    if debounced_check then
      debounced_check()
    end
  end)
end

---Run all validation checks for the current exercise.
---@param events EventBus
---@param state State
function M._run_checks(events, state)
  if not state:get('session.active') then
    return
  end

  local lesson = state:get('current.lesson')
  local exercise_index = state:get('current.exercise_index')
  if not lesson or not exercise_index then
    return
  end

  local exercise = lesson.exercises[exercise_index]
  if not exercise or not exercise.validation then
    return
  end

  local workspace_buf = state:get('session.workspace_buf')
  if not workspace_buf or not vim.api.nvim_buf_is_valid(workspace_buf) then
    return
  end

  -- Build validation context
  local context = {
    buffer_lines = vim.api.nvim_buf_get_lines(workspace_buf, 0, -1, false),
    keystroke_log = state:get('current.keystroke_log') or {},
    command_log = state:get('current.command_log') or {},
  }

  local workspace_win = state:get('session.workspace_win')
  if workspace_win and vim.api.nvim_win_is_valid(workspace_win) then
    context.cursor_pos = vim.api.nvim_win_get_cursor(workspace_win)
  end

  -- Collect extended context for multi-buffer/window validators
  local needs_extended = false
  local needs_registers = false
  for _, check in ipairs(exercise.validation) do
    local t = check.type
    if t == 'register_content' or t == 'macro_recorded' then
      needs_registers = true
    elseif t == 'window_count' or t == 'buffer_count' or t == 'buffer_exists'
        or t == 'buffer_focused' or t == 'tab_count' or t == 'quickfix_content'
        or t == 'multi_buffer_match' or t == 'command_executed' then
      needs_extended = true
    end
  end

  if needs_registers then
    context.registers = {}
    for _, check in ipairs(exercise.validation) do
      if (check.type == 'register_content' or check.type == 'macro_recorded')
          and check.expected and check.expected.register then
        local reg = check.expected.register
        context.registers[reg] = vim.fn.getreg(reg)
      end
    end
  end

  if needs_extended then
    -- Window info for the current tabpage
    local session_tab = state:get('session.tab')
    local tab_wins = {}
    if session_tab and vim.api.nvim_tabpage_is_valid(session_tab) then
      tab_wins = vim.api.nvim_tabpage_list_wins(session_tab)
    end
    context.windows = vim.fn.getwininfo()
    context.window_count = #tab_wins
    context.tab_count = #vim.api.nvim_list_tabpages()

    -- Listed buffers
    context.buffers = {}
    for _, bufnr in ipairs(vim.api.nvim_list_bufs()) do
      if vim.api.nvim_buf_is_loaded(bufnr) and vim.bo[bufnr].buflisted then
        table.insert(context.buffers, {
          bufnr = bufnr,
          name = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(bufnr), ':t'),
          full_name = vim.api.nvim_buf_get_name(bufnr),
          filetype = vim.bo[bufnr].filetype,
          lines = vim.api.nvim_buf_get_lines(bufnr, 0, -1, false),
        })
      end
    end

    -- Current buffer name (for buffer_focused)
    context.current_buf_name = vim.fn.fnamemodify(
      vim.api.nvim_buf_get_name(vim.api.nvim_get_current_buf()), ':t'
    )

    -- Quickfix and location list
    context.quickfix = vim.fn.getqflist()
    context.loclist = vim.fn.getloclist(0)
  end

  -- Run all validation checks
  local all_passed = true
  local fail_message = nil
  for _, check in ipairs(exercise.validation) do
    local result = validators.validate(check.type, context, check.expected)
    if not result.passed then
      all_passed = false
      fail_message = result.message
      break
    end
  end

  if all_passed then
    events:emit('exercise:complete', {
      exercise_index = exercise_index,
      lesson_id = lesson.id,
    })
  else
    events:emit('validation:failed', {
      exercise_index = exercise_index,
      lesson_id = lesson.id,
      message = fail_message,
    })
  end
end

---Clean up subscriptions.
function M.cleanup()
  if unsub_changed then
    unsub_changed()
    unsub_changed = nil
  end
  if unsub_cursor then
    unsub_cursor()
    unsub_cursor = nil
  end
  debounced_check = nil
end

return M
