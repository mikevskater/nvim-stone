-- stone/data/belts/purple/lesson_04.lua
-- Lesson 6.4: Special Registers: Read-Only — ". ": "% "#

return {
  id = '6.4',
  belt = 6,
  lesson = 4,
  title = 'Special Registers: Read-Only',
  belt_name = 'purple',
  estimated_minutes = 5,
  concepts = { 'last-insert-register', 'last-command-register', 'filename-register', 'alternate-file-register' },

  intro = {
    text = 'Vim maintains several read-only registers that capture useful context automatically. '
      .. '`".` holds the last text you inserted. `":` holds the last Ex command you ran. '
      .. '`"%` holds the current filename. `"#` holds the alternate (previous) filename. '
      .. 'You cannot write to these registers, but you can paste from them with `p` or '
      .. 'insert them with `Ctrl-r` in insert mode. These registers are especially handy '
      .. 'for repeating recently typed text or referencing filenames inline.',
    key_takeaways = {
      '`".` — last inserted text (read-only)',
      '`":` — last Ex command (read-only)',
      '`"%` — current filename (read-only)',
      '`"#` — alternate filename (read-only)',
      'Paste with `".p` or insert with `Ctrl-r .` in insert mode',
    },
    demo = {
      description = 'Watch how ". captures inserted text and can be pasted elsewhere.',
      keystrokes = { 'A', ' ', '/', '/', ' ', 'f', 'i', 'x', 'e', 'd', '<Esc>', 'j', 'A', '<C-r>', '.' },
      initial_content = {
        'validate_input()',
        'process_data()',
        'send_response()',
      },
      initial_cursor = { 1, 15 },
    },
  },

  exercises = {
    {
      instruction = 'Go to the end of line 1, enter insert mode with `A`, type ` -- updated` '
        .. 'and press `<Esc>`. Then move to line 3, go to end of line with `A`, and paste '
        .. 'the last inserted text with `Ctrl-r .` then `<Esc>`.',
      initial_content = {
        'setup_logging()',
        'init_database()',
        'start_server()',
      },
      initial_cursor = { 1, 0 },
      par = 21,
      hints = {
        '`".` holds whatever you last typed in insert mode.',
        '`A` appends at end of line. Type ` -- updated`, press `<Esc>`. Move to line 3, `A`, `<C-r>.`, `<Esc>`.',
        'The text ` -- updated` typed on line 1 is automatically captured in `".`.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'setup_logging() -- updated',
          'init_database()',
          'start_server() -- updated',
        } },
      },
      expected_keystrokes = {
        {'shift', 'a'},
        {'space'}, {'-'}, {'-'}, {'space'},
        {'u'}, {'p'}, {'d'}, {'a'}, {'t'}, {'e'}, {'d'},
        {'escape'},
        {'j'}, {'j'},
        {'shift', 'a'},
        {'ctrl', 'r'}, {'.'},
        {'escape'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Type `:echo "hello"` and press Enter (this runs the command). Now open '
        .. 'a new line below with `o`, and paste the last command using `Ctrl-r :` then `<Esc>`. '
        .. 'The `":` register captured the Ex command you just ran.',
      initial_content = {
        '-- Recent commands:',
      },
      initial_cursor = { 1, 0 },
      par = 16,
      hints = {
        'First run `:echo "hello"<CR>`. The `":` register now holds `echo "hello"`.',
        'Then `o` to open a new line, `<C-r>:` to insert the last command, `<Esc>`.',
        'Note: `":` does not include the leading colon.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- Recent commands:',
          'echo "hello"',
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
        {'o'},
        {'ctrl', 'r'}, {'shift', ';'},
        {'escape'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Insert the current filename into the buffer. Go to line 2, enter insert '
        .. 'mode with `A`, type `: `, then press `Ctrl-r %` to insert the filename, then `<Esc>`. '
        .. 'The `"%` register always holds the current file\'s name.',
      initial_content = {
        '-- Module information',
        '-- File',
      },
      initial_cursor = { 2, 0 },
      par = 8,
      hints = {
        '`Ctrl-r %` in insert mode inserts the current filename.',
        '`A` to append at end of line 2, type `: `, then `<C-r>%`, `<Esc>`.',
        'The filename will be whatever Vim shows for the current buffer.',
      },
      validation = {
        { type = 'regex_match', pattern = '-- File: .+' },
      },
      expected_keystrokes = {
        {'shift', 'a'},
        {'shift', ';'},
        {'space'},
        {'ctrl', 'r'}, {'shift', '5'},
        {'escape'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'The `".` register is great for repeating inserted text. Go to line 1, '
        .. 'use `cw` to change the word `old` to `new`, press `<Esc>`. Move to line 3, '
        .. 'position on `old`, and paste the last insert with `ciw<C-r>.<Esc>` to replace it.',
      initial_content = {
        'local old_config = load("old")',
        'local backup = load("backup")',
        'local old_data = load("old")',
      },
      initial_cursor = { 1, 25 },
      par = 14,
      hints = {
        '`cw` changes from cursor to end of word. Type `new` then `<Esc>` — `".` now holds `new`.',
        'Move to line 3 with `jj`, find `old` inside quotes, `ciw<C-r>.<Esc>` replaces it.',
        'Alternative approach: use `cw` then `<C-r>.` to repeat the same inserted text.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local old_config = load("new")',
          'local backup = load("backup")',
          'local old_data = load("new")',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'w'},
        {'n'}, {'e'}, {'w'},
        {'escape'},
        {'j'}, {'j'},
        {'c'}, {'i'}, {'w'},
        {'ctrl', 'r'}, {'.'},
        {'escape'},
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { '".', '":', '"%', '"#' },
  xp_base = 110,

  summary = {
    text = 'Read-only registers give you automatic access to recently used text and context. '
      .. '`".` (last insert) is especially useful for repeating typed text without macros. '
      .. '`":` (last command) lets you document or reuse Ex commands. `"%` and `"#` provide '
      .. 'the current and alternate filenames — handy for comments, logs, or scripting.',
    key_takeaways = {
      '`".` holds last inserted text — paste with `".p` or `Ctrl-r .` in insert mode',
      '`":` holds last Ex command — useful for documenting what you just ran',
      '`"%` is current filename, `"#` is the alternate file',
    },
    next_lesson = '6.5',
  },
}
