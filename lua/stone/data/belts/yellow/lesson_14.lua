-- stone/data/belts/yellow/lesson_14.lua
-- Lesson 2.14: Real Scenario: Reorder & Clean Code (Capstone) — dd p >> << J .

local C = {
  lua_reorder = {
    'function calculate_tax(income, rate)',
    '  local deductions = get_deductions(income)',
    '  return (income - deductions) * rate',
    '  local adjusted = income - deductions',
    '  local tax = adjusted * rate',
    'end',
  },
  py_indent = {
    'def process_batch(items):',
    'validated = []',
    'for item in items:',
    'if item.is_valid():',
    'validated.append(item)',
    '    return validated',
  },
  lua_join = {
    'local config = {',
    '  timeout',
    '  =',
    '  5000,',
    '  retries = 3,',
    '  verbose = false,',
    '}',
  },
  js_cleanup = {
    'function fetchUser(id) {',
    '  console.log("DEBUG: fetching", id);',
    '  const user = db.find(id);',
    '  console.log("DEBUG: found", user);',
    '  console.log("DEBUG: returning");',
    '  return user;',
    '}',
  },
  lua_swap = {
    'function init()',
    '  start_server()',
    '  load_config()',
    '  setup_logger()',
    '  connect_db()',
    'end',
  },
  py_full = {
    'def handle_request(req):',
    '    tmp = parse(req.body)',
    '    print("DEBUG:", tmp)',
    'validate(tmp)',
    '    result = transform(tmp)',
    '    print("DEBUG:", result)',
    '    return',
    '    result',
  },
}

return {
  id = '2.14',
  belt = 2,
  lesson = 14,
  title = 'Real Scenario: Reorder & Clean Code',
  belt_name = 'yellow',
  estimated_minutes = 6,
  concepts = { 'move-lines', 'reorder-code', 'clean-whitespace', 'capstone' },

  intro = {
    text = 'This capstone lesson puts together everything you have learned in the Yellow Belt. '
      .. 'Real code often needs cleanup: lines are in the wrong order, indentation is off, or '
      .. 'someone split a statement across too many lines. You will use `dd` + `p` to move lines, '
      .. '`>>` and `<<` to fix indentation, and `J` to join lines. The `.` command repeats any of '
      .. 'these, making multi-line fixes fast.',
    key_takeaways = {
      '`dd` cuts a line, `p` pastes it below the cursor — together they move lines',
      '`>>` indents, `<<` dedents; `.` repeats on the next line',
      '`J` joins the next line onto the current one with a space',
      'Combine these freely to clean up messy code',
    },
  },

  exercises = {
    -- 1. dd + p — reorder lines
    {
      instruction = 'The `return` statement on line 3 is misplaced — it should be after line 5. '
        .. 'Use `dd` to cut it, move to line 4 (the new `local tax` line), and press `p`.',
      initial_content = C.lua_reorder,
      initial_cursor = { 3, 0 },
      par = 5,
      hints = {
        '`dd` cuts line 3. The cursor lands on what was line 4.',
        'Move down to the `local tax` line and press `p` to paste below it.',
        'Optimal: `ddjp`',
      },
      checkpoints = {
        { validation = {
          { type = 'buffer_match', expected = {
            'function calculate_tax(income, rate)',
            '  local deductions = get_deductions(income)',
            '  local adjusted = income - deductions',
            '  local tax = adjusted * rate',
            'end',
          } },
        } },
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
      expected_keystrokes = {
        {'d'}, {'d'},
        {'j'},
        {'p'},
      },
      filetype = 'lua',
    },
    -- 2. >> + j. — fix indentation
    {
      instruction = 'Lines 2-5 are not indented. Use `>>` on line 2, then `j.` to repeat on each subsequent line.',
      initial_content = C.py_indent,
      initial_cursor = { 2, 0 },
      par = 10,
      hints = {
        '`>>` indents line 2 by one level.',
        'Press `j` then `.` to move down and repeat the indent.',
        'Continue `j.` for each remaining unindented line (lines 3-5).',
      },
      checkpoints = {
        { validation = {
          { type = 'buffer_match', expected = {
            'def process_batch(items):',
            '    validated = []',
            'for item in items:',
            'if item.is_valid():',
            'validated.append(item)',
            '    return validated',
          } },
        } },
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
      expected_keystrokes = {
        {'shift','.'}, {'shift','.'},
        {'j'}, {'.'},
        {'j'}, {'.'},
        {'j'}, {'.'},
      },
      filetype = 'python',
    },
    -- 3. J + . — join split statement
    {
      instruction = 'The assignment is split across 3 lines (lines 2-4). Use `J` then `.` to merge them into one line.',
      initial_content = C.lua_join,
      initial_cursor = { 2, 0 },
      par = 3,
      hints = {
        '`J` joins line 3 onto line 2, producing `  timeout =`.',
        'Press `.` once more to join the fragment holding `5000,` — two joins total.',
        'Optimal: `J.`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local config = {',
          '  timeout = 5000,',
          '  retries = 3,',
          '  verbose = false,',
          '}',
        } },
      },
      expected_keystrokes = {
        {'shift','j'}, {'.'},
      },
      filetype = 'lua',
    },
    -- 4. dd + . — delete multiple debug lines
    {
      instruction = 'Delete all three debug log lines (lines 2, 4, 5). Use `dd` on line 2, '
        .. 'then navigate to each remaining debug line and press `.`.',
      initial_content = C.js_cleanup,
      initial_cursor = { 2, 0 },
      par = 5,
      hints = {
        '`dd` deletes line 2. After deletion, the `const user` line is now line 2.',
        'Press `j` once to reach the next debug line, then `.` to delete it. The next debug line now sits where you are — `.` again deletes it without needing another `j`.',
        'Optimal: `ddj..` (the second `.` repeats `dd` on the current line without moving).',
      },
      checkpoints = {
        { validation = {
          { type = 'buffer_match', expected = {
            'function fetchUser(id) {',
            '  const user = db.find(id);',
            '  console.log("DEBUG: found", user);',
            '  console.log("DEBUG: returning");',
            '  return user;',
            '}',
          } },
        } },
      },
      validation = {
        { type = 'buffer_match', expected = {
          'function fetchUser(id) {',
          '  const user = db.find(id);',
          '  return user;',
          '}',
        } },
      },
      expected_keystrokes = {
        {'d'}, {'d'},
        {'j'},
        {'.'}, {'.'},
      },
      filetype = 'javascript',
    },
    -- 5. dd + p — swap two lines
    {
      instruction = 'The initialization order is wrong: `load_config` (line 3) should come before `start_server` (line 2). '
        .. 'Use `dd` on line 3 to cut it, then move up and `P` to paste above line 2.',
      initial_content = C.lua_swap,
      initial_cursor = { 3, 0 },
      par = 4,
      hints = {
        '`dd` cuts line 3 ("load_config"). Cursor lands on line 3 ("setup_logger").',
        'Move up with `kk` to line 1, then `p` to paste below (now line 2).',
        'Optimal: `ddkkp` or `ddkP`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'function init()',
          '  load_config()',
          '  start_server()',
          '  setup_logger()',
          '  connect_db()',
          'end',
        } },
      },
      expected_keystrokes = {
        {'d'}, {'d'},
        {'k'}, {'k'},
        {'p'},
      },
      filetype = 'lua',
    },
    -- 6. Full cleanup — delete + indent + join (capstone combo)
    {
      instruction = 'Clean up this messy function: '
        .. '(1) Delete the debug print on line 3 with `dd`. '
        .. '(2) Indent the unindented `validate` line with `>>`. '
        .. '(3) Delete the second debug print. '
        .. '(4) Join the split `return` statement on the last two lines with `J`.',
      initial_content = C.py_full,
      initial_cursor = { 3, 0 },
      par = 9,
      hints = {
        'Step 1: `dd` deletes line 3 (debug print). Line 4 (`validate`) shifts up to line 3.',
        'Step 2: `>>` indents the `validate` line. Then `jj` to reach the next debug print, `dd` to delete it.',
        'Step 3: Now the last two lines are `return` and `result` — press `J` to join them.',
        'Optimal: `dd>>jjddJ`',
      },
      checkpoints = {
        -- After deleting first debug print
        { validation = {
          { type = 'buffer_match', expected = {
            'def handle_request(req):',
            '    tmp = parse(req.body)',
            'validate(tmp)',
            '    result = transform(tmp)',
            '    print("DEBUG:", result)',
            '    return',
            '    result',
          } },
        } },
        -- After indenting validate line
        { validation = {
          { type = 'buffer_match', expected = {
            'def handle_request(req):',
            '    tmp = parse(req.body)',
            '    validate(tmp)',
            '    result = transform(tmp)',
            '    print("DEBUG:", result)',
            '    return',
            '    result',
          } },
        } },
        -- After deleting second debug print
        { validation = {
          { type = 'buffer_match', expected = {
            'def handle_request(req):',
            '    tmp = parse(req.body)',
            '    validate(tmp)',
            '    result = transform(tmp)',
            '    return',
            '    result',
          } },
        } },
      },
      validation = {
        { type = 'buffer_match', expected = {
          'def handle_request(req):',
          '    tmp = parse(req.body)',
          '    validate(tmp)',
          '    result = transform(tmp)',
          '    return result',
        } },
      },
      expected_keystrokes = {
        {'d'}, {'d'},
        {'shift','.'}, {'shift','.'},
        {'j'}, {'j'},
        {'d'}, {'d'},
        {'shift','j'},
      },
      filetype = 'python',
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
