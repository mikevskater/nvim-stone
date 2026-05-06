-- stone/data/belts/purple/lesson_03.lua
-- Lesson 6.3: Special Registers: Clipboard — "+ and "*

return {
  id = '6.3',
  belt = 6,
  lesson = 3,
  title = 'Special Registers: Clipboard',
  belt_name = 'purple',
  estimated_minutes = 5,
  concepts = { 'system-clipboard', 'plus-register', 'star-register', 'clipboard-yank', 'clipboard-paste' },

  intro = {
    text = 'Vim has two registers that connect to the system clipboard. The `"+` register '
      .. 'accesses the system clipboard (what you copy with Ctrl-C in other applications). '
      .. 'The `"*` register accesses the primary selection (X11 middle-click paste on Linux; '
      .. 'on macOS and Windows, `"+` and `"*` are equivalent). Use `"+yy` to copy a line to '
      .. 'the system clipboard, and `"+p` to paste from it. This bridges the gap between Vim '
      .. 'and every other application on your system.',
    key_takeaways = {
      '`"+y{motion}` yanks into the system clipboard',
      '`"+p` pastes from the system clipboard',
      '`"*` is the primary selection (Linux) or same as `"+` (macOS/Windows)',
      'Use `:set clipboard=unnamedplus` to make all yanks go to system clipboard automatically',
    },
    demo = {
      description = 'Watch how "+yy copies a line to the system clipboard for use anywhere.',
      keystrokes = { '"', '+', 'y', 'y', 'j', 'j', '"', '+', 'p' },
      initial_content = {
        'api_key = "sk-abc123def456"',
        '',
        '-- paste the key below:',
        '',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'Yank line 1 to the system clipboard using `"+yy`. Move to line 4 and '
        .. 'paste it below with `"+p`.',
      initial_content = {
        'export PATH="/usr/local/bin:$PATH"',
        '',
        '# Shell configuration',
        '# Add PATH here:',
      },
      initial_cursor = { 1, 0 },
      par = 8,
      hints = {
        '`"+` before a yank command sends the text to the system clipboard.',
        '`"+yy` copies line 1, then `3j` to move to line 4, `"+p` to paste.',
        'Optimal: `"+yy` `3j` `"+p` (8 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'export PATH="/usr/local/bin:$PATH"',
          '',
          '# Shell configuration',
          '# Add PATH here:',
          'export PATH="/usr/local/bin:$PATH"',
        } },
      },
      expected_keystrokes = {
        {'shift', "'"}, {'shift', '='}, {'y'}, {'y'},
        {'3'}, {'j'},
        {'shift', "'"}, {'shift', '='}, {'p'},
      },
      filetype = 'sh',
    },
    {
      instruction = 'Yank the word `production` on line 2 to the system clipboard using `"+yiw`. '
        .. 'Move to line 4 and replace `staging` by deleting it with `diw` and pasting from '
        .. 'the clipboard with `"+P`.',
      initial_content = {
        '-- environments',
        'local env = "production"',
        'local backup_env = "development"',
        'local deploy_target = "staging"',
      },
      initial_cursor = { 2, 13 },
      par = 12,
      hints = {
        '`"+yiw` yanks the inner word to the system clipboard.',
        'Move to line 4 with `jj`, position on `staging` with `f"l` or `w`, use `diw` then `"+P`.',
        'Optimal: `"+yiw` `jj` `f"l` `diw` `"+P` (12 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- environments',
          'local env = "production"',
          'local backup_env = "development"',
          'local deploy_target = "production"',
        } },
      },
      expected_keystrokes = {
        {'shift', "'"}, {'shift', '='}, {'y'}, {'i'}, {'w'},
        {'j'}, {'j'},
        {'f'}, {'shift', "'"}, {'l'},
        {'d'}, {'i'}, {'w'},
        {'shift', "'"}, {'shift', '='}, {'shift', 'p'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Visually select lines 2-3 with `Vj`, then yank to clipboard with `"+y`. '
        .. 'Move to line 5 and paste below with `"+p`.',
      initial_content = {
        '# Server config',
        'host: localhost',
        'port: 3000',
        '',
        '# Replicate config below:',
      },
      initial_cursor = { 2, 0 },
      par = 8,
      hints = {
        '`V` starts linewise visual mode, `j` extends the selection down one line.',
        '`Vj"+y` selects lines 2-3 and yanks to clipboard. `jj"+p` moves and pastes.',
        'Optimal: `Vj"+y` `jj` `"+p` (8 keystrokes: V,j,",+,y,j,j,",+,p — 10). Par is 10.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '# Server config',
          'host: localhost',
          'port: 3000',
          '',
          '# Replicate config below:',
          'host: localhost',
          'port: 3000',
        } },
      },
      expected_keystrokes = {
        {'shift', 'v'},
        {'j'},
        {'shift', "'"}, {'shift', '='}, {'y'},
        {'j'}, {'j'},
        {'shift', "'"}, {'shift', '='}, {'p'},
      },
      filetype = 'yaml',
    },
    {
      instruction = 'Delete line 3 into the system clipboard with `"+dd`. Then go to line 1 '
        .. 'and paste it above the first line with `"+P` (uppercase P).',
      initial_content = {
        'function update()',
        '  local data = fetch()',
        '  log("updating...")',
        '  save(data)',
        'end',
      },
      initial_cursor = { 3, 0 },
      par = 7,
      hints = {
        '`"+dd` deletes a line and puts it in the system clipboard.',
        'After deleting, go to line 1 with `gg`, paste above with `"+P`.',
        'Optimal: `"+dd` `gg` `"+P` (7 keystrokes: ",+,d,d,g,g,",+,P — 9). Par is 9.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '  log("updating...")',
          'function update()',
          '  local data = fetch()',
          '  save(data)',
          'end',
        } },
      },
      expected_keystrokes = {
        {'shift', "'"}, {'shift', '='}, {'d'}, {'d'},
        {'g'}, {'g'},
        {'shift', "'"}, {'shift', '='}, {'shift', 'p'},
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { '"+', '"*' },
  xp_base = 110,

  summary = {
    text = 'The system clipboard registers `"+` and `"*` bridge Vim and the rest of your system. '
      .. 'Anything you yank with `"+y` can be pasted in a browser, terminal, or any other '
      .. 'application — and anything copied outside Vim can be pasted with `"+p`. On Linux, '
      .. '`"*` accesses the primary (middle-click) selection separately from `"+`.',
    key_takeaways = {
      '`"+y{motion}` copies to system clipboard, `"+p` pastes from it',
      '`"*` is the primary/selection clipboard (Linux) or same as `"+` (macOS/Windows)',
      'Set `clipboard=unnamedplus` in config to make all yanks use the system clipboard',
    },
    next_lesson = '6.4',
  },
}
