-- stone/core/validators.lua
-- Single-purpose: pure validation functions for exercise completion checks.
-- Dependencies: none

local M = {}

---@alias ValidatorType 'buffer_match'|'cursor_position'|'regex_match'|'custom_fn'|'keystroke_sequence'|'register_content'|'negative_check'|'window_count'|'buffer_count'|'buffer_exists'|'buffer_focused'|'tab_count'|'quickfix_content'|'multi_buffer_match'|'command_executed'|'macro_recorded'

---@class ValidationResult
---@field passed boolean
---@field message string?

---Check if buffer content matches expected lines exactly.
---@param buffer_lines string[] current buffer content
---@param expected string|string[] expected content (string or lines)
---@return ValidationResult
function M.buffer_match(buffer_lines, expected)
  local expected_lines = expected
  if type(expected) == 'string' then
    expected_lines = vim.split(expected, '\n', { plain = true })
  end

  -- Trim trailing empty lines from both
  buffer_lines = M._trim_trailing_empty(buffer_lines)
  expected_lines = M._trim_trailing_empty(expected_lines)

  if #buffer_lines ~= #expected_lines then
    return {
      passed = false,
      message = string.format('Expected %d lines, got %d', #expected_lines, #buffer_lines),
    }
  end

  for i = 1, #expected_lines do
    if buffer_lines[i] ~= expected_lines[i] then
      return {
        passed = false,
        message = string.format('Line %d: expected "%s", got "%s"', i, expected_lines[i], buffer_lines[i] or ''),
      }
    end
  end

  return { passed = true }
end

---Check if cursor is at the expected position.
---@param cursor_pos integer[] {row, col} (1-indexed row, 0-indexed col)
---@param expected table { row: integer, col: integer? }
---@return ValidationResult
function M.cursor_position(cursor_pos, expected)
  local row_match = cursor_pos[1] == expected.row

  if expected.col ~= nil then
    local col_match = cursor_pos[2] == expected.col
    if row_match and col_match then
      return { passed = true }
    end
    return {
      passed = false,
      message = string.format(
        'Expected cursor at (%d, %d), got (%d, %d)',
        expected.row, expected.col, cursor_pos[1], cursor_pos[2]
      ),
    }
  end

  if row_match then
    return { passed = true }
  end
  return {
    passed = false,
    message = string.format('Expected cursor on line %d, got line %d', expected.row, cursor_pos[1]),
  }
end

---Check if any buffer line matches a Lua pattern.
---@param buffer_lines string[] current buffer content
---@param expected table { pattern: string, line: integer? }
---@return ValidationResult
function M.regex_match(buffer_lines, expected)
  local pattern = expected.pattern
  if not pattern then
    return { passed = false, message = 'regex_match: no pattern provided' }
  end

  -- If specific line is given, only check that line
  if expected.line then
    local line = buffer_lines[expected.line]
    if not line then
      return { passed = false, message = string.format('Line %d does not exist', expected.line) }
    end
    if line:match(pattern) then
      return { passed = true }
    end
    return {
      passed = false,
      message = string.format('Line %d does not match pattern "%s"', expected.line, pattern),
    }
  end

  -- Check all lines
  for _, line in ipairs(buffer_lines) do
    if line:match(pattern) then
      return { passed = true }
    end
  end
  return {
    passed = false,
    message = string.format('No line matches pattern "%s"', pattern),
  }
end

---Check if the keystroke log contains an expected sequence of keys.
---@param keystroke_log string[] recorded keystrokes
---@param expected table { sequence: string[], ordered: boolean? }
---@return ValidationResult
function M.keystroke_sequence(keystroke_log, expected)
  local sequence = expected.sequence
  if not sequence or #sequence == 0 then
    return { passed = false, message = 'keystroke_sequence: no sequence provided' }
  end

  if expected.ordered == false then
    -- Unordered: just check that every key in the sequence appears somewhere in the log
    for _, key in ipairs(sequence) do
      local found = false
      for _, logged in ipairs(keystroke_log) do
        if logged == key then
          found = true
          break
        end
      end
      if not found then
        return {
          passed = false,
          message = string.format('Key "%s" not found in keystroke log', key),
        }
      end
    end
    return { passed = true }
  end

  -- Ordered: find the sequence as a subsequence of the log
  local seq_idx = 1
  for _, logged in ipairs(keystroke_log) do
    if logged == sequence[seq_idx] then
      seq_idx = seq_idx + 1
      if seq_idx > #sequence then
        return { passed = true }
      end
    end
  end

  return {
    passed = false,
    message = string.format(
      'Expected keystroke sequence not found (matched %d of %d)',
      seq_idx - 1, #sequence
    ),
  }
end

---Check if a Vim register contains expected content.
---@param registers table<string, string> map of register name to content
---@param expected table { register: string, content: string?, pattern: string? }
---@return ValidationResult
function M.register_content(registers, expected)
  local reg = expected.register
  if not reg then
    return { passed = false, message = 'register_content: no register specified' }
  end

  local content = registers[reg]
  if content == nil then
    return {
      passed = false,
      message = string.format('Register "%s" is empty or unavailable', reg),
    }
  end

  -- Check exact content match
  if expected.content ~= nil then
    if content == expected.content then
      return { passed = true }
    end
    return {
      passed = false,
      message = string.format('Register "%s": expected "%s", got "%s"', reg, expected.content, content),
    }
  end

  -- Check pattern match
  if expected.pattern then
    if content:match(expected.pattern) then
      return { passed = true }
    end
    return {
      passed = false,
      message = string.format('Register "%s" does not match pattern "%s"', reg, expected.pattern),
    }
  end

  -- If neither content nor pattern, just check register is non-empty
  if content ~= '' then
    return { passed = true }
  end
  return {
    passed = false,
    message = string.format('Register "%s" is empty', reg),
  }
end

---Inverse validator: fails if the inner check passes.
---Used for "don't do X" constraints (e.g., don't use arrow keys, buffer must NOT contain a pattern).
---@param context table full validation context
---@param expected table { type: ValidatorType, expected: any, message: string? }
---@return ValidationResult
function M.negative_check(context, expected)
  local inner_type = expected.type
  local inner_expected = expected.expected
  if not inner_type then
    return { passed = false, message = 'negative_check: no inner type specified' }
  end

  local inner_result = M.validate(inner_type, context, inner_expected)

  if inner_result.passed then
    return {
      passed = false,
      message = expected.message or 'Negative check failed: forbidden condition was met',
    }
  end

  return { passed = true }
end

---Run a custom validation function.
---@param context table full validation context
---@param expected table { fn: function }
---@return ValidationResult
function M.custom_fn(context, expected)
  local fn = expected.fn
  if type(fn) ~= 'function' then
    return { passed = false, message = 'custom_fn: expected a function' }
  end

  local ok, result = pcall(fn, context)
  if not ok then
    return { passed = false, message = 'custom_fn error: ' .. tostring(result) }
  end

  if type(result) == 'boolean' then
    return { passed = result, message = result and nil or 'Custom check failed' }
  end

  if type(result) == 'table' and result.passed ~= nil then
    return result
  end

  return { passed = false, message = 'custom_fn: invalid return value' }
end

---Check if the number of windows matches expected count.
---@param window_count integer actual window count in session tab
---@param expected integer expected window count
---@return ValidationResult
function M.window_count(window_count, expected)
  if window_count == expected then
    return { passed = true }
  end
  return {
    passed = false,
    message = string.format('Expected %d windows, got %d', expected, window_count),
  }
end

---Check if the number of listed buffers matches expected count.
---@param buffers table[] buffer info from context
---@param expected integer expected buffer count
---@return ValidationResult
function M.buffer_count(buffers, expected)
  local count = #buffers
  if count == expected then
    return { passed = true }
  end
  return {
    passed = false,
    message = string.format('Expected %d buffers, got %d', expected, count),
  }
end

---Check if a buffer with a given name exists.
---@param buffers table[] buffer info from context
---@param expected table { name: string, pattern: boolean? }
---@return ValidationResult
function M.buffer_exists(buffers, expected)
  local name = expected.name
  if not name then
    return { passed = false, message = 'buffer_exists: no name provided' }
  end

  for _, buf in ipairs(buffers) do
    if expected.pattern then
      if buf.name:match(name) or buf.full_name:match(name) then
        return { passed = true }
      end
    else
      if buf.name == name or buf.full_name == name then
        return { passed = true }
      end
    end
  end
  return {
    passed = false,
    message = string.format('Buffer "%s" not found', name),
  }
end

---Check if the currently focused buffer matches the expected name.
---@param current_buf_name string current buffer's tail name
---@param expected table { name: string, pattern: boolean? }
---@return ValidationResult
function M.buffer_focused(current_buf_name, expected)
  local name = expected.name
  if not name then
    return { passed = false, message = 'buffer_focused: no name provided' }
  end

  if expected.pattern then
    if current_buf_name:match(name) then
      return { passed = true }
    end
  else
    if current_buf_name == name then
      return { passed = true }
    end
  end
  return {
    passed = false,
    message = string.format('Expected focused buffer "%s", got "%s"', name, current_buf_name),
  }
end

---Check if the number of tab pages matches expected count.
---@param tab_count integer actual tab count
---@param expected integer expected tab count
---@return ValidationResult
function M.tab_count(tab_count, expected)
  if tab_count == expected then
    return { passed = true }
  end
  return {
    passed = false,
    message = string.format('Expected %d tabs, got %d', expected, tab_count),
  }
end

---Check quickfix list content.
---@param quickfix table[] quickfix items from vim.fn.getqflist()
---@param expected table { count: integer?, min_count: integer?, pattern: string? }
---@return ValidationResult
function M.quickfix_content(quickfix, expected)
  local count = #quickfix

  if expected.count ~= nil then
    if count ~= expected.count then
      return {
        passed = false,
        message = string.format('Expected %d quickfix items, got %d', expected.count, count),
      }
    end
  end

  if expected.min_count ~= nil then
    if count < expected.min_count then
      return {
        passed = false,
        message = string.format('Expected at least %d quickfix items, got %d', expected.min_count, count),
      }
    end
  end

  if expected.pattern then
    for _, item in ipairs(quickfix) do
      local text = item.text or ''
      if text:match(expected.pattern) then
        return { passed = true }
      end
    end
    return {
      passed = false,
      message = string.format('No quickfix item matches pattern "%s"', expected.pattern),
    }
  end

  return { passed = true }
end

---Check content of a specific named buffer (not necessarily the workspace).
---@param buffers table[] buffer info from context
---@param expected table { name: string, content: string|string[] }
---@return ValidationResult
function M.multi_buffer_match(buffers, expected)
  local name = expected.name
  if not name then
    return { passed = false, message = 'multi_buffer_match: no buffer name provided' }
  end

  for _, buf in ipairs(buffers) do
    if buf.name == name or buf.full_name == name then
      return M.buffer_match(buf.lines, expected.content)
    end
  end
  return {
    passed = false,
    message = string.format('Buffer "%s" not found for content match', name),
  }
end

---Check if a specific Ex command was executed.
---@param command_log string[] logged Ex commands
---@param expected table { command: string, pattern: boolean?, count: integer? }
---@return ValidationResult
function M.command_executed(command_log, expected)
  local cmd = expected.command
  if not cmd then
    return { passed = false, message = 'command_executed: no command provided' }
  end

  local found_count = 0
  for _, logged in ipairs(command_log) do
    if expected.pattern then
      if logged:match(cmd) then
        found_count = found_count + 1
      end
    else
      if logged == cmd then
        found_count = found_count + 1
      end
    end
  end

  if expected.count then
    if found_count == expected.count then
      return { passed = true }
    end
    return {
      passed = false,
      message = string.format('Expected command "%s" %d times, found %d', cmd, expected.count, found_count),
    }
  end

  if found_count > 0 then
    return { passed = true }
  end
  return {
    passed = false,
    message = string.format('Command "%s" was not executed', cmd),
  }
end

---Check that a macro was recorded into a register.
---Validates the register is non-empty and optionally checks content pattern or min length.
---@param registers table register name -> content mapping
---@param expected table { register: string, pattern?: string, min_length?: integer }
---@return ValidationResult
function M.macro_recorded(registers, expected)
  local reg = expected.register
  if not reg then
    return { passed = false, message = 'macro_recorded: no register specified' }
  end

  local content = registers[reg]
  if content == nil or content == '' then
    return {
      passed = false,
      message = string.format('No macro recorded in register "%s"', reg),
    }
  end

  -- Check minimum length (macro must contain enough keystrokes)
  if expected.min_length and #content < expected.min_length then
    return {
      passed = false,
      message = string.format(
        'Macro in register "%s" too short (%d chars, expected at least %d)',
        reg, #content, expected.min_length
      ),
    }
  end

  -- Check pattern match on macro content
  if expected.pattern then
    if not content:match(expected.pattern) then
      return {
        passed = false,
        message = string.format('Macro in register "%s" does not match expected pattern', reg),
      }
    end
  end

  return { passed = true }
end

---Dispatch a validation check by type.
---@param check_type ValidatorType
---@param context table validation context (buffer_lines, cursor_pos, etc.)
---@param expected any expected value for the check
---@return ValidationResult
function M.validate(check_type, context, expected)
  if check_type == 'buffer_match' then
    return M.buffer_match(context.buffer_lines or {}, expected)
  elseif check_type == 'cursor_position' then
    return M.cursor_position(context.cursor_pos or { 1, 0 }, expected)
  elseif check_type == 'regex_match' then
    return M.regex_match(context.buffer_lines or {}, expected)
  elseif check_type == 'custom_fn' then
    return M.custom_fn(context, expected)
  elseif check_type == 'keystroke_sequence' then
    return M.keystroke_sequence(context.keystroke_log or {}, expected)
  elseif check_type == 'register_content' then
    return M.register_content(context.registers or {}, expected)
  elseif check_type == 'negative_check' then
    return M.negative_check(context, expected)
  elseif check_type == 'window_count' then
    return M.window_count(context.window_count or 0, expected)
  elseif check_type == 'buffer_count' then
    return M.buffer_count(context.buffers or {}, expected)
  elseif check_type == 'buffer_exists' then
    return M.buffer_exists(context.buffers or {}, expected)
  elseif check_type == 'buffer_focused' then
    return M.buffer_focused(context.current_buf_name or '', expected)
  elseif check_type == 'tab_count' then
    return M.tab_count(context.tab_count or 0, expected)
  elseif check_type == 'quickfix_content' then
    return M.quickfix_content(context.quickfix or {}, expected)
  elseif check_type == 'multi_buffer_match' then
    return M.multi_buffer_match(context.buffers or {}, expected)
  elseif check_type == 'command_executed' then
    return M.command_executed(context.command_log or {}, expected)
  elseif check_type == 'macro_recorded' then
    return M.macro_recorded(context.registers or {}, expected)
  else
    return { passed = false, message = 'Unknown validator: ' .. tostring(check_type) }
  end
end

---Remove trailing empty strings from a lines array.
---@param lines string[]
---@return string[]
function M._trim_trailing_empty(lines)
  local result = {}
  for i = 1, #lines do
    result[i] = lines[i]
  end
  while #result > 0 and result[#result] == '' do
    table.remove(result)
  end
  return result
end

return M
