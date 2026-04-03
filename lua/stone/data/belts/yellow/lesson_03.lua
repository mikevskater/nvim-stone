-- stone/data/belts/yellow/lesson_03.lua
-- Lesson 2.3: The Yank & Put Operators — y + motions: yw yy y$ p P gp gP

return {
  id = '2.3',
  belt = 2,
  lesson = 3,
  title = 'The Yank & Put Operators',
  belt_name = 'yellow',
  estimated_minutes = 5,
  concepts = { 'yank-operator', 'put-after', 'put-before' },

  intro = {
    text = 'In Vim, copying is called "yanking". The `y` operator copies text just like `d` deletes it — '
      .. 'combine it with any motion. `yw` yanks a word, `y$` yanks to end of line, `yy` yanks the '
      .. 'entire current line. Once text is yanked, use `p` to put (paste) it after the cursor, or `P` '
      .. 'to put it before the cursor. For linewise yanks (`yy`), `p` pastes on the line below and `P` '
      .. 'pastes on the line above.',
    key_takeaways = {
      '`y` + motion = yank (copy) that range of text',
      '`yy` yanks the entire current line',
      '`p` puts (pastes) after the cursor, `P` puts before',
      'Linewise yank + `p` pastes on a new line below',
    },
  },

  exercises = {
    {
      instruction = 'Duplicate line 2 below itself. Your cursor is on line 2. Use `yy` to yank the line, then `p` to paste it below.',
      initial_content = {
        'CREATE TABLE users (',
        '  id INT PRIMARY KEY,',
        '  email VARCHAR(255) NOT NULL',
        ');',
      },
      initial_cursor = { 2, 0 },
      par = 3,
      hints = {
        '`yy` copies the entire current line into the default register.',
        '`p` pastes the yanked line on a new line below the cursor.',
        'Optimal: `yyp`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'CREATE TABLE users (',
          '  id INT PRIMARY KEY,',
          '  id INT PRIMARY KEY,',
          '  email VARCHAR(255) NOT NULL',
          ');',
        } },
      },
      filetype = 'sql',
    },
    {
      instruction = 'Copy the word "config" and paste it to replace the underscore placeholder. '
        .. 'Your cursor is on the "c" of "config" on line 1. Yank the word with `yw`, '
        .. 'move to line 3 column 9 (the underscore), delete it with `x`, then paste with `P`.',
      initial_content = {
        'local config = require("stone.config")',
        '',
        'local M = _',
      },
      initial_cursor = { 1, 6 },
      par = 8,
      hints = {
        '`yw` yanks from cursor to start of next word (includes trailing space).',
        'Move to line 3 with `2j`, then `$` to go to the underscore, `x` to delete it, `P` to paste before.',
        'Optimal: `yw2j$xP` — though exact keys depend on cursor placement.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local config = require("stone.config")',
          '',
          'local M = config',
        } },
      },
      filetype = 'lua',
    },
    {
      instruction = 'The function body on line 4 should appear before line 3, not after. '
        .. 'Your cursor is on line 4. Yank the line with `yy`, move up to line 2, and paste with `p` '
        .. 'to place it below line 2 (which is above the current line 3).',
      initial_content = {
        'fn calculate(a: f64, b: f64) -> f64 {',
        '    let sum = a + b;',
        '    sum * 2.0',
        '    let sum = sum.abs();',
        '}',
      },
      initial_cursor = { 4, 0 },
      par = 5,
      hints = {
        'First `yy` to yank line 4, then `kk` to move up to line 2.',
        '`p` pastes the yanked line below the current line (line 2), pushing the old line 3 down.',
        'Optimal: `yykkp`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'fn calculate(a: f64, b: f64) -> f64 {',
          '    let sum = a + b;',
          '    let sum = sum.abs();',
          '    sum * 2.0',
          '    let sum = sum.abs();',
          '}',
        } },
      },
      filetype = 'rust',
    },
    {
      instruction = 'Use `P` (uppercase) to paste before the cursor. Your cursor is on line 1. '
        .. 'Yank the line with `yy`, then paste it above with `P` to create a duplicate above.',
      initial_content = {
        'border-bottom: 1px solid #ccc;',
        'padding: 8px 16px;',
        'margin: 0 auto;',
      },
      initial_cursor = { 1, 0 },
      par = 3,
      hints = {
        '`yy` yanks the current line.',
        '`P` (uppercase) pastes the line above the current line instead of below.',
        'Optimal: `yyP`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'border-bottom: 1px solid #ccc;',
          'border-bottom: 1px solid #ccc;',
          'padding: 8px 16px;',
          'margin: 0 auto;',
        } },
      },
      filetype = 'css',
    },
  },

  keys_introduced = { 'y', 'yw', 'yy', 'y$', 'p', 'P' },
  xp_base = 100,

  summary = {
    text = 'You now know all three core operators: `d` (delete), `c` (change), and `y` (yank). '
      .. 'Combined with `p` and `P` for pasting, you can copy and move text anywhere. '
      .. 'Every operator follows the same grammar: operator + motion = action.',
    key_takeaways = {
      '`yy` + `p` is the fastest way to duplicate a line',
      '`p` pastes after/below, `P` pastes before/above',
      'All three operators (`d`, `c`, `y`) use the same motion system',
    },
    next_lesson = '2.4',
  },
}
