-- stone/data/belts/green/lesson_07.lua
-- Lesson 4.7: Keyword Completion — Ctrl-n Ctrl-p

return {
  id = '4.7',
  belt = 4,
  lesson = 7,
  title = 'Keyword Completion',
  belt_name = 'green',
  estimated_minutes = 4,
  concepts = { 'insert-ctrl-n', 'insert-ctrl-p', 'keyword-completion' },

  intro = {
    text = 'Vim has built-in completion that works without any plugins. In insert mode, `Ctrl-n` '
      .. 'triggers keyword completion — it scans your current buffer (and included files) for words '
      .. 'that match what you\'ve started typing, and shows a popup menu. `Ctrl-n` cycles forward '
      .. 'through matches, `Ctrl-p` cycles backward. This is incredibly useful for long variable '
      .. 'names, function names, or any identifier that already exists in your buffer. Start typing '
      .. 'a few characters, hit `Ctrl-n`, and let Vim finish the word for you.',
    key_takeaways = {
      '`Ctrl-n` triggers keyword completion (next match) in insert mode',
      '`Ctrl-p` triggers keyword completion (previous match) in insert mode',
      'Completes from current buffer, other open buffers, and included files',
      'No plugins needed — this is built into Vim',
    },
    demo = {
      description = 'Watch Ctrl-n auto-complete a long variable name from the buffer.',
      keystrokes = { 'o', 'p', 'r', 'i', '<C-n>', '<Esc>' },
      initial_content = {
        'local primary_database_connection = nil',
        '',
      },
      initial_cursor = { 2, 0 },
    },
  },

  exercises = {
    {
      instruction = 'You need to type `response_handler` on line 4 but it\'s long. The identifier '
        .. 'already exists on line 1. Type `res` then press `Ctrl-n` to complete it.',
      initial_content = {
        'local response_handler = require("handler")',
        '',
        'function setup()',
        '  local callback = ',
        'end',
      },
      initial_cursor = { 4, 18 },
      start_in_insert = true,
      par = 6,
      hints = {
        'Start typing the beginning of the identifier: `res`.',
        'Then press `Ctrl-n` to trigger completion. Vim will find `response_handler`.',
        'Optimal: `res<C-n><Esc>` (6 keystrokes: r, e, s, Ctrl-n, Esc)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local response_handler = require("handler")',
          '',
          'function setup()',
          '  local callback = response_handler',
          'end',
        } },
      },
      expected_keystrokes = {
        {'r'}, {'e'}, {'s'},
        {'ctrl','n'},
        {'escape'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Line 1 has `calculateMonthlyPayment` and line 2 has `calculateDailyRate`. '
        .. 'On line 4, type `calc` and use `Ctrl-n` to get `calculateMonthlyPayment`. If '
        .. '`Ctrl-n` gives you the wrong match, press `Ctrl-n` again to cycle to the next one.',
      initial_content = {
        'function calculateMonthlyPayment(amount) end',
        'function calculateDailyRate(hours) end',
        '',
        'local result = ',
      },
      initial_cursor = { 4, 15 },
      start_in_insert = true,
      par = 8,
      hints = {
        'Type `calc` and press `Ctrl-n`. If it suggests the wrong function, press `Ctrl-n` again.',
        '`Ctrl-n` cycles forward through matches. `Ctrl-p` cycles backward.',
        'Optimal: `calc<C-n><C-n><Esc>` or `calc<C-n><Esc>` depending on match order.',
      },
      validation = {
        { type = 'regex_match', pattern = 'local result = calculateMonthlyPayment', line = 4 },
      },
      expected_keystrokes = {
        {'c'}, {'a'}, {'l'}, {'c'},
        {'ctrl','n'},
        {'escape'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'You need to type the same CSS class name `navigation-sidebar-container` that '
        .. 'exists on line 1. Type `nav` and use `Ctrl-n` to complete it.',
      initial_content = {
        '.navigation-sidebar-container {',
        '  display: flex;',
        '}',
        '',
        '.',
      },
      initial_cursor = { 5, 1 },
      start_in_insert = true,
      par = 6,
      hints = {
        'Type `nav` then press `Ctrl-n` to match `navigation-sidebar-container`.',
        'Keyword completion treats hyphens as word separators, so the match may vary.',
        'You may need to type more characters like `navi` for a unique match.',
      },
      validation = {
        { type = 'regex_match', pattern = '%.navigation%-sidebar%-container', line = 5 },
      },
      expected_keystrokes = {
        {'n'}, {'a'}, {'v'},
        {'ctrl','n'},
        {'escape'},
      },
      filetype = 'css',
    },
    {
      instruction = 'Use `Ctrl-p` (previous match) to complete a word. On line 3, type `con` and '
        .. 'use `Ctrl-p` to cycle backward through matches to find `connection`.',
      initial_content = {
        'local config = {}',
        'local connection = open("db")',
        'local active = ',
      },
      initial_cursor = { 3, 15 },
      start_in_insert = true,
      par = 6,
      hints = {
        '`Ctrl-p` cycles backward through matches — it starts from the closest match above.',
        'Type `con` then press `Ctrl-p`. If it shows `config`, press `Ctrl-p` again for `connection`.',
        'Optimal: `con<C-p><Esc>` (6 keystrokes)',
      },
      validation = {
        { type = 'regex_match', pattern = 'local active = connection', line = 3 },
      },
      expected_keystrokes = {
        {'c'}, {'o'}, {'n'},
        {'ctrl','p'},
        {'escape'},
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { '<C-n>', '<C-p>' },
  xp_base = 100,

  summary = {
    text = 'Keyword completion with `Ctrl-n` and `Ctrl-p` is one of Vim\'s most underused features. '
      .. 'It eliminates typos in long identifiers, saves typing, and works everywhere with zero '
      .. 'configuration. Start using it for any word longer than 6-7 characters.',
    key_takeaways = {
      '`Ctrl-n` to complete forward — type a prefix and let Vim find the rest',
      '`Ctrl-p` to complete backward — starts from the nearest match above',
      'Works for any word in the buffer — variable names, comments, strings',
      'No plugins needed — combine with LSP completion for even more power',
    },
    next_lesson = '4.8',
  },
}
