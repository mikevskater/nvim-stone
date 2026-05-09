-- stone/data/belts/steel/lesson_06.lua
-- Lesson 9.6: Sort & Unique — :sort :sort u :sort n :sort /pattern/ :sort!

return {
  id = '9.6',
  belt = 9,
  lesson = 6,
  title = 'Sort & Unique',
  belt_name = 'steel',
  estimated_minutes = 7,
  concepts = { 'sort-alpha', 'sort-numeric', 'sort-unique', 'sort-reverse', 'sort-pattern' },

  intro = {
    text = '`:sort` sorts lines alphabetically. `:sort n` sorts numerically. `:sort u` removes '
      .. 'duplicate lines while sorting. `:sort!` reverses the sort order (descending). '
      .. '`:sort /pattern/` skips text matching the pattern and sorts by what comes after. '
      .. 'Combine these: `:sort! n` sorts numerically in descending order. `:sort u n` removes '
      .. 'duplicates and sorts numerically. Ranges work too: `:2,10sort` sorts only those lines.',
    key_takeaways = {
      '`:sort` — alphabetical sort (ascending)',
      '`:sort n` — numeric sort (by first number on each line)',
      '`:sort u` — sort and remove duplicate lines',
      '`:sort!` — reverse sort (descending)',
      '`:sort /pattern/` — sort by text after the pattern match',
    },
    demo = {
      description = 'Watch lines being sorted alphabetically with :sort.',
      keystrokes = { ':', 's', 'o', 'r', 't', '<CR>' },
      initial_content = {
        'banana',
        'apple',
        'cherry',
        'date',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'These imports are in a random order. Use `:sort` to sort them alphabetically.',
      initial_content = {
        'import urllib',
        'import asyncio',
        'import sys',
        'import json',
        'import os',
        'import re',
      },
      initial_cursor = { 1, 0 },
      par = 6,
      hints = {
        'Type `:sort` and press Enter.',
        'All lines are sorted alphabetically.',
        'Optimal: `:sort<CR>` (6 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'import asyncio',
          'import json',
          'import os',
          'import re',
          'import sys',
          'import urllib',
        } },
      },
      expected_keystrokes = {
        {'shift', ';'},
        {'s'}, {'o'}, {'r'}, {'t'},
        {'enter'},
      },
      filetype = 'python',
    },
    {
      instruction = 'These log entries have duplicate lines. Use `:sort u` to sort them and '
        .. 'remove the duplicates.',
      initial_content = {
        'ERROR: timeout',
        'WARN: slow query',
        'ERROR: timeout',
        'INFO: connected',
        'WARN: slow query',
        'INFO: connected',
        'ERROR: disk full',
      },
      initial_cursor = { 1, 0 },
      par = 8,
      hints = {
        'Type `:sort u` and press Enter.',
        'The `u` flag removes duplicate lines after sorting.',
        'You should end up with 4 unique lines.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'ERROR: disk full',
          'ERROR: timeout',
          'INFO: connected',
          'WARN: slow query',
        } },
      },
      expected_keystrokes = {
        {'shift', ';'},
        {'s'}, {'o'}, {'r'}, {'t'},
        {'space'},
        {'u'},
        {'enter'},
      },
      filetype = 'text',
    },
    {
      instruction = 'These scores need to be sorted from highest to lowest. Use `:sort! n` '
        .. 'for a descending numeric sort.',
      initial_content = {
        'Alice: 85',
        'Bob: 92',
        'Carol: 78',
        'Dave: 95',
        'Eve: 88',
      },
      initial_cursor = { 1, 0 },
      par = 9,
      hints = {
        'Type `:sort! n` and press Enter.',
        '`!` makes it descending, `n` sorts by the number on each line.',
        'Dave (95) should be first, Carol (78) last.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'Dave: 95',
          'Bob: 92',
          'Eve: 88',
          'Alice: 85',
          'Carol: 78',
        } },
      },
      expected_keystrokes = {
        {'shift', ';'},
        {'s'}, {'o'}, {'r'}, {'t'},
        {'shift', '1'},
        {'space'},
        {'n'},
        {'enter'},
      },
      filetype = 'text',
    },
    {
      instruction = 'Sort these version numbers numerically with `:sort n`. The numeric sort '
        .. 'will sort by the first number found on each line.',
      initial_content = {
        'v2.0.0 - Major rewrite',
        'v10.1.0 - Latest release',
        'v1.0.0 - Initial release',
        'v3.2.1 - Bug fixes',
        'v1.5.0 - Feature update',
      },
      initial_cursor = { 1, 0 },
      par = 8,
      hints = {
        'Type `:sort n` and press Enter.',
        'Numeric sort picks up the first number: 1, 1, 2, 3, 10.',
        'This sorts correctly unlike alphabetical (which would put 10 before 2).',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'v1.0.0 - Initial release',
          'v1.5.0 - Feature update',
          'v2.0.0 - Major rewrite',
          'v3.2.1 - Bug fixes',
          'v10.1.0 - Latest release',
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
  },

  keys_introduced = { ':sort', ':sort u', ':sort n', ':sort!', ':sort /pattern/' },
  xp_base = 120,

  summary = {
    text = 'Vim\'s built-in `:sort` is surprisingly powerful. Alphabetical, numeric, unique, '
      .. 'reverse — all in one command. The `u` flag for deduplication is especially useful '
      .. 'for cleaning up lists and log files. Combined with ranges, you can sort specific sections '
      .. 'of a file without affecting the rest.',
    key_takeaways = {
      '`:sort` — alphabetical; `:sort n` — numeric; `:sort!` — reversed',
      '`:sort u` removes duplicate lines while sorting',
      '`:sort! n` gives descending numeric order',
      'Combine with ranges: `:2,10sort` sorts only lines 2-10',
    },
    next_lesson = '9.7',
  },
}
