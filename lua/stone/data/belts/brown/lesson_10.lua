-- stone/data/belts/brown/lesson_10.lua
-- Lesson 8.10: Repeating Ex Commands — @: (repeat last ex command) @@ after @:

return {
  id = '8.10',
  belt = 8,
  lesson = 10,
  title = 'Repeating Ex Commands',
  belt_name = 'brown',
  estimated_minutes = 6,
  concepts = { 'repeat-ex', 'ex-history', 'at-colon' },

  intro = {
    text = '`@:` repeats the last Ex command you ran. This is the command-line equivalent of `.` '
      .. 'for normal mode. After running `@:` once, you can repeat it again with `@@` (replay last '
      .. 'macro — `@:` counts as a macro). This is extremely useful for incremental operations: '
      .. 'run a command, check the result, then `@@` to apply it again. Combined with `:s` or '
      .. '`:normal`, `@:` turns any one-off command into a repeatable action.',
    key_takeaways = {
      '`@:` repeats the last Ex command (`:s`, `:d`, `:normal`, etc.)',
      'After `@:`, use `@@` to keep repeating the same command',
      'Works like `.` but for command-line commands instead of normal-mode edits',
      'Useful for incremental apply-and-check workflows',
    },
    demo = {
      description = 'Watch @: repeating a substitution command multiple times.',
      keystrokes = { ':', 's', '/', 'o', 'l', 'd', '/', 'n', 'e', 'w', '/', '<CR>', 'j', '@', ':', 'j', '@', '@' },
      initial_content = {
        'old_value = 1',
        'old_value = 2',
        'old_value = 3',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'Run `:s/error/warning/` on line 1 to change `error` to `warning`. Then '
        .. 'move to line 2 and use `@:` to repeat the same substitution. Then move to line 3 '
        .. 'and use `@@` to repeat again.',
      initial_content = {
        'log.error("connection failed")',
        'log.error("timeout exceeded")',
        'log.error("invalid response")',
      },
      initial_cursor = { 1, 0 },
      par = 21,
      hints = {
        'Type `:s/error/warning/` `<CR>` on line 1.',
        'Then `j` to move down, `@:` to repeat the substitution on line 2.',
        'Then `j` again, `@@` to repeat on line 3.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'log.warning("connection failed")',
          'log.warning("timeout exceeded")',
          'log.warning("invalid response")',
        } },
      },
      expected_keystrokes = {
        {'shift', ';'},
        {'s'},
        {'/'},
        {'e'}, {'r'}, {'r'}, {'o'}, {'r'},
        {'/'},
        {'w'}, {'a'}, {'r'}, {'n'}, {'i'}, {'n'}, {'g'},
        {'/'},
        {'enter'},
        {'j'},
        {'shift', '2'}, {'shift', ';'},
        {'j'},
        {'shift', '2'}, {'shift', '2'},
      },
      filetype = 'javascript',
    },
    {
      instruction = 'Run `:delete` on line 2 (the blank line). Then use `@:` and `@@` to delete '
        .. 'the remaining blank lines. Move to each blank line first with `j`.',
      initial_content = {
        'first = 1',
        '',
        'second = 2',
        '',
        'third = 3',
        '',
        'fourth = 4',
      },
      initial_cursor = { 2, 0 },
      par = 11,
      hints = {
        'On line 2 (blank), type `:delete` `<CR>`. The blank line is removed.',
        'Now line 2 is `second = 2`. Move to line 3 (next blank) with `j`, then `@:` to delete it.',
        'Repeat: `j` then `@@` for each remaining blank line.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'first = 1',
          'second = 2',
          'third = 3',
          'fourth = 4',
        } },
      },
      expected_keystrokes = {
        {'shift', ';'},
        {'d'}, {'e'}, {'l'}, {'e'}, {'t'}, {'e'},
        {'enter'},
        {'j'},
        {'shift', '2'}, {'shift', ';'},
        {'j'},
        {'shift', '2'}, {'shift', '2'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Run `:normal A,` on line 1 to append a comma. Then use `@:` to repeat on '
        .. 'lines 2 and 3 (move down with `j` between each). Do NOT add a comma to line 4 (the last item).',
      initial_content = {
        '  "apple"',
        '  "banana"',
        '  "cherry"',
        '  "date"',
      },
      initial_cursor = { 1, 0 },
      par = 15,
      hints = {
        'Type `:normal A,` `<CR>` on line 1. Then `j` `@:` for line 2. Then `j` `@@` for line 3.',
        'Stop after line 3 — line 4 is the last item and should not have a trailing comma.',
        'Optimal: `:normal A,<CR>` `j` `@:` `j` `@@` (15 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '  "apple",',
          '  "banana",',
          '  "cherry",',
          '  "date"',
        } },
      },
      expected_keystrokes = {
        {'shift', ';'},
        {'n'}, {'o'}, {'r'}, {'m'}, {'a'}, {'l'},
        {'space'},
        {'shift', 'a'},
        {','},
        {'enter'},
        {'j'},
        {'shift', '2'}, {'shift', ';'},
        {'j'},
        {'shift', '2'}, {'shift', '2'},
      },
      filetype = 'json',
    },
  },

  keys_introduced = { '@:', '@@' },
  xp_base = 110,

  summary = {
    text = '`@:` is the dot command for the command line. It repeats the last Ex command you ran, '
      .. 'and `@@` repeats it again after that. This is perfect for incremental editing: run a '
      .. 'substitution or deletion, check the result, move to the next target, and `@@`. It gives '
      .. 'you the control of manual editing with the speed of automation.',
    key_takeaways = {
      '`@:` repeats the last Ex command — works with `:s`, `:d`, `:normal`, etc.',
      '`@@` repeats it again (since `@:` counts as a macro execution)',
      'Pattern: run command, check, move, `@@`, check, move, `@@`...',
      'More controlled than `:g` when you want to verify each application',
    },
    next_lesson = '8.11',
  },
}
