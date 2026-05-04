-- stone/data/belts/yellow/lesson_06.lua
-- Lesson 2.6: The Dot Command — .

local C = {
  js_var = {
    'var name = "Alice";',
    'var age = 30;',
    'var active = true;',
  },
  js_semicolons = {
    'const host = "localhost"',
    'const port = 3000',
    'const debug = false',
    'const timeout = 5000',
  },
  lua_debug = {
    'function setup(config)',
    '  -- TODO: remove this debug line',
    '  local name = config.name',
    '  -- TODO: remove this debug line',
    '  local level = config.level',
    '  -- TODO: remove this debug line',
    '  return { name = name, level = level }',
    'end',
  },
  lua_params = {
    'function greet(name, title, greeting)',
    '  return greeting .. " " .. title .. " " .. name',
    'end',
  },
  py_lines = {
    'print("starting")',
    'print("loading")',
    'print("ready")',
  },
  lua_rename = {
    'local data = get_input()',
    'local data_copy = clone(data)',
    'process(data_copy)',
    'save(data)',
  },
  js_prefix = {
    'get_user_by_id(id)',
    'get_user_by_name(name)',
    'get_user_by_email(email)',
  },
}

return {
  id = '2.6',
  belt = 2,
  lesson = 6,
  title = 'The Dot Command',
  belt_name = 'yellow',
  estimated_minutes = 5,
  concepts = { 'dot-repeat', 'dot-command' },

  intro = {
    text = 'The dot command (`.`) is the single most powerful key in Vim. '
      .. 'It repeats your last change — whatever you did between entering and leaving Insert mode, '
      .. 'or any Normal-mode command that modifies text. The trick is to structure your edits so '
      .. 'that `.` does exactly what you need next. Master this and your editing speed doubles.',
    key_takeaways = {
      '`.` repeats the last change',
      'A "change" is anything from entering Insert mode to leaving it, or a single Normal-mode edit',
      'Structure edits to be dot-repeatable for maximum efficiency',
    },
  },

  exercises = {
    -- 1. cw + dot (simple)
    {
      instruction = 'Change all `var` to `let`. Your cursor is on line 1. '
        .. 'Use `cw` to change the first `var` to `let`, then `j0.` to repeat on each line.',
      initial_content = C.js_var,
      initial_cursor = { 1, 0 },
      par = 10,
      hints = {
        '`cw` deletes "var" and enters Insert mode. Type "let" then Escape.',
        'Move down with `j`, go to start with `0`, then `.` repeats the cw change.',
        'Optimal: `cwlet<Esc>j0.j0.`',
      },
      checkpoints = {
        { validation = {
          { type = 'buffer_match', expected = {
            'let name = "Alice";',
            'var age = 30;',
            'var active = true;',
          } },
        } },
      },
      validation = {
        { type = 'buffer_match', expected = {
          'let name = "Alice";',
          'let age = 30;',
          'let active = true;',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'w'},
        {'l'}, {'e'}, {'t'},
        {'escape'},
        {'j'}, {'0'}, {'.'},
        {'j'}, {'0'}, {'.'},
      },
      filetype = 'javascript',
    },
    -- 2. A; + dot
    {
      instruction = 'Each line is missing a semicolon. Use `A;` to append one to line 1, '
        .. 'then `j.` to repeat on each subsequent line.',
      initial_content = C.js_semicolons,
      initial_cursor = { 1, 0 },
      par = 9,
      hints = {
        '`A` moves to end of line and enters Insert mode. Type `;` then Escape.',
        'Press `j` to move down, then `.` to repeat the append.',
        'Optimal: `A;<Esc>j.j.j.`',
      },
      checkpoints = {
        { validation = {
          { type = 'buffer_match', expected = {
            'const host = "localhost";',
            'const port = 3000',
            'const debug = false',
            'const timeout = 5000',
          } },
        } },
      },
      validation = {
        { type = 'buffer_match', expected = {
          'const host = "localhost";',
          'const port = 3000;',
          'const debug = false;',
          'const timeout = 5000;',
        } },
      },
      expected_keystrokes = {
        {'shift','a'}, {';'}, {'escape'},
        {'j'}, {'.'},
        {'j'}, {'.'},
        {'j'}, {'.'},
      },
      filetype = 'javascript',
    },
    -- 3. dd + dot
    {
      instruction = 'Delete the three TODO comment lines (lines 2, 4, 6). Use `dd` on the first, '
        .. 'then navigate to each remaining comment and press `.`.',
      initial_content = C.lua_debug,
      initial_cursor = { 2, 0 },
      par = 5,
      hints = {
        '`dd` deletes line 2. The old line 4 (now line 3) is the next comment.',
        'Move down with `j` to the next comment, then `.` to delete it.',
        'Optimal: `ddj.j.`',
      },
      checkpoints = {
        { validation = {
          { type = 'buffer_match', expected = {
            'function setup(config)',
            '  local name = config.name',
            '  -- TODO: remove this debug line',
            '  local level = config.level',
            '  -- TODO: remove this debug line',
            '  return { name = name, level = level }',
            'end',
          } },
        } },
      },
      validation = {
        { type = 'buffer_match', expected = {
          'function setup(config)',
          '  local name = config.name',
          '  local level = config.level',
          '  return { name = name, level = level }',
          'end',
        } },
      },
      expected_keystrokes = {
        {'d'}, {'d'},
        {'j'}, {'.'},
        {'j'}, {'.'},
      },
      filetype = 'lua',
    },
    -- 4. I// + dot — comment out lines
    {
      instruction = 'Comment out all three lines by prepending "// ". Your cursor is on line 1. '
        .. 'Use `I// ` to insert at the start, Escape, then `j.` to repeat on each line.',
      initial_content = C.py_lines,
      initial_cursor = { 1, 0 },
      par = 8,
      hints = {
        '`I` enters Insert mode at the beginning of the line. Type "// " then Escape.',
        'Press `j` to move down, then `.` to repeat the insertion.',
        'Optimal: `I// <Esc>j.j.`',
      },
      checkpoints = {
        { validation = {
          { type = 'buffer_match', expected = {
            '// print("starting")',
            'print("loading")',
            'print("ready")',
          } },
        } },
      },
      validation = {
        { type = 'buffer_match', expected = {
          '// print("starting")',
          '// print("loading")',
          '// print("ready")',
        } },
      },
      expected_keystrokes = {
        {'shift','i'},
        {'/'}, {'/'}, {'space'},
        {'escape'},
        {'j'}, {'.'},
        {'j'}, {'.'},
      },
      filetype = 'python',
    },
    -- 5. cw rename + dot
    {
      instruction = 'Rename "data" to "input" on lines 1 and 4. Your cursor is on "data" at line 1, col 6. '
        .. 'Use `cw` to change it, then navigate to "data" on line 4 and press `.`.',
      initial_content = C.lua_rename,
      -- 'local data = get_input()'
      --  d(6)
      initial_cursor = { 1, 6 },
      par = 12,
      hints = {
        '`cw` changes "data" to "input". Type "input" then Escape.',
        'Move down with `3j` to line 4, then `0` to go to col 0, then `fd` to find the "d" of "data".',
        'Press `.` to repeat the `cw` change on this occurrence.',
        'Optimal: `cwinput<Esc>3j0fd.`',
      },
      checkpoints = {
        { validation = {
          { type = 'buffer_match', expected = {
            'local input = get_input()',
            'local data_copy = clone(data)',
            'process(data_copy)',
            'save(data)',
          } },
        } },
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local input = get_input()',
          'local data_copy = clone(data)',
          'process(data_copy)',
          'save(input)',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'w'},
        {'i'}, {'n'}, {'p'}, {'u'}, {'t'},
        {'escape'},
        {'3'}, {'j'},
        {'0'},
        {'f'}, {'d'},
        {'.'},
      },
      filetype = 'lua',
    },
    -- 6. ea: string + dot — type annotation
    {
      instruction = 'Add type annotations to each parameter. Use `ea: string` on "name", '
        .. 'then move to each subsequent parameter and press `.`.',
      initial_content = C.lua_params,
      -- 'function greet(name, title, greeting)'
      --  n(15)
      initial_cursor = { 1, 15 },
      par = 14,
      hints = {
        '`e` moves to end of "name", then `a` enters Insert mode after it. Type ": string" then Escape.',
        'Use `W` to jump to the start of the next WORD ("title,"), then `e` to reach its end, then `.` repeats the annotation.',
        'Optimal: `ea: string<Esc>We.We.`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'function greet(name: string, title: string, greeting: string)',
          '  return greeting .. " " .. title .. " " .. name',
          'end',
        } },
      },
      expected_keystrokes = {
        {'e'}, {'a'},
        {'shift',';'}, {'space'},
        {'s'}, {'t'}, {'r'}, {'i'}, {'n'}, {'g'},
        {'escape'},
        {'shift','w'}, {'e'}, {'.'},
        {'shift','w'}, {'e'}, {'.'},
      },
      filetype = 'lua',
    },
    -- 7. df_ + dot
    {
      instruction = 'Remove the "get_" prefix from all three function names. Your cursor is on the "g" of '
        .. '"get_user_by_id" on line 1. Use `df_` to delete through the first underscore, then `.` on each remaining line.',
      initial_content = C.js_prefix,
      initial_cursor = { 1, 0 },
      par = 7,
      hints = {
        'Underscores are word characters in Vim, so `dw` would delete the entire identifier.',
        '`df_` deletes from the cursor forward to and including the first underscore — just "get_".',
        'Press `j` then `.` to repeat the deletion on each remaining line.',
        'Optimal: `df_j.j.`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'user_by_id(id)',
          'user_by_name(name)',
          'user_by_email(email)',
        } },
      },
      expected_keystrokes = {
        {'d'}, {'f'}, {'shift','-'},
        {'j'}, {'.'},
        {'j'}, {'.'},
      },
      filetype = 'javascript',
    },
  },

  keys_introduced = { '.' },
  xp_base = 100,

  summary = {
    text = 'The dot command repeats your last change with a single keystroke. '
      .. 'The key insight is to craft your initial edit so that `.` does the right thing. '
      .. 'Use `cw`, `A`, `dd`, and other composable commands — then repeat with `.`.',
    key_takeaways = {
      '`.` repeats the last change — structure edits to exploit this',
      'Combine with motions like `j`, `n`, or `w` to move-then-repeat',
    },
    next_lesson = '2.7',
  },
}
