-- stone/data/belts/yellow/lesson_14.lua
-- Lesson 2.14: Real Scenario: Reorder & Clean Code (Capstone) — dd p >> << J .

return {
  id = '2.14',
  belt = 2,
  lesson = 14,
  title = 'Real Scenario: Reorder & Clean Code',
  belt_name = 'yellow',
  estimated_minutes = 5,
  concepts = { 'move-lines', 'reorder-code', 'clean-whitespace', 'capstone' },

  intro = {
    text = 'This capstone lesson puts together everything you have learned in the Yellow Belt. '
      .. 'Real code often needs cleanup: lines are in the wrong order, indentation is off, or '
      .. 'someone split a statement across too many lines. You will use `dd` + `p` to move lines, '
      .. '`>>` and `<<` to fix indentation, and `J` to join lines. The `.` command repeats any of '
      .. 'these, making multi-line fixes fast. Think of this as a real code review where you fix '
      .. 'style and structure issues.',
    key_takeaways = {
      '`dd` cuts a line, `p` pastes it below the cursor — together they move lines',
      '`>>` indents a line, `<<` dedents it; `.` repeats on the next line',
      '`J` joins the next line onto the current one with a space',
      'Combine these freely to clean up messy code',
    },
  },

  exercises = {
    {
      instruction = 'The `return` statement on line 3 is misplaced — it should be the last statement '
        .. 'in the function (after line 5). Move your cursor to line 3, use `dd` to cut it, '
        .. 'move to line 5, and press `p` to paste it below.',
      initial_content = {
        'function calculate_tax(income, rate)',
        '  local deductions = get_deductions(income)',
        '  return (income - deductions) * rate',
        '  local adjusted = income - deductions',
        '  local tax = adjusted * rate',
        'end',
      },
      initial_cursor = { 3, 0 },
      par = 5,
      hints = {
        'Press `dd` to delete (cut) line 3. The cursor lands on what was line 4.',
        'Move down to the line with `local tax = ...` (now line 4) and press `p`.',
        'Optimal: `dd` to cut, `j` to move down one line, `p` to paste below. (5 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'function calculate_tax(income, rate)',
          '  local deductions = get_deductions(income)',
          '  local adjusted = income - deductions',
          '  local tax = adjusted * rate',
          '  return (income - deductions) * rate',
          'end',
        } },
      },
      filetype = 'lua',
    },
    {
      instruction = 'The body of this function is not indented. Your cursor is on line 2. '
        .. 'Use `>>` to indent line 2, then press `j.` to move down and repeat for each of '
        .. 'the next 3 lines (lines 3-5).',
      initial_content = {
        'def process_batch(items):',
        'validated = []',
        'for item in items:',
        'if item.is_valid():',
        'validated.append(item)',
        '    return validated',
      },
      initial_cursor = { 2, 0 },
      par = 10,
      hints = {
        'Press `>>` to indent line 2 by one level.',
        'Press `j` to move to line 3, then `.` to repeat the indent.',
        'Continue `j.` for lines 4 and 5. The return on line 6 is already indented.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'def process_batch(items):',
          '    validated = []',
          '    for item in items:',
          '    if item.is_valid():',
          '    validated.append(item)',
          '    return validated',
        } },
      },
      filetype = 'python',
    },
    {
      instruction = 'This function call was awkwardly split across multiple lines. Use `J` to join '
        .. 'lines together. Your cursor is on line 2. Press `J` three times (or `J` then `..`) '
        .. 'to merge lines 2-5 into a single line.',
      initial_content = {
        'local config = {',
        '  timeout',
        '  =',
        '  5000,',
        '  retries = 3,',
        '  verbose = false,',
        '}',
      },
      initial_cursor = { 2, 0 },
      par = 4,
      hints = {
        'Press `J` to join line 3 onto line 2. The two lines merge with a space.',
        'Press `.` (or `J` again) to join the next line as well.',
        'One more `.` merges the fourth fragment. The result is `  timeout = 5000,`.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local config = {',
          '  timeout = 5000, retries = 3,',
          '  verbose = false,',
          '}',
        } },
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { 'dd', 'p', '>>', '<<', 'J', '.' },
  xp_base = 150,

  summary = {
    text = 'Congratulations — you have completed the Yellow Belt! You can now delete, change, and '
      .. 'yank with precision using operators and motions. You can search, repeat changes with `.`, '
      .. 'and clean up real code efficiently. These are the building blocks that make Vim editors '
      .. 'fast. The Orange Belt will introduce visual mode, registers, macros, and more.',
    key_takeaways = {
      '`dd` + `p` moves lines; `>>` / `<<` fixes indentation; `J` joins lines',
      'The `.` command is your best friend for repeating any of these operations',
      'Vim editing is composable: small commands combine into powerful workflows',
    },
    next_lesson = nil,
  },
}
