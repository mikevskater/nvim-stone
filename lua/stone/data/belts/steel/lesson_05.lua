-- stone/data/belts/steel/lesson_05.lua
-- Lesson 9.5: Shell Integration — :!cmd :.!cmd :r !cmd :%!cmd

return {
  id = '9.5',
  belt = 9,
  lesson = 5,
  title = 'Shell Integration',
  belt_name = 'steel',
  estimated_minutes = 8,
  concepts = { 'shell-bang', 'shell-filter', 'shell-read', 'shell-pipe-buffer' },

  intro = {
    text = '`:!cmd` runs a shell command and shows the output. `:.!cmd` replaces the current line '
      .. 'with the output of the command — it filters the line through the shell. `:%!cmd` filters '
      .. 'the entire buffer through a command (e.g., `:%!sort` to sort all lines). `:r !cmd` inserts '
      .. 'command output below the cursor. The `!` operator in normal mode also works: `!{motion}cmd` '
      .. 'filters lines covered by the motion through the command.',
    key_takeaways = {
      '`:!cmd` runs a shell command (output displayed, buffer unchanged)',
      '`:.!cmd` replaces current line with command output',
      '`:%!cmd` filters entire buffer through a command',
      '`:r !cmd` inserts command output below cursor',
      '`!{motion}cmd` in normal mode filters lines through a shell command',
    },
    demo = {
      description = 'Watch buffer lines being filtered through a shell command.',
      keystrokes = { ':', '%', '!', 's', 'o', 'r', 't', '<CR>' },
      initial_content = {
        'cherry',
        'apple',
        'banana',
        'date',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'Fix the reference card. Line 2: change `run` to `!` (the shell escape). '
        .. 'Line 3: change `filter` to `.!` (filter current line). Line 4: change `pipe` to `%!` '
        .. '(filter whole buffer).',
      initial_content = {
        '-- Shell commands in Vim:',
        ':run cmd     -- run shell command',
        ':filter cmd  -- replace current line with output',
        ':pipe cmd    -- filter entire buffer through cmd',
      },
      initial_cursor = { 2, 1 },
      par = 18,
      hints = {
        'Change the command name after `:` on each line.',
        'Line 2: change `run` to `!`. Line 3: change `filter` to `.!`. Line 4: change `pipe` to `%!`.',
        'Use `cw` on each command name to replace it.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- Shell commands in Vim:',
          ':! cmd     -- run shell command',
          ':.! cmd  -- replace current line with output',
          ':%! cmd    -- filter entire buffer through cmd',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'w'},
        {'shift', '1'},
        {'escape'},
        {'j'},
        {'c'}, {'w'},
        {'.'},
        {'shift', '1'},
        {'escape'},
        {'j'},
        {'b'},
        {'c'}, {'w'},
        {'shift', '5'},
        {'shift', '1'},
        {'escape'},
      },
      filetype = 'vim',
    },
    {
      instruction = 'These numbers are in random order. Use `:%!sort -n` to sort them numerically. '
        .. 'Since this is a lesson workspace, simulate it by manually reordering: move line 3 (`3`) '
        .. 'to line 1 using `:3m0`, then fix line 2 by moving the `5` down with `:2m3`... '
        .. 'Or simply use `:sort n` which does the same without shell access.',
      initial_content = {
        '10',
        '5',
        '3',
        '22',
        '1',
        '15',
      },
      initial_cursor = { 1, 0 },
      par = 8,
      hints = {
        'The easiest approach here is `:sort n` which sorts numerically.',
        'Type `:sort n` and press Enter.',
        'Vim has a built-in sort — no shell needed for this case.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '1',
          '3',
          '5',
          '10',
          '15',
          '22',
        } },
      },
      expected_keystrokes = {
        {'shift', ';'},
        {'s'}, {'o'}, {'r'}, {'t'},
        {'space'},
        {'n'},
        {'enter'},
      },
      filetype = 'text',
    },
    {
      instruction = 'Complete the workflow descriptions. Replace each `CMD` with the correct '
        .. 'Vim command syntax for the described shell operation.',
      initial_content = {
        '-- Common shell workflows:',
        '-- CMD  → sort the file alphabetically',
        '-- CMD  → insert today\'s date below cursor',
        '-- CMD  → count words in the buffer',
      },
      initial_cursor = { 2, 3 },
      par = 30,
      hints = {
        'Line 2: `:%!sort` (filter buffer through sort).',
        'Line 3: `:r !date` (read date output into buffer).',
        'Line 4: `:w !wc` (pipe buffer to word count).',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- Common shell workflows:',
          '-- :%!sort  → sort the file alphabetically',
          '-- :r !date  → insert today\'s date below cursor',
          '-- :w !wc  → count words in the buffer',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'w'},
        {'shift', ';'}, {'shift', '5'}, {'shift', '1'},
        {'s'}, {'o'}, {'r'}, {'t'},
        {'escape'},
        {'j'}, {'shift', '6'}, {'w'},
        {'c'}, {'w'},
        {'shift', ';'}, {'r'}, {'space'}, {'shift', '1'},
        {'d'}, {'a'}, {'t'}, {'e'},
        {'escape'},
        {'j'}, {'shift', '6'}, {'w'},
        {'c'}, {'w'},
        {'shift', ';'}, {'w'}, {'space'}, {'shift', '1'}, {'w'}, {'c'},
        {'escape'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'These JSON keys are unsorted. Use `:2,5sort` to sort just the key lines '
        .. '(lines 2-5) alphabetically while keeping the braces on lines 1 and 6.',
      initial_content = {
        '{',
        '  "zebra": 1,',
        '  "apple": 2,',
        '  "mango": 3,',
        '  "banana": 4,',
        '}',
      },
      initial_cursor = { 1, 0 },
      par = 10,
      hints = {
        'Use a range to sort only the data lines, not the braces.',
        'Type `:2,5sort` and press Enter.',
        'Only lines 2-5 are sorted; lines 1 and 6 stay in place.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '{',
          '  "apple": 2,',
          '  "banana": 4,',
          '  "mango": 3,',
          '  "zebra": 1,',
          '}',
        } },
      },
      expected_keystrokes = {
        {'shift', ';'},
        {'2'},
        {','},
        {'5'},
        {'s'}, {'o'}, {'r'}, {'t'},
        {'enter'},
      },
      filetype = 'json',
    },
  },

  keys_introduced = { ':!cmd', ':.!cmd', ':%!cmd', ':r !cmd', ':w !cmd' },
  xp_base = 130,

  summary = {
    text = 'Shell integration turns Vim into a data processing pipeline. `:!cmd` runs commands, '
      .. '`:.!cmd` filters lines through shell programs, `:%!cmd` processes the whole buffer, and '
      .. '`:r !cmd` captures output. Combined with Unix tools like `sort`, `grep`, `awk`, and `sed`, '
      .. 'you can do powerful text processing without leaving Vim.',
    key_takeaways = {
      '`:!cmd` runs a command and shows output (buffer unchanged)',
      '`:.!cmd` replaces current line; `:%!cmd` replaces entire buffer',
      '`:r !cmd` inserts command output; `:w !cmd` pipes buffer as stdin',
      'Combine with ranges for surgical shell filtering',
    },
    next_lesson = '9.6',
  },
}
