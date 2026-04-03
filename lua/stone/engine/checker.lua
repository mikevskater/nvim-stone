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
  }

  local workspace_win = state:get('session.workspace_win')
  if workspace_win and vim.api.nvim_win_is_valid(workspace_win) then
    context.cursor_pos = vim.api.nvim_win_get_cursor(workspace_win)
  end

  -- Read registers for register_content validator
  local needs_registers = false
  for _, check in ipairs(exercise.validation) do
    if check.type == 'register_content' then
      needs_registers = true
      break
    end
  end
  if needs_registers then
    context.registers = {}
    for _, check in ipairs(exercise.validation) do
      if check.type == 'register_content' and check.expected and check.expected.register then
        local reg = check.expected.register
        context.registers[reg] = vim.fn.getreg(reg)
      end
    end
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
