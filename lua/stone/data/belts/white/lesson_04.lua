-- stone/data/belts/white/lesson_04.lua
-- Lesson 1.4: Inserting Text Everywhere — i a o O I A

return {
  id = '1.4',
  belt = 1,
  lesson = 4,
  title = 'Inserting Text Everywhere',
  belt_name = 'white',
  estimated_minutes = 4,
  concepts = { 'insert-before', 'insert-after', 'open-line', 'insert-bol', 'insert-eol' },

  intro = {
    text = 'You already know `i` enters Insert mode before the cursor. But Vim offers six ways to start inserting: '
      .. '`i` inserts before the cursor, `a` inserts after the cursor, '
      .. '`o` opens a new line below, `O` opens a new line above, '
      .. '`I` inserts at the first non-blank character of the line, '
      .. 'and `A` appends at the end of the line. '
      .. 'Choosing the right entry point saves you from unnecessary cursor movement.',
    key_takeaways = {
      '`i` before cursor, `a` after cursor',
      '`o` new line below, `O` new line above',
      '`I` beginning of line, `A` end of line',
    },
  },

  exercises = {
    {
      instruction = 'Use `A` to append a semicolon at the end of each line. Start on line 1, append `;`, press `Esc`, move down with `j`, and repeat.',
      initial_content = {
        'let name = "Alice"',
        'let age = 30',
        'let city = "Portland"',
      },
      initial_cursor = { 1, 0 },
      par = 12,
      hints = {
        'Press `A` to jump to end of line and enter Insert mode.',
        'Type `;` then `Esc`, press `j` to go down, repeat.',
        'Optimal: `A;<Esc>jA;<Esc>jA;<Esc>`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'let name = "Alice";',
          'let age = 30;',
          'let city = "Portland";',
        } },
      },
      filetype = 'javascript',
    },
    {
      instruction = 'Use `o` to open a new line below line 2 and type "  return total" (with two leading spaces).',
      initial_content = {
        'function sum(a, b)',
        '  local total = a + b',
        'end',
      },
      initial_cursor = { 2, 0 },
      par = 16,
      hints = {
        'Press `o` to open a new line below the current line.',
        'Type "  return total" (two spaces, then the text).',
        'Press `Esc` when done.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'function sum(a, b)',
          '  local total = a + b',
          '  return total',
          'end',
        } },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Use `O` to open a new line above line 1 and type "-- Configuration file" as a comment header.',
      initial_content = {
        'local config = {',
        '  debug = false,',
        '  version = "1.0",',
        '}',
      },
      initial_cursor = { 1, 0 },
      par = 23,
      hints = {
        'Press `O` (capital O) to open a line above the current line.',
        'Type "-- Configuration file" and press `Esc`.',
        'Optimal: `O-- Configuration file<Esc>`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- Configuration file',
          'local config = {',
          '  debug = false,',
          '  version = "1.0",',
          '}',
        } },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Use `I` to insert "export " at the beginning of each line. Start on line 1.',
      initial_content = {
        'const API_URL = "/api"',
        'const TIMEOUT = 5000',
      },
      initial_cursor = { 1, 0 },
      par = 18,
      hints = {
        'Press `I` to move to the start of the line and enter Insert mode.',
        'Type "export " (with trailing space), press `Esc`, `j`, repeat.',
        'Optimal: `Iexport <Esc>jIexport <Esc>`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'export const API_URL = "/api"',
          'export const TIMEOUT = 5000',
        } },
      },
      filetype = 'javascript',
    },
  },

  keys_introduced = { 'i', 'a', 'o', 'O', 'I', 'A' },
  xp_base = 100,

  summary = {
    text = 'You now have six different ways to enter Insert mode, each placing your cursor exactly where you need it. '
      .. 'Choosing the right one means fewer keystrokes and faster editing.',
    key_takeaways = {
      'Pick the insert command that puts your cursor closest to where you need to type',
      '`o`/`O` create new lines, `I`/`A` jump to line start/end',
    },
    next_lesson = '1.5',
  },
}
