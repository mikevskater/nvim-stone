-- stone/core/validators.lua
-- Single-purpose: pure validation functions for exercise completion checks.
-- Dependencies: none

local M = {}

---@alias ValidatorType 'buffer_match'|'cursor_position'|'regex_match'|'custom_fn'|'keystroke_sequence'|'register_content'|'negative_check'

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
