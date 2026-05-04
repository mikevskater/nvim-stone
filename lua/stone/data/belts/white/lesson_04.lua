-- stone/data/belts/white/lesson_04.lua
-- Lesson 1.4: Inserting Text Everywhere — i a o O I A

local C = {
  js_vars = {
    'let name = "Alice"',
    'let age = 30',
    'let city = "Portland"',
  },
  lua_fn = {
    'function greet(name)',
    '  local msg = "Hello, "',
    '  return msg .. name',
    'end',
  },
  python_imports = {
    'import os',
    'import sys',
    'import json',
  },
  html_list = {
    '<ul>',
    '  <li>First item</li>',
    '  <li>Second item</li>',
    '</ul>',
  },
}

return {
  id = '1.4',
  belt = 1,
  lesson = 4,
  title = 'Inserting Text Everywhere',
  belt_name = 'white',
  estimated_minutes = 5,
  concepts = { 'insert-before', 'insert-after', 'open-line', 'insert-bol', 'insert-eol' },

  intro = {
    text = 'You already know `i` enters Insert mode before the cursor. But Vim offers six ways '
      .. 'to start inserting: `i` inserts before the cursor, `a` inserts after the cursor, '
      .. '`o` opens a new line below, `O` opens a new line above, '
      .. '`I` inserts at the first non-blank character of the line, '
      .. 'and `A` appends at the end of the line. '
      .. 'Choosing the right entry point saves you from unnecessary cursor movement.',
    key_takeaways = {
      '`i` insert before cursor, `a` insert after cursor',
      '`o` open line below, `O` open line above',
      '`I` insert at start of line, `A` append at end of line',
      'Pick the one that puts your cursor closest to where you need to type',
    },
  },

  exercises = {
    -- Exercise 1: Append semicolon to line 1 only
    -- Keystrokes: A ; <Esc> = 3
    {
      instruction = 'Use `A` to append a semicolon at the end of line 1. '
        .. '`A` moves the cursor to the end of the line and enters Insert mode.',
      initial_content = C.js_vars,
      initial_cursor = { 1, 0 },
      par = 3,
      hints = {
        'Press `A` to jump to the end of line 1 and enter Insert mode.',
        'Type `;` then press `Esc` to return to Normal mode.',
        'Optimal: `A;<Esc>`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'let name = "Alice";',
          'let age = 30',
          'let city = "Portland"',
        } },
      },
      expected_keystrokes = {
        {'shift','a'}, {';'}, {'escape'},
      },
      filetype = 'javascript',
    },
    -- Exercise 2: Append semicolons to all three lines
    -- Line 1: A ; Esc = 3, then j = 1, Line 2: A ; Esc = 3, then j = 1, Line 3: A ; Esc = 3
    -- Total: 3 + 1 + 3 + 1 + 3 = 11
    {
      instruction = 'Use `A` to append a semicolon to ALL three lines. '
        .. 'After each semicolon, press `Esc`, then `j` to move down, and repeat.',
      initial_content = C.js_vars,
      initial_cursor = { 1, 0 },
      par = 11,
      hints = {
        'The pattern is: `A` to append, type `;`, press `Esc`, press `j` to go down.',
        'Repeat for each line. The last line does not need a `j` after it.',
        'Optimal: `A;<Esc>jA;<Esc>jA;<Esc>`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'let name = "Alice";',
          'let age = 30;',
          'let city = "Portland";',
        } },
      },
      expected_keystrokes = {
        {'shift','a'}, {';'}, {'escape'},
        {'j'},
        {'shift','a'}, {';'}, {'escape'},
        {'j'},
        {'shift','a'}, {';'}, {'escape'},
      },
      filetype = 'javascript',
    },
    -- Exercise 3: Open line below and type return statement
    -- Content: first 2 lines of lua_fn + 'end'
    -- Keystrokes: o + "  return msg .. name" (20 chars) + Esc = 22
    {
      instruction = 'Use `o` to open a new line below line 2 and type "  return msg .. name" '
        .. '(with two leading spaces). The function is missing its return statement.',
      initial_content = {
        'function greet(name)',
        '  local msg = "Hello, "',
        'end',
      },
      initial_cursor = { 2, 0 },
      par = 22,
      hints = {
        'Press `o` to open a new line below the current line and enter Insert mode.',
        'Type two spaces followed by "return msg .. name", then press `Esc`.',
        'Optimal: `o  return msg .. name<Esc>`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'function greet(name)',
          '  local msg = "Hello, "',
          '  return msg .. name',
          'end',
        } },
      },
      expected_keystrokes = {
        {'o'},
        {'space'}, {'space'},
        {'r'}, {'e'}, {'t'}, {'u'}, {'r'}, {'n'}, {'space'},
        {'m'}, {'s'}, {'g'}, {'space'},
        {'.'}, {'.'}, {'space'},
        {'n'}, {'a'}, {'m'}, {'e'},
        {'escape'},
      },
      filetype = 'lua',
    },
    -- Exercise 4: Open line above and type comment
    -- Keystrokes: O + "-- Greeting function" (20 chars) + Esc = 22
    {
      instruction = 'Use `O` to open a new line above line 1 and type "-- Greeting function" '
        .. 'as a comment header.',
      initial_content = C.lua_fn,
      initial_cursor = { 1, 0 },
      par = 22,
      hints = {
        'Press `O` (capital O) to open a line above the current line.',
        'Type "-- Greeting function" and press `Esc`.',
        'Optimal: `O-- Greeting function<Esc>`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- Greeting function',
          'function greet(name)',
          '  local msg = "Hello, "',
          '  return msg .. name',
          'end',
        } },
      },
      expected_keystrokes = {
        {'shift','o'},
        {'-'}, {'-'}, {'space'},
        {'shift','g'}, {'r'}, {'e'}, {'e'}, {'t'}, {'i'}, {'n'}, {'g'}, {'space'},
        {'f'}, {'u'}, {'n'}, {'c'}, {'t'}, {'i'}, {'o'}, {'n'},
        {'escape'},
      },
      filetype = 'lua',
    },
    -- Exercise 5: Insert "export " at start of line 1
    -- Cursor at {1,5}. Keystrokes: I + "export " (7 chars) + Esc = 9
    {
      instruction = 'Use `I` to insert "export " (with a trailing space) at the beginning '
        .. 'of line 1. `I` moves to the first non-blank character and enters Insert mode.',
      initial_content = { 'const API = "/api"', 'const TIMEOUT = 5000' },
      initial_cursor = { 1, 5 },
      par = 9,
      hints = {
        'Press `I` — the cursor jumps to the start of the line and enters Insert mode.',
        'Type "export " (7 characters including the space) and press `Esc`.',
        'Optimal: `Iexport <Esc>`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'export const API = "/api"',
          'const TIMEOUT = 5000',
        } },
      },
      expected_keystrokes = {
        {'shift','i'},
        {'e'}, {'x'}, {'p'}, {'o'}, {'r'}, {'t'}, {'space'},
        {'escape'},
      },
      filetype = 'javascript',
    },
    -- Exercise 6: Insert "export " at start of BOTH lines
    -- Line 1: I + "export " (7) + Esc = 9, j = 1, Line 2: I + "export " (7) + Esc = 9
    -- Total: 9 + 1 + 9 = 19
    {
      instruction = 'Use `I` to insert "export " at the beginning of BOTH lines. '
        .. 'After the first line, press `Esc`, `j` to move down, and repeat.',
      initial_content = { 'const API = "/api"', 'const TIMEOUT = 5000' },
      initial_cursor = { 1, 0 },
      par = 19,
      hints = {
        'Press `I`, type "export ", press `Esc`, press `j`, then repeat.',
        'Each line needs `I` + 7 characters + `Esc`.',
        'Optimal: `Iexport <Esc>jIexport <Esc>`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'export const API = "/api"',
          'export const TIMEOUT = 5000',
        } },
      },
      expected_keystrokes = {
        {'shift','i'},
        {'e'}, {'x'}, {'p'}, {'o'}, {'r'}, {'t'}, {'space'},
        {'escape'},
        {'j'},
        {'shift','i'},
        {'e'}, {'x'}, {'p'}, {'o'}, {'r'}, {'t'}, {'space'},
        {'escape'},
      },
      filetype = 'javascript',
    },
    -- Exercise 7: Use 'a' to insert missing letter
    -- Cursor on 'H' at {1,0}. 'a' inserts after 'H'. Type 'e', Esc.
    -- Keystrokes: a e Esc = 3
    {
      instruction = 'Use `a` to fix the typo. The cursor is on "H" in "Hllo". '
        .. 'Press `a` to insert after the cursor, type "e", then press `Esc`.',
      initial_content = { 'Hllo world' },
      initial_cursor = { 1, 0 },
      par = 3,
      hints = {
        'Unlike `i` which inserts before the cursor, `a` inserts after it.',
        'Since the cursor is on "H", pressing `a` lets you type between "H" and "l".',
        'Optimal: `ae<Esc>`',
      },
      validation = {
        { type = 'buffer_match', expected = { 'Hello world' } },
      },
      expected_keystrokes = {
        {'a'}, {'e'}, {'escape'},
      },
      filetype = 'text',
    },
    -- Exercise 8: Open line below line 3 and add a third list item
    -- Cursor on line 3. o + "  <li>Third item</li>" (21 chars) + Esc = 23
    {
      instruction = 'Use `o` to add a new list item after line 3. '
        .. 'Type "  <li>Third item</li>" (with two leading spaces).',
      initial_content = C.html_list,
      initial_cursor = { 3, 0 },
      par = 23,
      hints = {
        'Press `o` to open a new line below line 3.',
        'Type the HTML list item with two spaces of indentation.',
        'Optimal: `o  <li>Third item</li><Esc>`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '<ul>',
          '  <li>First item</li>',
          '  <li>Second item</li>',
          '  <li>Third item</li>',
          '</ul>',
        } },
      },
      expected_keystrokes = {
        {'o'},
        {'space'}, {'space'},
        {'shift',','}, {'l'}, {'i'}, {'shift','.'},
        {'shift','t'}, {'h'}, {'i'}, {'r'}, {'d'}, {'space'},
        {'i'}, {'t'}, {'e'}, {'m'},
        {'shift',','}, {'/'}, {'l'}, {'i'}, {'shift','.'},
        {'escape'},
      },
      filetype = 'html',
    },
  },

  keys_introduced = { 'i', 'a', 'o', 'O', 'I', 'A' },
  xp_base = 100,

  summary = {
    text = 'You now have six different ways to enter Insert mode, each placing your cursor '
      .. 'exactly where you need it. Choosing the right one means fewer keystrokes and '
      .. 'faster editing. `A` and `I` are especially useful — they save you from having '
      .. 'to navigate to the start or end of a line before inserting.',
    key_takeaways = {
      '`i`/`a` insert before/after cursor — use for mid-line edits',
      '`I`/`A` insert at line start/end — use for prefixing or appending',
      '`o`/`O` open lines below/above — use for adding new lines',
    },
    next_lesson = '1.5',
  },
}
