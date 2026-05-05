-- stone/data/belts/green/lesson_03.lua
-- Lesson 4.3: Paste from Register in Insert — Ctrl-r {register} Ctrl-r Ctrl-p {register}

return {
  id = '4.3',
  belt = 4,
  lesson = 3,
  title = 'Paste from Register in Insert',
  belt_name = 'green',
  estimated_minutes = 5,
  concepts = { 'insert-ctrl-r', 'insert-ctrl-r-ctrl-p', 'register-paste-insert' },

  intro = {
    text = '`Ctrl-r {register}` pastes the contents of a register directly into the buffer while you\'re '
      .. 'in insert mode — no need to escape, paste, then re-enter insert. The unnamed register `"` '
      .. 'holds your last yank or delete. Named registers `a`-`z` hold text you explicitly saved. '
      .. '`Ctrl-r Ctrl-p {register}` does the same but inserts the text literally, preserving '
      .. 'indentation and ignoring any `textwidth` or `autoindent` reformatting. Use `Ctrl-r "` for '
      .. 'quick inline pastes and `Ctrl-r Ctrl-p` when formatting matters.',
    key_takeaways = {
      '`Ctrl-r "` pastes the unnamed register (last yank/delete) in insert mode',
      '`Ctrl-r a` pastes named register `a` in insert mode',
      '`Ctrl-r Ctrl-p {reg}` pastes literally without auto-formatting',
      'Saves a round trip: no Esc, p, then re-entering insert',
    },
    demo = {
      description = 'Watch how Ctrl-r " inserts yanked text without leaving insert mode.',
      keystrokes = { 'y', 'i', 'w', 'A', ' ', '=', ' ', '<C-r>', '"', '<Esc>' },
      initial_content = {
        'total',
        'let value',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'The word "server" is yanked in the unnamed register. You are in insert mode on '
        .. 'line 2 after "local client = ". Paste the register contents using `Ctrl-r "` to complete '
        .. 'the assignment.',
      initial_content = {
        'local server = connect("db01")',
        'local client = ',
      },
      initial_cursor = { 2, 15 },
      start_in_insert = true,
      setup_registers = { ['"'] = 'server' },
      par = 4,
      hints = {
        '`Ctrl-r "` inserts the contents of the unnamed register at the cursor position.',
        'Press `Ctrl-r` then `"` to paste "server", then press `<Esc>`.',
        'Optimal: `<C-r>"<Esc>` (4 keystrokes: Ctrl-r, ", Esc) — par counts Ctrl-r as one key.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local server = connect("db01")',
          'local client = server',
        } },
      },
      expected_keystrokes = {
        {'ctrl','r'},
        {'shift','\''},
        {'escape'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Register `a` contains "https://api.example.com". You are in insert mode inside '
        .. 'the empty quotes on line 1. Paste from register `a` using `Ctrl-r a`.',
      initial_content = {
        'const API_URL = ""',
        'const TIMEOUT = 5000',
      },
      initial_cursor = { 1, 17 },
      start_in_insert = true,
      setup_registers = { ['a'] = 'https://api.example.com' },
      par = 4,
      hints = {
        '`Ctrl-r a` inserts the contents of named register `a`.',
        'Press `Ctrl-r` then `a` to paste the URL.',
        'Optimal: `<C-r>a<Esc>` (4 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'const API_URL = "https://api.example.com"',
          'const TIMEOUT = 5000',
        } },
      },
      expected_keystrokes = {
        {'ctrl','r'},
        {'a'},
        {'escape'},
      },
      filetype = 'javascript',
    },
    {
      instruction = 'The unnamed register contains "user_id". You need to build a SQL query. You are '
        .. 'in insert mode at the end of "WHERE ". Use `Ctrl-r "` to paste "user_id", then type '
        .. '` = 42` to finish the clause.',
      initial_content = {
        'SELECT * FROM users WHERE ',
      },
      initial_cursor = { 1, 26 },
      start_in_insert = true,
      setup_registers = { ['"'] = 'user_id' },
      par = 8,
      hints = {
        'Press `Ctrl-r "` to paste "user_id" from the unnamed register.',
        'Then type ` = 42` and press `<Esc>`.',
        'Optimal: `<C-r>" = 42<Esc>` (8 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'SELECT * FROM users WHERE user_id = 42',
        } },
      },
      expected_keystrokes = {
        {'ctrl','r'}, {'shift','\''},
        {'space'},
        {'='},
        {'space'},
        {'4'}, {'2'},
        {'escape'},
      },
      filetype = 'sql',
    },
    {
      instruction = 'You need to duplicate a variable name from line 1 into line 2. First, yank the '
        .. 'word "config" on line 1 with `yiw`. Then move to line 2, press `A` to append, type '
        .. '` = `, and paste with `Ctrl-r "` to get `local backup = config`.',
      initial_content = {
        'local config = load_settings()',
        'local backup',
      },
      initial_cursor = { 1, 7 },
      par = 13,
      hints = {
        'First yank the word under cursor: `yiw` yanks "config" into the unnamed register.',
        'Move to line 2 with `j`, press `A` to append at end, type ` = `, then `Ctrl-r "`.',
        'Optimal: `yiwjA = <C-r>"<Esc>` (13 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local config = load_settings()',
          'local backup = config',
        } },
      },
      expected_keystrokes = {
        {'y'}, {'i'}, {'w'},
        {'j'},
        {'shift','a'},
        {'space'},
        {'='},
        {'space'},
        {'ctrl','r'}, {'shift','\''},
        {'escape'},
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { '<C-r>', '<C-r><C-p>' },
  xp_base = 100,

  summary = {
    text = 'Pasting from registers in insert mode is one of the biggest time-savers for repetitive '
      .. 'editing. Instead of the Esc-p-i dance, `Ctrl-r "` or `Ctrl-r {register}` keeps you in flow. '
      .. 'Use `Ctrl-r Ctrl-p` when you need the text inserted literally without reformatting.',
    key_takeaways = {
      '`Ctrl-r "` is the fastest way to paste your last yank/delete while typing',
      'Named registers (`Ctrl-r a` through `Ctrl-r z`) let you build text from multiple sources',
      '`Ctrl-r Ctrl-p {reg}` inserts literally — preserves indentation exactly',
    },
    next_lesson = '4.4',
  },
}
