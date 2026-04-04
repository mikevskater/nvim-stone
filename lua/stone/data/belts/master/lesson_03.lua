-- stone/data/belts/master/lesson_03.lua
-- Lesson 12.3: VimGolf Challenge: Easy

return {
  id = '12.3',
  belt = 12,
  lesson = 3,
  title = 'VimGolf Challenge: Easy',
  belt_name = 'master',
  estimated_minutes = 12,
  concepts = { 'vimgolf', 'keystroke-optimization', 'efficient-editing', 'edit-planning' },

  intro = {
    text = 'VimGolf is about solving editing puzzles in the fewest keystrokes possible. It forces you '
      .. 'to think creatively about Vim\'s command language — combining operators, motions, counts, and '
      .. 'Ex commands in ways you might not normally consider. These easy challenges build your instinct '
      .. 'for choosing the most efficient path between two states.',
    key_takeaways = {
      'VimGolf measures editing efficiency by counting every keystroke',
      'Planning your approach before typing often saves keystrokes',
      'Counts (`3dw`, `5j`) collapse multiple operations into one',
      'Ex commands (`:s`, `:norm`) can sometimes beat Normal mode for bulk changes',
      'The shortest solution often combines techniques from multiple Vim paradigms',
    },
    demo = {
      description = 'Watch a compact edit: `2dd` removes two lines in just 3 keystrokes.',
      keystrokes = { '2', 'd', 'd' },
      initial_content = {
        'keep this line',
        'remove this line',
        'remove this too',
        'keep this line',
      },
      initial_cursor = { 2, 0 },
    },
  },

  exercises = {
    {
      instruction = 'Transform the variable declarations from `var` to `const`. There are three '
        .. 'declarations — change all of them in as few keystrokes as possible. Par is tight!',
      initial_content = {
        'var PORT = 8080;',
        'var HOST = "localhost";',
        'var MAX_CONN = 100;',
      },
      initial_cursor = { 1, 0 },
      par = 14,
      hints = {
        'Changing `var` to `const` on one line can be done with `cwconst<Esc>` (8 keystrokes).',
        'After the first change, `j0.` moves to the next line and repeats it.',
        'The dot formula: `cwconst<Esc>j0.j0.` = 14 keys. Try to match or beat that!',
      },
      validation = {
        {
          type = 'buffer_match',
          expected = {
            'const PORT = 8080;',
            'const HOST = "localhost";',
            'const MAX_CONN = 100;',
          },
        },
      },
      filetype = 'javascript',
    },
    {
      instruction = 'Swap the order of the two function parameters. Change `(width, height)` to '
        .. '`(height, width)` on line 1. Only line 1 should change.',
      initial_content = {
        'function area(width, height) {',
        '  return width * height;',
        '}',
      },
      initial_cursor = { 1, 14 },
      par = 17,
      hints = {
        'You need to swap two words separated by a comma inside parentheses.',
        'One approach: use `ci(` to change everything inside the parentheses at once.',
        'Type `ci(height, width<Esc>` — 17 keystrokes to rewrite the parameter list.',
      },
      validation = {
        {
          type = 'buffer_match',
          expected = {
            'function area(height, width) {',
            '  return width * height;',
            '}',
          },
        },
      },
      filetype = 'javascript',
    },
    {
      instruction = 'Remove all blank lines from this code snippet. There are three blank lines to '
        .. 'remove — do it in as few keystrokes as possible.',
      initial_content = {
        'import os',
        '',
        'import sys',
        '',
        'import json',
        '',
        'def main():',
        '    pass',
      },
      initial_cursor = { 1, 0 },
      par = 7,
      hints = {
        'Deleting a blank line: `jdd` moves down and deletes it.',
        'After deleting one blank line, the next content line is now current — so `j.` works for the pattern.',
        'Even shorter: `:g/^$/d<CR>` deletes all blank lines in one Ex command (8 keystrokes total).',
      },
      validation = {
        {
          type = 'buffer_match',
          expected = {
            'import os',
            'import sys',
            'import json',
            'def main():',
            '    pass',
          },
        },
      },
      filetype = 'python',
    },
    {
      instruction = 'Convert this multi-line list into a single comma-separated line. The result '
        .. 'should be: `fruits = [apple, banana, cherry, date]`',
      initial_content = {
        'fruits = [',
        '  apple',
        '  banana',
        '  cherry',
        '  date',
        ']',
      },
      initial_cursor = { 1, 0 },
      par = 16,
      hints = {
        'You need to join lines and clean up the whitespace.',
        '`J` joins the current line with the next one, adding a space. `6J` joins all 6 lines into one.',
        'Try `6J` to join all lines, then clean up extra spaces. Or use `:s` substitution.',
      },
      validation = {
        {
          type = 'buffer_match',
          expected = {
            'fruits = [apple, banana, cherry, date]',
          },
        },
      },
      filetype = 'text',
    },
  },

  keys_introduced = { 'vimgolf_mindset', 'count_prefix', ':g_command_review', 'J_join' },
  xp_base = 150,

  summary = {
    text = 'VimGolf challenges train you to see editing problems as puzzles with multiple solution '
      .. 'paths. The key skills are: planning before typing, using counts to collapse repetition, '
      .. 'choosing between Normal mode and Ex commands based on which is shorter, and leveraging the '
      .. 'dot formula for repeating patterns. Even in daily editing, this mindset saves thousands of '
      .. 'keystrokes over time.',
    key_takeaways = {
      'Plan your approach before typing — count the keystrokes mentally first',
      'Counts (`3dw`, `5J`) eliminate repetitive operations',
      '`:g/pattern/cmd` and `:%s` can beat Normal mode for bulk transformations',
      'The dot formula (`ciw` + `n.`) is often the sweet spot between speed and simplicity',
    },
    next_lesson = '12.4',
  },
}
