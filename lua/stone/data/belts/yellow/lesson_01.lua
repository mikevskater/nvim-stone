-- stone/data/belts/yellow/lesson_01.lua
-- Lesson 2.1: The Delete Operator — d + motions: dw db d$ d0 dj dk dd D

return {
  id = '2.1',
  belt = 2,
  lesson = 1,
  title = 'The Delete Operator',
  belt_name = 'yellow',
  estimated_minutes = 4,
  concepts = { 'delete-operator', 'operator-motion' },

  intro = {
    text = 'The `d` key is Vim\'s delete operator. On its own it does nothing — you combine it '
      .. 'with a motion to tell Vim what to delete. `dw` deletes a word forward, `db` deletes a word '
      .. 'backward, `d$` (or `D`) deletes to end of line, `d0` deletes to start of line. '
      .. 'You can even combine `d` with line motions: `dj` deletes the current line and the one below, '
      .. '`dk` deletes the current line and the one above. `dd` deletes the entire current line. '
      .. 'This operator + motion pattern is the grammar of Vim — learn it once, and every new motion '
      .. 'you learn multiplies your editing power.',
    key_takeaways = {
      '`d` + motion = delete that range of text',
      '`dw` deletes a word forward, `db` deletes a word backward',
      '`d$` or `D` deletes to end of line, `d0` deletes to start',
      '`dd` deletes the whole line, `dj`/`dk` delete across lines',
    },
  },

  exercises = {
    {
      instruction = 'The function has an unnecessary `console.log` call. Your cursor is on the "c" of "console". Use `dw` repeatedly or `d$` to delete the entire statement `console.log(data);` leaving the rest of the line empty.',
      initial_content = {
        'function processData(data) {',
        '  const result = transform(data);',
        '  console.log(data);',
        '  return result;',
        '}',
      },
      initial_cursor = { 3, 2 },
      par = 3,
      hints = {
        'Your cursor is on line 3, at the start of "console". You could use `d$` to delete to end of line.',
        'Alternatively, use `D` which does the same thing as `d$`.',
        'Optimal: `d$` or `D` (1 or 2 keystrokes counting the shift)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'function processData(data) {',
          '  const result = transform(data);',
          '  ',
          '  return result;',
          '}',
        } },
      },
      filetype = 'javascript',
    },
    {
      instruction = 'Delete the word "DEPRECATED" from the comment. Your cursor is on the "D" of "DEPRECATED". Use `dw` to delete the word and the trailing space.',
      initial_content = {
        '-- DEPRECATED Calculate the total price including tax',
        'function calculate_total(price, tax_rate)',
        '  return price * (1 + tax_rate)',
        'end',
      },
      initial_cursor = { 1, 3 },
      par = 2,
      hints = {
        'Press `dw` to delete the word under the cursor and the space after it.',
        '`dw` deletes from the cursor forward to the start of the next word.',
        'Optimal: `dw`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- Calculate the total price including tax',
          'function calculate_total(price, tax_rate)',
          '  return price * (1 + tax_rate)',
          'end',
        } },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Delete line 3 and line 4 together. Your cursor is on line 3. Use `dj` to delete the current line and the line below it.',
      initial_content = {
        'import os',
        'import sys',
        'import pdb',
        'import logging',
        '',
        'def main():',
        '    print("hello")',
      },
      initial_cursor = { 3, 0 },
      par = 2,
      hints = {
        '`dj` deletes the current line and the line below (j = down).',
        'This removes both "import pdb" and "import logging" at once.',
        'Optimal: `dj`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'import os',
          'import sys',
          '',
          'def main():',
          '    print("hello")',
        } },
      },
      filetype = 'python',
    },
    {
      instruction = 'Delete the word before the cursor using `db`. Your cursor is on the space after "unnecessary" — use `db` to remove that word.',
      initial_content = {
        'local msg = "This is an unnecessary error message"',
      },
      initial_cursor = { 1, 35 },
      par = 2,
      hints = {
        '`db` deletes backward to the start of the previous word.',
        'Make sure your cursor is positioned right after the word you want to remove.',
        'Optimal: `db`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local msg = "This is an  error message"',
        } },
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { 'd', 'dw', 'db', 'd$', 'd0', 'dj', 'dk', 'dd', 'D' },
  xp_base = 100,

  summary = {
    text = 'You have learned the delete operator `d`, the first piece of Vim\'s composable grammar. '
      .. 'Every motion you already know — `w`, `b`, `$`, `0`, `j`, `k` — now doubles as a delete target. '
      .. 'This operator + motion pattern is the key to efficient editing.',
    key_takeaways = {
      '`d` + motion deletes the range covered by that motion',
      '`dd` is a shortcut to delete the whole current line',
      '`D` is a shortcut for `d$` (delete to end of line)',
    },
    next_lesson = '2.2',
  },
}
