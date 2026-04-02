-- tests/unit/validators_spec.lua
local validators = require('stone.core.validators')

describe('validators', function()
  describe('buffer_match', function()
    it('passes when lines match exactly', function()
      local result = validators.buffer_match(
        { 'local x = 1', 'local y = 2' },
        { 'local x = 1', 'local y = 2' }
      )
      assert.is_true(result.passed)
    end)

    it('fails when lines differ', function()
      local result = validators.buffer_match(
        { 'local x = 1', 'local y = 3' },
        { 'local x = 1', 'local y = 2' }
      )
      assert.is_false(result.passed)
      assert.truthy(result.message:match('Line 2'))
    end)

    it('fails when line count differs', function()
      local result = validators.buffer_match(
        { 'line 1' },
        { 'line 1', 'line 2' }
      )
      assert.is_false(result.passed)
      assert.truthy(result.message:match('Expected 2 lines'))
    end)

    it('trims trailing empty lines', function()
      local result = validators.buffer_match(
        { 'hello', '' },
        { 'hello' }
      )
      assert.is_true(result.passed)
    end)

    it('accepts string as expected value', function()
      local result = validators.buffer_match(
        { 'hello', 'world' },
        'hello\nworld'
      )
      assert.is_true(result.passed)
    end)
  end)

  describe('cursor_position', function()
    it('passes when row matches (no col check)', function()
      local result = validators.cursor_position({ 3, 5 }, { row = 3 })
      assert.is_true(result.passed)
    end)

    it('fails when row does not match', function()
      local result = validators.cursor_position({ 2, 0 }, { row = 3 })
      assert.is_false(result.passed)
    end)

    it('passes when both row and col match', function()
      local result = validators.cursor_position({ 3, 5 }, { row = 3, col = 5 })
      assert.is_true(result.passed)
    end)

    it('fails when col does not match', function()
      local result = validators.cursor_position({ 3, 4 }, { row = 3, col = 5 })
      assert.is_false(result.passed)
    end)
  end)

  describe('regex_match', function()
    it('passes when any line matches the pattern', function()
      local result = validators.regex_match(
        { 'local x = 1', 'local y = 2' },
        { pattern = 'y = %d' }
      )
      assert.is_true(result.passed)
    end)

    it('fails when no line matches', function()
      local result = validators.regex_match(
        { 'local x = 1' },
        { pattern = 'z = %d' }
      )
      assert.is_false(result.passed)
    end)

    it('checks specific line when line is given', function()
      local result = validators.regex_match(
        { 'local x = 1', 'local y = 2' },
        { pattern = 'x = %d', line = 2 }
      )
      assert.is_false(result.passed)
    end)

    it('passes on specific line match', function()
      local result = validators.regex_match(
        { 'local x = 1', 'local y = 2' },
        { pattern = 'y = %d', line = 2 }
      )
      assert.is_true(result.passed)
    end)
  end)

  describe('custom_fn', function()
    it('passes when function returns true', function()
      local result = validators.custom_fn(
        { buffer_lines = { 'hello' } },
        { fn = function(ctx) return true end }
      )
      assert.is_true(result.passed)
    end)

    it('fails when function returns false', function()
      local result = validators.custom_fn(
        { buffer_lines = { 'hello' } },
        { fn = function(ctx) return false end }
      )
      assert.is_false(result.passed)
    end)

    it('accepts ValidationResult table return', function()
      local result = validators.custom_fn(
        {},
        { fn = function() return { passed = true } end }
      )
      assert.is_true(result.passed)
    end)

    it('handles errors gracefully', function()
      local result = validators.custom_fn(
        {},
        { fn = function() error('boom') end }
      )
      assert.is_false(result.passed)
      assert.truthy(result.message:match('boom'))
    end)
  end)

  describe('validate dispatch', function()
    it('dispatches buffer_match', function()
      local result = validators.validate(
        'buffer_match',
        { buffer_lines = { 'hello' } },
        { 'hello' }
      )
      assert.is_true(result.passed)
    end)

    it('dispatches cursor_position', function()
      local result = validators.validate(
        'cursor_position',
        { cursor_pos = { 5, 0 } },
        { row = 5 }
      )
      assert.is_true(result.passed)
    end)

    it('dispatches regex_match', function()
      local result = validators.validate(
        'regex_match',
        { buffer_lines = { 'foo bar' } },
        { pattern = 'bar' }
      )
      assert.is_true(result.passed)
    end)

    it('dispatches custom_fn', function()
      local result = validators.validate(
        'custom_fn',
        {},
        { fn = function() return true end }
      )
      assert.is_true(result.passed)
    end)

    it('returns error for unknown type', function()
      local result = validators.validate('nonexistent', {}, {})
      assert.is_false(result.passed)
      assert.truthy(result.message:match('Unknown'))
    end)
  end)
end)
