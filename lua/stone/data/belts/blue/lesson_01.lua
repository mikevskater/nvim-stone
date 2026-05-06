-- stone/data/belts/blue/lesson_01.lua
-- Lesson 5.1: Forward & Backward Search — /pattern ?pattern n N

return {
  id = '5.1',
  belt = 5,
  lesson = 1,
  title = 'Forward & Backward Search',
  belt_name = 'blue',
  estimated_minutes = 5,
  concepts = { 'forward-search', 'backward-search', 'search-next', 'search-prev' },

  intro = {
    text = 'Searching is one of the most powerful navigation tools in Vim. Press `/` to search '
      .. 'forward from your cursor, or `?` to search backward. After a search, `n` repeats the '
      .. 'search in the same direction, while `N` repeats it in the opposite direction. These '
      .. 'commands work with any pattern and let you jump instantly to distant parts of a file '
      .. 'without scrolling line by line.',
    key_takeaways = {
      '`/pattern<CR>` searches forward for the next occurrence of pattern',
      '`?pattern<CR>` searches backward for the previous occurrence',
      '`n` repeats the last search in the same direction',
      '`N` repeats the last search in the opposite direction',
    },
    demo = {
      description = 'Watch how `/` finds a function name forward, then `n` jumps to the next occurrence.',
      keystrokes = { '/', 'r', 'e', 'n', 'd', 'e', 'r', '<CR>', 'n', 'n' },
      initial_content = {
        'function setup()',
        '  local config = load_config()',
        '  render(config)',
        'end',
        '',
        'function update()',
        '  render(state)',
        'end',
        '',
        'function cleanup()',
        '  render(nil)',
        'end',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'Use `/` to search forward for the word `validate` and press Enter. '
        .. 'Your cursor should land on the first occurrence of `validate`.',
      initial_content = {
        'function process_order(data)',
        '  local cleaned = sanitize(data)',
        '  local result = validate(cleaned)',
        '  if result.ok then',
        '    return save_order(result.value)',
        '  end',
        '  return nil, result.error',
        'end',
      },
      initial_cursor = { 1, 0 },
      par = 10,
      hints = {
        'Type `/` to open the search prompt, then type the word you want to find.',
        'Type `/validate` and press `<CR>` to jump to the match.',
        'Optimal: `/validate<CR>` (10 keystrokes: /, v, a, l, i, d, a, t, e, Enter)',
      },
      validation = {
        { type = 'cursor_position', target = { 3, 17 } },
      },
      expected_keystrokes = {
        {'/'},
        {'v'}, {'a'}, {'l'}, {'i'}, {'d'}, {'a'}, {'t'}, {'e'},
        {'enter'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Your cursor is on the last line. Use `?` to search backward for `config` '
        .. 'and press Enter. Your cursor should land on the nearest `config` above.',
      initial_content = {
        'local config = {',
        '  host = "localhost",',
        '  port = 8080,',
        '  debug = false,',
        '}',
        '',
        'local server = create_server(config)',
        'server:listen(config.port)',
        'print("Server started")',
      },
      initial_cursor = { 9, 0 },
      par = 8,
      hints = {
        '`?` works like `/` but searches backward from the cursor position.',
        'Type `?config` and press `<CR>` to jump to the nearest `config` above.',
        'Optimal: `?config<CR>` (8 keystrokes: ?, c, o, n, f, i, g, Enter)',
      },
      validation = {
        { type = 'cursor_position', target = { 8, 14 } },
      },
      expected_keystrokes = {
        {'shift','/'},
        {'c'}, {'o'}, {'n'}, {'f'}, {'i'}, {'g'},
        {'enter'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Search forward for `error` with `/`, then press `n` twice to reach '
        .. 'the third occurrence. Your cursor should land on line 9.',
      initial_content = {
        'function handle_request(req)',
        '  if not req then',
        '    return error("bad request")',
        '  end',
        '  local result = parse(req)',
        '  if not result then',
        '    return error("parse failed")',
        '  end',
        '  return error("unknown issue")',
        'end',
      },
      initial_cursor = { 1, 0 },
      par = 9,
      hints = {
        'First search with `/error<CR>`, then use `n` to jump to subsequent matches.',
        'After `/error<CR>` lands on the first match, press `n` twice to reach the third.',
        'Optimal: `/error<CR>nn` (9 keystrokes: /, e, r, r, o, r, Enter, n, n)',
      },
      validation = {
        { type = 'cursor_position', target = { 9, 9 } },
      },
      expected_keystrokes = {
        {'/'},
        {'e'}, {'r'}, {'r'}, {'o'}, {'r'},
        {'enter'},
        {'n'}, {'n'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Search forward for `return` with `/return<CR>`. You land on line 3. '
        .. 'Press `n` to advance to the next match on line 5. Now press `N` to '
        .. 'reverse direction and jump back to line 3.',
      initial_content = {
        'function validate(input)',
        '  if not input then',
        '    return false',
        '  end',
        '  return true',
        'end',
      },
      initial_cursor = { 1, 0 },
      par = 10,
      hints = {
        '`N` reverses the search direction — if you searched forward with `/`, `N` goes backward.',
        'After `/return<CR>n` puts you on line 5, press `N` to go back to line 3.',
        'Optimal: `/return<CR>nN` (10 keystrokes: /, r, e, t, u, r, n, Enter, n, N)',
      },
      validation = {
        { type = 'cursor_position', target = { 3, 4 } },
      },
      expected_keystrokes = {
        {'/'},
        {'r'}, {'e'}, {'t'}, {'u'}, {'r'}, {'n'},
        {'enter'},
        {'n'},
        {'shift','n'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Search forward for `TODO` with `/`, press Enter, then use `n` to jump '
        .. 'to the second TODO. Delete that entire line with `dd`. The second TODO comment '
        .. 'is on line 7.',
      initial_content = {
        'function init()',
        '  setup_logging()',
        '  -- TODO: add error handling',
        '  load_plugins()',
        '  register_commands()',
        '  start_server()',
        '  -- TODO: add graceful shutdown',
        '  print("ready")',
        'end',
      },
      initial_cursor = { 1, 0 },
      par = 9,
      hints = {
        'First find all TODOs with `/TODO<CR>`, then use `n` to move to the next one.',
        'After reaching the second TODO on line 7, press `dd` to delete the line.',
        'Optimal: `/TODO<CR>ndd` (9 keystrokes: /, T, O, D, O, Enter, n, d, d)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'function init()',
          '  setup_logging()',
          '  -- TODO: add error handling',
          '  load_plugins()',
          '  register_commands()',
          '  start_server()',
          '  print("ready")',
          'end',
        } },
      },
      expected_keystrokes = {
        {'/'},
        {'shift','t'}, {'shift','o'}, {'shift','d'}, {'shift','o'},
        {'enter'},
        {'n'},
        {'d'}, {'d'},
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { '/', '?', 'n', 'N' },
  xp_base = 100,

  summary = {
    text = 'Forward search with `/` and backward search with `?` give you instant jumps to any '
      .. 'text in the file. Combined with `n` and `N` to repeat the search, you can quickly '
      .. 'navigate through all occurrences of a pattern without touching the mouse.',
    key_takeaways = {
      '`/pattern<CR>` for forward search, `?pattern<CR>` for backward search',
      '`n` repeats the last search in the same direction, `N` reverses it',
      'Combine search with editing commands like `dd` for efficient workflows',
    },
    next_lesson = '5.2',
  },
}
