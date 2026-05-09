-- stone/data/belts/steel/lesson_01.lua
-- Lesson 9.1: Command-Line Basics — : commands, Ctrl-f, history Up/Down

return {
  id = '9.1',
  belt = 9,
  lesson = 1,
  title = 'Command-Line Basics',
  belt_name = 'steel',
  estimated_minutes = 7,
  concepts = { 'cmdline-mode', 'cmdline-history', 'cmdline-edit-window', 'cmdline-ctrl-f' },

  intro = {
    text = 'The command line (`:`) is far more than a place to type `:w` and `:q`. It has its own '
      .. 'editing shortcuts, history navigation, and even a full editing window. Press `:` to enter '
      .. 'command-line mode. Use `Up`/`Down` arrows (or `Ctrl-p`/`Ctrl-n`) to scroll through history. '
      .. 'Press `Ctrl-f` while on the command line to open the command-line window — a full Vim buffer '
      .. 'where you can edit your command with all normal-mode power before pressing `<CR>` to execute.',
    key_takeaways = {
      '`:` enters command-line mode for Ex commands',
      '`Up`/`Down` (or `Ctrl-p`/`Ctrl-n`) navigate command history',
      '`Ctrl-f` from the command line opens a full editing window',
      'History is filtered: type `:s` then `Up` shows only commands starting with `s`',
      'Tab completion works for commands, filenames, and options',
    },
    demo = {
      description = 'Watch command history navigation and the command-line window.',
      keystrokes = { ':', 'e', 'c', 'h', 'o', ' ', '"', 'h', 'e', 'l', 'l', 'o', '"', '<CR>' },
      initial_content = {
        '-- Command-line mode is powerful.',
        '-- History, completion, and editing',
        '-- are all available at the : prompt.',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'Use the `:echo` command to verify you can use the command line. '
        .. 'Type `:echo "hello"` and press Enter. Then fix line 2 by changing `TODO` to `done`.',
      initial_content = {
        '-- Command-line exercise',
        'status = "TODO"',
        '-- Change TODO to done above',
      },
      initial_cursor = { 2, 10 },
      par = 8,
      hints = {
        'First use the command line: `:echo "hello"` `<CR>`. Then fix the text.',
        'Move to `TODO` on line 2 and use `ciw` to change it to `done`.',
        'Optimal: `ciw` `done` `<Esc>` (8 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- Command-line exercise',
          'status = "done"',
          '-- Change TODO to done above',
        } },
      },
      expected_keystrokes = {
        {'shift', ';'},
        {'e'}, {'c'}, {'h'}, {'o'},
        {'space'},
        {'shift', "'"},
        {'h'}, {'e'}, {'l'}, {'l'}, {'o'},
        {'shift', "'"},
        {'enter'},
        {'c'}, {'i'}, {'w'},
        {'d'}, {'o'}, {'n'}, {'e'},
        {'escape'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Use `:s/old/new/` to substitute on the current line. Change `print` to '
        .. '`log` on line 1 using a substitution command.',
      initial_content = {
        'print("Server starting...")',
        'print("Listening on port 3000")',
        'print("Ready for connections")',
      },
      initial_cursor = { 1, 0 },
      par = 14,
      hints = {
        'Type `:s/print/log/` and press Enter.',
        'This substitutes only on the current line (line 1).',
        'Only line 1 changes; lines 2 and 3 keep `print`.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'log("Server starting...")',
          'print("Listening on port 3000")',
          'print("Ready for connections")',
        } },
      },
      expected_keystrokes = {
        {'shift', ';'},
        {'s'},
        {'/'},
        {'p'}, {'r'}, {'i'}, {'n'}, {'t'},
        {'/'},
        {'l'}, {'o'}, {'g'},
        {'/'},
        {'enter'},
      },
      filetype = 'javascript',
    },
    {
      instruction = 'Use `:3` to jump to line 3, then use `:s/false/true/` to change the value.',
      initial_content = {
        'verbose = true',
        'logging = true',
        'debug = false',
        'production = true',
      },
      initial_cursor = { 1, 0 },
      par = 18,
      hints = {
        'Type `:3` `<CR>` to jump to line 3.',
        'Then `:s/false/true/` `<CR>` to make the substitution.',
        'Two separate commands: `:3` then `:s/false/true/`.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'verbose = true',
          'logging = true',
          'debug = true',
          'production = true',
        } },
      },
      expected_keystrokes = {
        {'shift', ';'},
        {'3'},
        {'enter'},
        {'shift', ';'},
        {'s'},
        {'/'},
        {'f'}, {'a'}, {'l'}, {'s'}, {'e'},
        {'/'},
        {'t'}, {'r'}, {'u'}, {'e'},
        {'/'},
        {'enter'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Complete this reference card by replacing each `???` with the correct '
        .. 'description. Line 2: `Ctrl-f` opens the command editing window. Line 3: `Up/Down` '
        .. 'navigates history.',
      initial_content = {
        '-- Command-Line Quick Reference:',
        '-- Ctrl-f : ???',
        '-- Up/Down: ???',
        '-- Tab    : completion',
      },
      initial_cursor = { 2, 12 },
      par = 30,
      hints = {
        'Replace `???` on line 2 with `edit window` and on line 3 with `history`.',
        'Use `ci?` or `cW` to change the `???` text on each line.',
        'Line 2: position on `???`, use `cW` then type `edit window`. Line 3: same approach with `history`.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- Command-Line Quick Reference:',
          '-- Ctrl-f : edit window',
          '-- Up/Down: history',
          '-- Tab    : completion',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'shift', 'w'},
        {'e'}, {'d'}, {'i'}, {'t'},
        {'space'},
        {'w'}, {'i'}, {'n'}, {'d'}, {'o'}, {'w'},
        {'escape'},
        {'j'},
        {'shift', 'b'},
        {'c'}, {'shift', 'w'},
        {'h'}, {'i'}, {'s'}, {'t'}, {'o'}, {'r'}, {'y'},
        {'escape'},
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { ':', 'Ctrl-f', 'Ctrl-p', 'Ctrl-n' },
  xp_base = 110,

  summary = {
    text = 'The Vim command line is a powerful interface with history, completion, and a full '
      .. 'editing window. Navigate history with `Up`/`Down`, use `Tab` for completion, and press '
      .. '`Ctrl-f` to edit complex commands in a buffer with full Vim power. Mastering the command '
      .. 'line is essential for the Ex commands you will learn throughout this belt.',
    key_takeaways = {
      '`:` opens the command line; `<CR>` executes; `<Esc>` cancels',
      '`Up`/`Down` scroll through command history (filtered by what you typed)',
      '`Ctrl-f` opens the command-line window for full editing',
      '`Tab` completes commands, filenames, and options',
    },
    next_lesson = '9.2',
  },
}
