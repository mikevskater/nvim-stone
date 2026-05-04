-- stone/data/belts/yellow/lesson_03.lua
-- Lesson 2.3: The Yank & Put Operators — y + motions: yw yy y$ p P gp gP

local C = {
  sql_table = {
    'CREATE TABLE users (',
    '  id INT PRIMARY KEY,',
    '  email VARCHAR(255) NOT NULL',
    ');',
  },
  css_rule = {
    '.container {',
    '  display: flex;',
    '  justify-content: center;',
    '  align-items: center;',
    '}',
  },
  lua_module = {
    'local config = require("stone.config")',
    '',
    'local my_ = {}',
  },
  html_list = {
    '<ul>',
    '  <li>First item</li>',
    '  <li>Second item</li>',
    '</ul>',
  },
  rust_func = {
    'fn calculate(a: f64, b: f64) -> f64 {',
    '    let sum = a + b;',
    '    sum * 2.0',
    '    let sum = sum.abs();',
    '}',
  },
  go_handler = {
    'func handleGet(w http.ResponseWriter, r *http.Request) {',
    '  data := fetchData(r.URL.Path)',
    '  w.Header().Set("Content-Type", "application/json")',
    '  json.NewEncoder(w).Encode(data)',
    '}',
  },
  py_imports = {
    'import os',
    'import json',
    'import logging',
    '',
    'def setup():',
    '    logging.basicConfig()',
    '    return os.getcwd()',
  },
}

return {
  id = '2.3',
  belt = 2,
  lesson = 3,
  title = 'The Yank & Put Operators',
  belt_name = 'yellow',
  estimated_minutes = 5,
  concepts = { 'yank-operator', 'put-after', 'put-before' },

  intro = {
    text = 'In Vim, copying is called "yanking". The `y` operator copies text just like `d` deletes it — '
      .. 'combine it with any motion. `yw` yanks a word, `y$` yanks to end of line, `yy` yanks the '
      .. 'entire current line. Once text is yanked, use `p` to put (paste) it after the cursor, or `P` '
      .. 'to put it before the cursor. For linewise yanks (`yy`), `p` pastes on the line below and `P` '
      .. 'pastes on the line above.',
    key_takeaways = {
      '`y` + motion = yank (copy) that range of text',
      '`yy` yanks the entire current line',
      '`p` puts (pastes) after the cursor, `P` puts before',
      'Linewise yank + `p` pastes on a new line below',
    },
  },

  exercises = {
    -- 1. yyp — duplicate line (simple)
    {
      instruction = 'Duplicate line 2 below itself. Your cursor is on line 2. Use `yy` to yank the line, then `p` to paste it below.',
      initial_content = C.sql_table,
      initial_cursor = { 2, 0 },
      par = 3,
      hints = {
        '`yy` copies the entire current line into the default register.',
        '`p` pastes the yanked line on a new line below the cursor.',
        'Optimal: `yyp`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'CREATE TABLE users (',
          '  id INT PRIMARY KEY,',
          '  id INT PRIMARY KEY,',
          '  email VARCHAR(255) NOT NULL',
          ');',
        } },
      },
      expected_keystrokes = {
        {'y'}, {'y'}, {'p'},
      },
      filetype = 'sql',
    },
    -- 2. yyp — duplicate line (reinforce)
    {
      instruction = 'Duplicate the `display: flex;` line. Your cursor is on line 2. Use `yyp`.',
      initial_content = C.css_rule,
      initial_cursor = { 2, 0 },
      par = 3,
      hints = {
        '`yy` yanks the current line, `p` pastes it on the next line.',
        'This creates a duplicate of line 2 right below it.',
        'Optimal: `yyp`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '.container {',
          '  display: flex;',
          '  display: flex;',
          '  justify-content: center;',
          '  align-items: center;',
          '}',
        } },
      },
      expected_keystrokes = {
        {'y'}, {'y'}, {'p'},
      },
      filetype = 'css',
    },
    -- 3. ye + navigate + p (KEEP from previous fix)
    {
      instruction = 'Copy the word "config" and paste it to complete the variable name on line 3. '
        .. 'Your cursor is on the "c" of "config" on line 1. Yank to end of word with `ye`, '
        .. 'move down to line 3, find the underscore with `f_`, and paste after it with `p`.',
      initial_content = C.lua_module,
      initial_cursor = { 1, 6 },
      par = 7,
      hints = {
        '`ye` yanks from cursor to end of word (just "config", no trailing space).',
        'Move to line 3 with `2j`, then `f_` to jump to the underscore.',
        '`p` pastes after the cursor, completing "my_config".',
        'Optimal: `ye2jf_p`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local config = require("stone.config")',
          '',
          'local my_config = {}',
        } },
      },
      expected_keystrokes = {
        {'y'}, {'e'},
        {'2'}, {'j'},
        {'f'}, {'shift','-'},
        {'p'},
      },
      filetype = 'lua',
    },
    -- 4. yyP — paste above
    {
      instruction = 'Copy the `<li>Second item</li>` line and paste it ABOVE itself. '
        .. 'Your cursor is on line 3. Use `yy` to yank, then `P` to paste above.',
      initial_content = C.html_list,
      initial_cursor = { 3, 0 },
      par = 3,
      hints = {
        '`yy` yanks the current line.',
        '`P` (uppercase) pastes the line above the current line instead of below.',
        'Optimal: `yyP`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '<ul>',
          '  <li>First item</li>',
          '  <li>Second item</li>',
          '  <li>Second item</li>',
          '</ul>',
        } },
      },
      expected_keystrokes = {
        {'y'}, {'y'}, {'shift','p'},
      },
      filetype = 'html',
    },
    -- 5. yy + navigate + p — reorder lines
    {
      instruction = 'Move line 4 to be after line 2. Your cursor is on line 4. '
        .. 'Yank the line with `yy`, move up to line 2 with `kk`, and paste below with `p`.',
      initial_content = C.rust_func,
      initial_cursor = { 4, 0 },
      par = 5,
      hints = {
        '`yy` yanks line 4.',
        'Move up to line 2 with `kk`, then `p` pastes the yanked line below line 2.',
        'Optimal: `yykkp`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'fn calculate(a: f64, b: f64) -> f64 {',
          '    let sum = a + b;',
          '    let sum = sum.abs();',
          '    sum * 2.0',
          '    let sum = sum.abs();',
          '}',
        } },
      },
      expected_keystrokes = {
        {'y'}, {'y'},
        {'k'}, {'k'},
        {'p'},
      },
      filetype = 'rust',
    },
    -- 6. y$ + navigate + p — copy partial line
    {
      instruction = 'Copy the URL path from line 2 and paste it on line 4. '
        .. 'Your cursor is on the "r" of "r.URL.Path" (line 2). Use `y$` to yank to end of line, '
        .. 'then navigate to line 4 end and paste.',
      initial_content = C.go_handler,
      -- '  data := fetchData(r.URL.Path)'
      --  r(20)
      initial_cursor = { 2, 20 },
      par = 6,
      hints = {
        '`y$` yanks from cursor to the end of the line.',
        'Move to line 4 with `2j`, then `$` to go to end, then `p` to paste after.',
        'Optimal: `y$2j$p`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'func handleGet(w http.ResponseWriter, r *http.Request) {',
          '  data := fetchData(r.URL.Path)',
          '  w.Header().Set("Content-Type", "application/json")',
          '  json.NewEncoder(w).Encode(data)r.URL.Path)',
          '}',
        } },
      },
      expected_keystrokes = {
        {'y'}, {'shift','4'},
        {'2'}, {'j'},
        {'shift','4'},
        {'p'},
      },
      filetype = 'go',
    },
    -- 7. yy + navigate + p with checkpoint
    {
      instruction = 'Copy the "import json" line (line 2) and paste it after line 3. '
        .. 'First `yy` to yank, then `j` to move to line 3, then `p` to paste below.',
      initial_content = C.py_imports,
      initial_cursor = { 2, 0 },
      par = 4,
      hints = {
        '`yy` copies the entire line.',
        'Move down one line with `j`, then `p` to paste below.',
        'Optimal: `yyjp`',
      },
      checkpoints = {
        { validation = {
          { type = 'cursor_position', expected = { row = 3, col = 0 } },
        } },
      },
      validation = {
        { type = 'buffer_match', expected = {
          'import os',
          'import json',
          'import logging',
          'import json',
          '',
          'def setup():',
          '    logging.basicConfig()',
          '    return os.getcwd()',
        } },
      },
      expected_keystrokes = {
        {'y'}, {'y'},
        {'j'},
        {'p'},
      },
      filetype = 'python',
    },
  },

  keys_introduced = { 'y', 'yw', 'yy', 'y$', 'p', 'P' },
  xp_base = 100,

  summary = {
    text = 'You now know all three core operators: `d` (delete), `c` (change), and `y` (yank). '
      .. 'Combined with `p` and `P` for pasting, you can copy and move text anywhere. '
      .. 'Every operator follows the same grammar: operator + motion = action.',
    key_takeaways = {
      '`yy` + `p` is the fastest way to duplicate a line',
      '`p` pastes after/below, `P` pastes before/above',
      'All three operators (`d`, `c`, `y`) use the same motion system',
    },
    next_lesson = '2.4',
  },
}
