-- stone/data/belts/orange/lesson_11.lua
-- Lesson 3.11: Combining Everything — ci" da{ yi( gUiw >ap

local C = {
  js_config = {
    'const config = {',
    '  endpoint: "/api/v1/accounts",',
    '  timeout: 5000,',
    '};',
  },
  rust_funcs = {
    'fn process_request(req: &Request) -> Response {',
    '    validate(req);',
    '    handle(req)',
    '}',
    '',
    'fn debug_log(msg: &str) {',
    '    eprintln!("[DEBUG] {}", msg);',
    '    log_to_file(msg);',
    '}',
    '',
    'fn send_response(res: Response) {',
    '    res.send();',
    '}',
  },
  py_config = {
    'max_retries = 5',
    'timeout_ms = 3000',
    'base_url = "https://api.example.com"',
  },
  py_discount = {
    'def calculate_discount(price, membership):',
    'base = price * 0.10',
    'if membership == "gold":',
    '    base *= 2',
    'return price - base',
    '',
    'def apply_tax(total):',
    '    return total * 1.08',
  },
  go_handler = {
    'func HandleRequest(w http.ResponseWriter, r *http.Request) {',
    '\tlog.Println("incoming request")',
    '\tdata, err := parseBody(r)',
    '\tif err != nil {',
    '\t\treturn',
    '\t}',
    '\trender(w, data)',
    '}',
  },
  lua_opts = {
    'local opts = {',
    '  verbose = true,',
    '  logfile = "/tmp/debug.log",',
    '  level = "info",',
    '}',
  },
  html_card = {
    '<div class="card">',
    '  <h3>Old Title</h3>',
    '  <p>Old description goes here.</p>',
    '</div>',
  },
  ts_type = {
    'type User = {',
    '  id: number;',
    '  name: string;',
    '};',
  },
}

return {
  id = '3.11',
  belt = 3,
  lesson = 11,
  title = 'Combining Everything',
  belt_name = 'orange',
  estimated_minutes = 6,
  concepts = { 'operator-text-object-combos', 'composable-editing' },

  intro = {
    text = 'Every operator you know (`c`, `d`, `y`, `gU`, `>`) combines with every text object '
      .. 'and motion you know. This is the composability that makes Vim so powerful: learn 5 operators '
      .. 'and 10 text objects and you have 50 commands. In this lesson you will chain operators with '
      .. 'text objects in realistic editing scenarios — changing quoted strings with `ci"`, deleting '
      .. 'code blocks with `da{`, uppercasing words with `gUiw`, and indenting paragraphs with `>ap`.',
    key_takeaways = {
      '`ci"` changes the contents inside double quotes without touching the quotes',
      '`da{` deletes a `{...}` block including the braces',
      '`yi(` yanks everything inside parentheses',
      '`gUiw` uppercases the word under the cursor',
      '`>ap` indents a paragraph (block of non-blank lines)',
    },
  },

  exercises = {
    -- 1. ci" — change string value
    {
      instruction = 'The API endpoint URL needs updating. Your cursor is inside the quoted string '
        .. 'on line 2. Use `ci"` to change the URL to `/api/v2/users` without touching the quotes.',
      initial_content = C.js_config,
      -- '  endpoint: "/api/v1/accounts",'
      --                 /(13)
      initial_cursor = { 2, 15 },
      par = 17,
      hints = {
        'You need to replace just the text between the double quotes.',
        '`ci"` deletes everything inside the nearest double quotes and enters Insert mode.',
        'Optimal: `ci"/api/v2/users<Esc>` (17 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'const config = {',
          '  endpoint: "/api/v2/users",',
          '  timeout: 5000,',
          '};',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'i'}, {'shift','\''},
        {'/'}, {'a'}, {'p'}, {'i'},
        {'/'}, {'v'}, {'2'},
        {'/'}, {'u'}, {'s'}, {'e'}, {'r'}, {'s'},
        {'escape'},
      },
      filetype = 'javascript',
    },
    -- 2. ci" — change nested string
    {
      instruction = 'Change the log level from `"info"` to `"debug"`. Your cursor is inside the '
        .. 'level string on line 4. Use `ci"` to rewrite it.',
      initial_content = C.lua_opts,
      -- '  level = "info",'
      --            i(11)
      initial_cursor = { 4, 11 },
      par = 9,
      hints = {
        '`ci"` replaces the contents of the current quoted string.',
        'Type `debug` and press Esc.',
        'Optimal: `ci"debug<Esc>` (9 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local opts = {',
          '  verbose = true,',
          '  logfile = "/tmp/debug.log",',
          '  level = "debug",',
          '}',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'i'}, {'shift','\''},
        {'d'}, {'e'}, {'b'}, {'u'}, {'g'},
        {'escape'},
      },
      filetype = 'lua',
    },
    -- 3. da{ — delete entire block
    {
      instruction = 'The `debug_log` function is no longer needed. Your cursor is inside '
        .. 'the function body on line 7. Use `da{` to delete the entire brace block — '
        .. 'since the braces span multiple lines, Vim removes all four lines at once.',
      initial_content = C.rust_funcs,
      initial_cursor = { 7, 4 },
      par = 3,
      hints = {
        '`da{` deletes the curly brace block including the braces themselves.',
        'When braces span multiple lines, Vim operates linewise — deleting entire lines.',
        'Optimal: `da{` (3 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'fn process_request(req: &Request) -> Response {',
          '    validate(req);',
          '    handle(req)',
          '}',
          '',
          '',
          'fn send_response(res: Response) {',
          '    res.send();',
          '}',
        } },
      },
      expected_keystrokes = {
        {'d'}, {'a'}, {'shift','['},
      },
      filetype = 'rust',
    },
    -- 4. di{ — clear braces, keep them
    {
      instruction = 'Clear the TypeScript type body, leaving just `type User = { };`. Your cursor '
        .. 'is inside the braces. Use `di{` to clear the inner contents.',
      initial_content = C.ts_type,
      initial_cursor = { 2, 2 },
      par = 3,
      hints = {
        '`di{` deletes the content between the braces but keeps the braces themselves.',
        'Since the braces span multiple lines, the deletion is linewise.',
        'Optimal: `di{` (3 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'type User = {',
          '};',
        } },
      },
      expected_keystrokes = {
        {'d'}, {'i'}, {'shift','['},
      },
      filetype = 'typescript',
    },
    -- 5. gUiW — uppercase a WORD
    {
      instruction = 'The constant name `max_retries` should be UPPERCASED to follow convention. '
        .. 'Your cursor is on the "m" of "max_retries" on line 1. Use `gUiW` to uppercase the '
        .. 'entire WORD (including the underscore).',
      initial_content = C.py_config,
      initial_cursor = { 1, 0 },
      par = 4,
      hints = {
        '`gU` is the uppercase operator — it needs a motion or text object.',
        '`iW` targets the inner WORD (non-blank sequence including underscores).',
        'Optimal: `gUiW` (4 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'MAX_RETRIES = 5',
          'timeout_ms = 3000',
          'base_url = "https://api.example.com"',
        } },
      },
      expected_keystrokes = {
        {'g'}, {'shift','u'}, {'i'}, {'shift','w'},
      },
      filetype = 'python',
    },
    -- 6. ~ — toggle single char case
    {
      instruction = 'The function `HandleRequest` should start with a lowercase letter. '
        .. 'Your cursor is on the "H" of "HandleRequest". Use `~` to toggle just that one character.',
      initial_content = C.go_handler,
      -- 'func HandleRequest(...) {'
      --       H(5)
      initial_cursor = { 1, 5 },
      par = 1,
      hints = {
        '`~` toggles the case of the character under the cursor and advances.',
        'A single `~` turns `H` into `h`.',
        'Optimal: `~` (1 keystroke)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'func handleRequest(w http.ResponseWriter, r *http.Request) {',
          '\tlog.Println("incoming request")',
          '\tdata, err := parseBody(r)',
          '\tif err != nil {',
          '\t\treturn',
          '\t}',
          '\trender(w, data)',
          '}',
        } },
      },
      expected_keystrokes = {
        {'shift','`'},
      },
      filetype = 'go',
    },
    -- 7. >ip — indent paragraph
    {
      instruction = 'The function body needs one more level of indentation. Your cursor is on line 2. '
        .. 'Use `>ip` to indent the inner paragraph (all contiguous non-blank lines).',
      initial_content = C.py_discount,
      initial_cursor = { 2, 0 },
      par = 3,
      hints = {
        '`>` is the indent operator — combine it with a text object to indent multiple lines.',
        '`ip` selects the inner paragraph — all consecutive non-blank lines around the cursor.',
        'Optimal: `>ip` (3 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'def calculate_discount(price, membership):',
          '    base = price * 0.10',
          '    if membership == "gold":',
          '        base *= 2',
          '    return price - base',
          '',
          'def apply_tax(total):',
          '    return total * 1.08',
        } },
      },
      expected_keystrokes = {
        {'shift','.'}, {'i'}, {'p'},
      },
      filetype = 'python',
    },
    -- 8. cit — change HTML tag content
    {
      instruction = 'Change the card title from "Old Title" to "Getting Started". Your cursor is '
        .. 'on line 2 inside the h3 tag. Use `cit` to replace the inner tag content.',
      initial_content = C.html_card,
      -- '  <h3>Old Title</h3>'
      --        O(6)
      initial_cursor = { 2, 6 },
      par = 19,
      hints = {
        '`cit` changes the text between the opening and closing tags.',
        'Type the new title and press Esc.',
        'Optimal: `citGetting Started<Esc>` (19 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '<div class="card">',
          '  <h3>Getting Started</h3>',
          '  <p>Old description goes here.</p>',
          '</div>',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'i'}, {'t'},
        {'shift','g'}, {'e'}, {'t'}, {'t'}, {'i'}, {'n'}, {'g'},
        {'space'},
        {'shift','s'}, {'t'}, {'a'}, {'r'}, {'t'}, {'e'}, {'d'},
        {'escape'},
      },
      filetype = 'html',
    },
  },

  keys_introduced = { 'ci"', 'da{', 'yi(', 'gUiw', '>ap' },
  xp_base = 120,

  summary = {
    text = 'You have seen how operators and text objects combine freely. Every new operator you learn '
      .. 'multiplies with every text object you already know. This composability is the heart of Vim\'s '
      .. 'editing model — a small vocabulary of commands produces a huge range of actions.',
    key_takeaways = {
      '`ci"` and `ci\'` are the fastest way to replace string contents',
      '`da{` removes an entire code block in one command',
      '`gUiw` / `guiw` toggle case on a word without selecting it first',
      '`>ip` indents a whole paragraph — much faster than `>>` on each line',
    },
    next_lesson = '3.12',
  },
}
