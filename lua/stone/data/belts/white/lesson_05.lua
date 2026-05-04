-- stone/data/belts/white/lesson_05.lua
-- Lesson 1.5: Deleting Things — x X dd D

local C = {
  lua_fn = {
    'function validate(input)',
    '  if input == nil then',
    '    print("DEBUG: checking input")',
    '    return false',
    '  end',
    '  return true',
    'end',
  },
  typos = {
    'heello world',
    'proogramming is fun',
    'learrning Vim rocks',
  },
  user_data = {
    'name: John Doe',
    'email: john@example.com',
    'phone: 555-1234',
    'notes: REDACTED CONTENT HERE',
  },
  config = {
    'timeout = 5000',
    'retries = 3',
    'debug = true  -- REMOVE THIS',
    'verbose = false',
  },
}

return {
  id = '1.5',
  belt = 1,
  lesson = 5,
  title = 'Deleting Things',
  belt_name = 'white',
  estimated_minutes = 4,
  concepts = { 'delete-char', 'delete-char-before', 'delete-line', 'delete-to-eol' },

  intro = {
    text = 'Vim gives you several ways to delete text without leaving Normal mode. '
      .. '`x` deletes the character under the cursor, `X` deletes the character before it. '
      .. '`dd` deletes the entire current line, and `D` deletes from the cursor to the end of the line. '
      .. 'Deleted text is saved in a register — you can paste it later with `p`.',
    key_takeaways = {
      '`x` deletes the character under the cursor',
      '`X` deletes the character before the cursor',
      '`dd` deletes the entire line',
      '`D` deletes from cursor to end of line',
    },
  },

  exercises = {
    -- Exercise 1: Delete extra 'e' in 'heello'
    -- 'heello world' — extra 'e' is at col 1. From col 0: l x = 2
    {
      instruction = 'Delete the extra "e" in "heello". Your cursor starts at column 0. '
        .. 'Move to the duplicate letter and use `x` to remove it.',
      initial_content = { C.typos[1] },
      initial_cursor = { 1, 0 },
      par = 2,
      hints = {
        'The extra "e" is the second character — move right to reach it.',
        'Press `l` to move right, then `x` to delete.',
        'Optimal: `lx`',
      },
      validation = {
        { type = 'buffer_match', expected = { 'hello world' } },
      },
      expected_keystrokes = {
        {'l'}, {'x'},
      },
      filetype = 'text',
    },
    -- Exercise 2: Delete extra 'o' in 'proogramming'
    -- p(0)r(1)o(2)o(3)g(4)... extra 'o' at col 2. From col 0: ll x = 3
    {
      instruction = 'Delete the extra "o" in "proogramming". Your cursor starts on "p".',
      initial_content = { C.typos[2] },
      initial_cursor = { 1, 0 },
      par = 3,
      hints = {
        'Move right twice to reach the first "o" at column 2.',
        'Press `x` to delete the character under the cursor.',
        'Optimal: `llx`',
      },
      validation = {
        { type = 'buffer_match', expected = { 'programming is fun' } },
      },
      expected_keystrokes = {
        {'l'}, {'l'}, {'x'},
      },
      filetype = 'text',
    },
    -- Exercise 3: Delete extra 'r' in 'learrning'
    -- l(0)e(1)a(2)r(3)r(4)n(5)... extra 'r' at col 3. From col 0: lll x = 4 keystrokes
    {
      instruction = 'Delete the extra "r" in "learrning". Your cursor starts at column 0.',
      initial_content = { C.typos[3] },
      initial_cursor = { 1, 0 },
      par = 4,
      hints = {
        'Move right three times to reach the first "r" at column 3.',
        'Use `x` to remove the duplicate letter.',
        'Optimal: `lllx`',
      },
      validation = {
        { type = 'buffer_match', expected = { 'learning Vim rocks' } },
      },
      expected_keystrokes = {
        {'l'}, {'l'}, {'l'}, {'x'},
      },
      filetype = 'text',
    },
    -- Exercise 4: Delete the DEBUG line (line 3) with dd
    -- Cursor already on line 3. dd = 2 keystrokes
    {
      instruction = 'Delete the DEBUG print statement on line 3 using `dd`. '
        .. 'Your cursor is already on that line.',
      initial_content = C.lua_fn,
      initial_cursor = { 3, 0 },
      par = 2,
      hints = {
        'Make sure your cursor is on line 3 (the print statement).',
        'Press `dd` to delete the entire line.',
        'Optimal: `dd`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'function validate(input)',
          '  if input == nil then',
          '    return false',
          '  end',
          '  return true',
          'end',
        } },
      },
      expected_keystrokes = {
        {'d'}, {'d'},
      },
      filetype = 'lua',
    },
    -- Exercise 5: Use X to delete the character before cursor
    -- Content: 'ab = 1', cursor on 'b' at col 1. X = 1 keystroke
    {
      instruction = 'Use `X` to delete the character BEFORE the cursor. '
        .. 'Your cursor is on "b" in "ab = 1". Delete the "a".',
      initial_content = { 'ab = 1' },
      initial_cursor = { 1, 1 },
      par = 1,
      hints = {
        '`X` (capital X) deletes the character to the left of the cursor.',
        'Unlike `x` which deletes under the cursor, `X` deletes before it.',
        'Optimal: `X`',
      },
      validation = {
        { type = 'buffer_match', expected = { 'b = 1' } },
      },
      expected_keystrokes = {
        {'shift','x'},
      },
      filetype = 'text',
    },
    -- Exercise 6: Delete after 'name:' using D
    -- 'name: John Doe' — cursor at col 5 (space before 'John'). D = 1 keystroke
    {
      instruction = 'Delete everything after "name:" on line 1 using `D`. '
        .. 'Your cursor is on the space before "John".',
      initial_content = C.user_data,
      initial_cursor = { 1, 5 },
      par = 1,
      hints = {
        '`D` deletes from the cursor position to the end of the line.',
        'The cursor is already positioned — just press `D`.',
        'Optimal: `D`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'name:',
          'email: john@example.com',
          'phone: 555-1234',
          'notes: REDACTED CONTENT HERE',
        } },
      },
      expected_keystrokes = {
        {'shift','d'},
      },
      filetype = 'text',
    },
    -- Exercise 7: Delete comment at end of line 3 using D
    -- 'debug = true  -- REMOVE THIS'
    -- d(0)e(1)b(2)u(3)g(4) (5)=(6) (7)t(8)r(9)u(10)e(11) (12) (13)-(14)-(15)
    -- Cursor at col 14 (first '-'). D = 1 keystroke
    {
      instruction = 'Delete the comment at the end of line 3 using `D`. '
        .. 'Your cursor is on the first "-" of "-- REMOVE THIS".',
      initial_content = C.config,
      initial_cursor = { 3, 14 },
      par = 1,
      hints = {
        '`D` deletes everything from the cursor to end of line.',
        'The cursor is already on the start of the comment.',
        'Optimal: `D`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'timeout = 5000',
          'retries = 3',
          'debug = true  ',
          'verbose = false',
        } },
      },
      expected_keystrokes = {
        {'shift','d'},
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { 'x', 'X', 'dd', 'D' },
  xp_base = 100,

  summary = {
    text = 'You now have four ways to delete text without leaving Normal mode. '
      .. '`x` and `X` handle single characters, `dd` removes entire lines, '
      .. 'and `D` clears from the cursor to the end of the line. '
      .. 'All deleted text goes into a register — you will learn to paste it later.',
    key_takeaways = {
      '`x` deletes under cursor, `X` deletes before cursor',
      '`dd` deletes the whole line',
      '`D` deletes from cursor to end of line',
    },
    next_lesson = '1.6',
  },
}
