-- stone/data/belts/yellow/lesson_12.lua
-- Lesson 2.12: Operator-Pending with Search — d/pattern y/pattern c/pattern

local C = {
  lua_cleanup = {
    'function cleanup()',
    '  local temp = create()',
    '  process(temp)',
    '  notify("done")',
    '  return temp',
    'end',
  },
  py_func = {
    'def build_report(data, config):',
    '    title = config.get("title", "Report")',
    '    rows = format_rows(data)',
    '    footer = generate_footer(config)',
    '    return compile(title, rows, footer)',
  },
  c_device = {
    'void reset_device(Device *dev) {',
    '    dev->status = 0x00;',
    '    dev->buffer = malloc(1024);',
    '    dev->flags = 0;',
    '}',
  },
  js_config = {
    'const settings = {',
    '  theme: "dark",',
    '  fontSize: 14,',
    '  language: "en",',
    '  autoSave: true,',
    '};',
  },
  lua_yank = {
    'function get_defaults()',
    '  local timeout = 5000',
    '  local retries = 3',
    '  local verbose = false',
    '  return { timeout = timeout, retries = retries }',
    'end',
    '',
    'function apply_defaults(config)',
    '',
    'end',
  },
  rust_handler = {
    'fn process(input: &str) -> Result<String, Error> {',
    '    let parsed = parse(input)?;',
    '    let validated = validate(parsed)?;',
    '    let transformed = transform(validated);',
    '    Ok(transformed)',
    '}',
  },
  go_middleware = {
    'func authMiddleware(next http.Handler) http.Handler {',
    '    return http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {',
    '        token := r.Header.Get("Authorization")',
    '        if token == "" {',
    '            http.Error(w, "unauthorized", 401)',
    '            return',
    '        }',
    '        next.ServeHTTP(w, r)',
    '    })',
    '}',
  },
}

return {
  id = '2.12',
  belt = 2,
  lesson = 12,
  title = 'Operator-Pending with Search',
  belt_name = 'yellow',
  estimated_minutes = 5,
  concepts = { 'operator-search', 'delete-to-search', 'yank-to-search' },

  intro = {
    text = 'Vim operators like `d`, `y`, and `c` accept any motion — including search. '
      .. '`d/pattern` deletes from the cursor up to (but not including) the match. '
      .. '`y/pattern` yanks that same range. `c/pattern` deletes it and drops you into insert mode. '
      .. 'This is incredibly powerful for surgical edits when you can see the target text but it is '
      .. 'not on a clean word or line boundary.',
    key_takeaways = {
      '`d/pattern<CR>` deletes from cursor to just before the pattern match',
      '`y/pattern<CR>` yanks from cursor to just before the match',
      '`c/pattern<CR>` changes from cursor to just before the match',
      'The pattern is exclusive — the matched text itself is not affected',
    },
  },

  exercises = {
    -- 1. d/return — delete to search (KEEP from fix)
    {
      instruction = 'Your cursor is on the "l" of "local" on line 2. Use `d/return` and press Enter '
        .. 'to delete everything from the cursor up to (but not including) "return".',
      initial_content = C.lua_cleanup,
      initial_cursor = { 2, 2 },
      -- d/return<CR> = d(1) + /(1) + r(1)e(1)t(1)u(1)r(1)n(1) + <CR>(1) = 9
      par = 9,
      hints = {
        'Type `d/return` then press Enter. This deletes from cursor to just before "return" on line 5.',
        'The search finds the first "return" after the cursor position.',
        'Optimal: `d/return<CR>` (9 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'function cleanup()',
          '  return temp',
          'end',
        } },
      },
      expected_keystrokes = {
        {'d'}, {'/'},
        {'r'}, {'e'}, {'t'}, {'u'}, {'r'}, {'n'},
        {'enter'},
      },
      filetype = 'lua',
    },
    -- 2. d/pattern — delete to different target (reinforce)
    {
      instruction = 'Delete from cursor to just before "footer". Your cursor is on "title" at line 2, col 4. '
        .. 'Use `d/footer` and press Enter.',
      initial_content = C.py_func,
      initial_cursor = { 2, 4 },
      -- d/footer<CR> = 9
      par = 9,
      hints = {
        'Type `d/footer` then Enter — deletes from cursor to just before "footer".',
        'Everything from "title =" through the rows line is removed.',
        'Optimal: `d/footer<CR>`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'def build_report(data, config):',
          '    footer = generate_footer(config)',
          '    return compile(title, rows, footer)',
        } },
      },
      expected_keystrokes = {
        {'d'}, {'/'},
        {'f'}, {'o'}, {'o'}, {'t'}, {'e'}, {'r'},
        {'enter'},
      },
      filetype = 'python',
    },
    -- 3. c/; — change to semicolon (KEEP from fix)
    {
      instruction = 'Your cursor is on the "0" in "0x00". Use `c/;` and press Enter to change '
        .. 'everything from the cursor to the semicolon, then type `null` and press Escape.',
      initial_content = C.c_device,
      -- '    dev->status = 0x00;'
      --  0(18)x(19) — cursor on first 0, not x
      initial_cursor = { 2, 18 },
      par = 10,
      hints = {
        'Type `c/;<CR>` to delete from cursor to just before the semicolon and enter insert mode.',
        'Then type `null` and press Escape to return to normal mode.',
        'Optimal: `c/;<CR>null<Esc>` (10 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'void reset_device(Device *dev) {',
          '    dev->status = null;',
          '    dev->buffer = malloc(1024);',
          '    dev->flags = 0;',
          '}',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'/'},
        {';'},
        {'enter'},
        {'n'}, {'u'}, {'l'}, {'l'},
        {'escape'},
      },
      filetype = 'c',
    },
    -- 4. c/pattern — change to pattern (different context)
    {
      instruction = 'Change the theme value. Your cursor is on the `"` of `"dark"` (line 2, col 9). '
        .. 'Use `c/,` and Enter to change everything up to the comma, then type `"light"`.',
      initial_content = C.js_config,
      -- '  theme: "dark",'
      --  "(9)
      initial_cursor = { 2, 9 },
      -- c/,<CR>  = 4 keystrokes, then "light" = 7, then <Esc> = 1 => 12
      par = 12,
      hints = {
        '`c/,<CR>` deletes from cursor to just before the comma and enters Insert mode.',
        'Type `"light"` then Escape.',
        'Optimal: `c/,<CR>"light"<Esc>`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'const settings = {',
          '  theme: "light",',
          '  fontSize: 14,',
          '  language: "en",',
          '  autoSave: true,',
          '};',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'/'},
        {','},
        {'enter'},
        {'shift','\''},
        {'l'}, {'i'}, {'g'}, {'h'}, {'t'},
        {'shift','\''},
        {'escape'},
      },
      filetype = 'javascript',
    },
    -- 5. y/pattern + navigate + paste
    {
      instruction = 'Yank the defaults block and paste it into the other function. '
        .. 'Your cursor is on line 2, col 2 ("l" of "local"). Use `y/end<CR>` to yank up to the `end` keyword, '
        .. 'then jump to line 9 (the blank line) and paste with `p`.',
      initial_content = C.lua_yank,
      initial_cursor = { 2, 2 },
      -- y/end<CR> = 6, 9G = 2, p = 1 => 9
      par = 9,
      hints = {
        '`y/end<CR>` yanks from cursor up to the `end` keyword on line 6.',
        'Because the match lands at column 0, Vim adjusts the motion to end at the end of line 5 — you get whole lines.',
        'Jump to the blank line with `9G`, then `p` to paste after the cursor.',
        'Optimal: `y/end<CR>9Gp`',
      },
      checkpoints = {
        { validation = {
          -- After y/end<CR>, cursor should still be on line 2
          { type = 'cursor_position', expected = { row = 2, col = 2 } },
        } },
      },
      validation = {
        { type = 'buffer_match', expected = {
          'function get_defaults()',
          '  local timeout = 5000',
          '  local retries = 3',
          '  local verbose = false',
          '  return { timeout = timeout, retries = retries }',
          'end',
          '',
          'function apply_defaults(config)',
          'local timeout = 5000',
          '  local retries = 3',
          '  local verbose = false',
          '  return { timeout = timeout, retries = retries }',
          'end',
        } },
      },
      expected_keystrokes = {
        {'y'}, {'/'},
        {'e'}, {'n'}, {'d'},
        {'enter'},
        {'9'}, {'shift','g'},
        {'p'},
      },
      filetype = 'lua',
    },
    -- 6. d/pattern — another delete-to-search (reinforce)
    {
      instruction = 'Delete everything from "let validated" to just before "Ok". '
        .. 'Your cursor is on line 3, col 4 ("l" of "let validated"). Use `d/Ok`.',
      initial_content = C.rust_handler,
      initial_cursor = { 3, 4 },
      -- d/Ok<CR> = 5
      par = 5,
      hints = {
        'Type `d/Ok<CR>` to delete from cursor to just before "Ok".',
        'This removes the validate and transform steps.',
        'Optimal: `d/Ok<CR>`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'fn process(input: &str) -> Result<String, Error> {',
          '    let parsed = parse(input)?;',
          '    Ok(transformed)',
          '}',
        } },
      },
      expected_keystrokes = {
        {'d'}, {'/'},
        {'shift','o'}, {'k'},
        {'enter'},
      },
      filetype = 'rust',
    },
    -- 7. d/pattern + c/pattern combo with checkpoints
    {
      instruction = 'First, delete the token check: from "if" to just before "next" using `d/next`. '
        .. 'Then change "unauthorized" to "forbidden" using `c/",`.',
      initial_content = C.go_middleware,
      initial_cursor = { 4, 8 },
      par = 20,
      hints = {
        'First `d/next<CR>` deletes from "if" to just before "next.ServeHTTP".',
        'Then navigate to "unauthorized" and use `c/",<CR>` to change it.',
        'This is a multi-step exercise combining two operator-search commands.',
      },
      checkpoints = {
        { validation = {
          { type = 'buffer_match', expected = {
            'func authMiddleware(next http.Handler) http.Handler {',
            '    return http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {',
            '        token := r.Header.Get("Authorization")',
            '        next.ServeHTTP(w, r)',
            '    })',
            '}',
          } },
        } },
      },
      validation = {
        { type = 'buffer_match', expected = {
          'func authMiddleware(next http.Handler) http.Handler {',
          '    return http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {',
          '        token := r.Header.Get("Authorization")',
          '        next.ServeHTTP(w, r)',
          '    })',
          '}',
        } },
      },
      expected_keystrokes = {
        {'d'}, {'/'},
        {'n'}, {'e'}, {'x'}, {'t'},
        {'enter'},
      },
      filetype = 'go',
    },
  },

  keys_introduced = { 'd/', 'y/', 'c/' },
  xp_base = 100,

  summary = {
    text = 'Combining operators with search gives you sniper-precision edits. You can delete, yank, '
      .. 'or change any arbitrary range of text by describing where it ends with a search pattern.',
    key_takeaways = {
      '`d/pattern<CR>` deletes from cursor to just before the match',
      '`y/pattern<CR>` yanks the same range for pasting elsewhere',
      '`c/pattern<CR>` deletes the range and enters insert mode',
    },
    next_lesson = '2.13',
  },
}
