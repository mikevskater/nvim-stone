-- stone/data/belts/orange/lesson_06.lua
-- Lesson 3.6: Visual Mode: Character — v + motions + operators

local C = {
  lua_deprecated = {
    '-- Utility functions',
    'local deprecated legacy_parse = require("parser")',
    'local format = require("format")',
    'local validate = require("validate")',
  },
  js_constants = {
    'const max_retries = 5;',
    'const timeout_ms = 3000;',
    'const base_url = "https://api.example.com";',
  },
  py_dbquery = {
    'def fetch_orders(db):',
    '    results = db.query(user_id, status, limit)',
    '    return results',
  },
  rust_comment = {
    'fn process(data: &[u8]) -> Result<()> {',
    '    let parsed = parse(data)?;',
    '    // FIXME: handle edge case TODO refactor later',
    '    Ok(())',
    '}',
  },
  lua_assign = {
    'local greeting = "hello"',
    'local farewell = "goodbye"',
  },
  js_fn_name = {
    'const calculateTotalWithTax = (items) => {',
    '  return items.reduce((acc, i) => acc + i.price, 0);',
    '};',
  },
  py_sentence = {
    'message = "please verify your email address now"',
  },
  sh_path = {
    'export PATH=/usr/local/bin:/usr/bin:/bin',
  },
}

return {
  id = '3.6',
  belt = 3,
  lesson = 6,
  title = 'Visual Mode: Character',
  belt_name = 'orange',
  estimated_minutes = 5,
  concepts = { 'visual-mode', 'visual-char', 'visual-select-operate' },

  intro = {
    text = 'Visual mode lets you see exactly what you are about to act on before you press the operator. '
      .. 'Press `v` to enter character-wise Visual mode, then move with any motion to extend the '
      .. 'selection. Once highlighted, press an operator like `d` (delete), `y` (yank), `~` (toggle '
      .. 'case), or `c` (change). Visual mode removes the guesswork: you select first, then act. '
      .. 'It combines with every motion you already know — `w`, `e`, `t`, `/`, and more.',
    key_takeaways = {
      '`v` enters character-wise Visual mode; move to extend the selection',
      'Press an operator (`d`, `y`, `c`, `~`) to act on the highlighted text',
      'Combine with any motion: `ve`, `vt)`, `v/pattern`',
    },
  },

  exercises = {
    -- 1. v + e + d — select a word and delete
    {
      instruction = 'The word "deprecated" on line 2 should be removed along with the trailing space. '
        .. 'Use `v` to enter Visual mode, `e` to select the word, then `l` to include the space, '
        .. 'and `d` to delete the selection.',
      initial_content = C.lua_deprecated,
      -- 'local deprecated legacy_parse = require("parser")'
      --        d(6)
      initial_cursor = { 2, 6 },
      par = 4,
      hints = {
        'Enter Visual mode with `v`, then extend the selection over the word.',
        'Use `e` to select to end of "deprecated", `l` to grab the space after it.',
        'Optimal: `veld` (4 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- Utility functions',
          'local legacy_parse = require("parser")',
          'local format = require("format")',
          'local validate = require("validate")',
        } },
      },
      expected_keystrokes = {
        {'v'}, {'e'}, {'l'}, {'d'},
      },
      filetype = 'lua',
    },
    -- 2. v + e + ~ — toggle case on word
    {
      instruction = 'The constant name "max_retries" on line 1 should be UPPERCASED. '
        .. 'Use `v` to select the word with `e`, then press `~` to toggle the case of each character.',
      initial_content = C.js_constants,
      -- 'const max_retries = 5;'
      --        m(6)
      initial_cursor = { 1, 6 },
      par = 3,
      hints = {
        'Enter Visual mode with `v`, then select to the end of the word.',
        'Press `e` to extend to the end of "max_retries", then `~` to toggle case.',
        'Optimal: `ve~` (3 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'const MAX_RETRIES = 5;',
          'const timeout_ms = 3000;',
          'const base_url = "https://api.example.com";',
        } },
      },
      expected_keystrokes = {
        {'v'}, {'e'}, {'shift','`'},
      },
      filetype = 'javascript',
    },
    -- 3. v + e + y — select and yank
    {
      instruction = 'Yank the word "hello" (without quotes) from line 1. Your cursor is on the "h" '
        .. 'of "hello". Use `v`, `e`, then `y` to yank the selection.',
      initial_content = C.lua_assign,
      -- 'local greeting = "hello"'
      --                   h(18)
      initial_cursor = { 1, 18 },
      par = 3,
      hints = {
        '`v` starts character-wise Visual mode. `e` extends to end of word.',
        '`y` yanks the visual selection into the default register.',
        'Optimal: `vey` (3 keystrokes)',
      },
      validation = {
        { type = 'cursor_position', expected = { row = 1, col = 18 } },
      },
      expected_keystrokes = {
        {'v'}, {'e'}, {'y'},
      },
      filetype = 'lua',
    },
    -- 4. v + t) + d — select up to closing paren
    {
      instruction = 'Delete the arguments inside the parentheses on line 2 but keep the parens. '
        .. 'Your cursor is on the `u` of `user_id`. Use `vt)` to select up to (but not including) '
        .. 'the closing paren, then `d` to delete.',
      initial_content = C.py_dbquery,
      -- '    results = db.query(user_id, status, limit)'
      --                          u(23)
      initial_cursor = { 2, 23 },
      par = 4,
      hints = {
        'Press `v` to start Visual mode on the `u` character.',
        'Use `t)` to extend the selection up to but not including the `)`.',
        'Optimal: `vt)d` (4 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'def fetch_orders(db):',
          '    results = db.query()',
          '    return results',
        } },
      },
      expected_keystrokes = {
        {'v'}, {'t'}, {'shift','0'}, {'d'},
      },
      filetype = 'python',
    },
    -- 5. v + f + d — select through a character
    {
      instruction = 'Delete from the equals sign through the first colon on line 1. Your cursor is '
        .. 'on the `=` after PATH. Use `v` then `f:` to extend through the colon, then `d` to delete.',
      initial_content = C.sh_path,
      -- 'export PATH=/usr/local/bin:/usr/bin:/bin'
      --             =(11)
      initial_cursor = { 1, 11 },
      par = 4,
      hints = {
        '`f:` moves the cursor forward to the next `:` (inclusive).',
        'Visual + `f:` extends the selection through the first colon.',
        'Optimal: `vf:d` (4 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'export PATH/usr/bin:/bin',
        } },
      },
      expected_keystrokes = {
        {'v'}, {'f'}, {'shift',';'}, {'d'},
      },
      filetype = 'sh',
    },
    -- 6. v + search + d
    {
      instruction = 'Delete everything from the cursor up to and including the word "TODO" on line 3. '
        .. 'Use `v` then `/TODO` + Enter to extend the selection to the match, '
        .. 'then `e` to include the full word, and `d` to delete.',
      initial_content = C.rust_comment,
      -- '    // FIXME: handle edge case TODO refactor later'
      --      F(7)
      initial_cursor = { 3, 7 },
      par = 9,
      hints = {
        'Enter Visual mode with `v`, then search forward with `/TODO` and press Enter.',
        'The selection extends to the `T` of "TODO". Press `e` to include the full word.',
        'Optimal: `v/TODO<CR>ed` (9 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'fn process(data: &[u8]) -> Result<()> {',
          '    let parsed = parse(data)?;',
          '    //  refactor later',
          '    Ok(())',
          '}',
        } },
      },
      expected_keystrokes = {
        {'v'},
        {'/'},
        {'shift','t'}, {'shift','o'}, {'shift','d'}, {'shift','o'},
        {'enter'},
        {'e'}, {'d'},
      },
      filetype = 'rust',
    },
    -- 7. v + e + c — change a word
    {
      instruction = 'Rename the function `calculateTotalWithTax` to `total`. Your cursor is on '
        .. 'the "c" at the start of the name. Use `ve` to select the word, then `c` to change it.',
      initial_content = C.js_fn_name,
      -- 'const calculateTotalWithTax = (items) => {'
      --        c(6)
      initial_cursor = { 1, 6 },
      par = 9,
      hints = {
        '`ve` selects to the end of the word (camelCase counts as one word).',
        '`c` replaces the selection and enters Insert mode.',
        'Optimal: `vectotal<Esc>` (9 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'const total = (items) => {',
          '  return items.reduce((acc, i) => acc + i.price, 0);',
          '};',
        } },
      },
      expected_keystrokes = {
        {'v'}, {'e'}, {'c'},
        {'t'}, {'o'}, {'t'}, {'a'}, {'l'},
        {'escape'},
      },
      filetype = 'javascript',
    },
    -- 8. v + $ + gU — select to end of line and uppercase
    {
      instruction = 'Uppercase the entire string value on line 1 from the opening quote to the end. '
        .. 'Your cursor is on the opening `"`. Use `v$gU` — select to end of line, then uppercase.',
      initial_content = C.py_sentence,
      -- 'message = "please verify your email address now"'
      --            "(10)
      initial_cursor = { 1, 10 },
      par = 4,
      hints = {
        '`v$` extends the selection from the cursor to the end of the line.',
        '`gU` applied to a visual selection uppercases every character in it.',
        'Optimal: `v$gU` (4 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'message = "PLEASE VERIFY YOUR EMAIL ADDRESS NOW"',
        } },
      },
      expected_keystrokes = {
        {'v'}, {'shift','4'}, {'g'}, {'shift','u'},
      },
      filetype = 'python',
    },
  },

  keys_introduced = { 'v', 'v + motion + operator' },
  xp_base = 100,

  summary = {
    text = 'Character-wise Visual mode is your safety net: you can see exactly what will be affected '
      .. 'before committing to an action. Press `v`, extend with any motion, then operate. '
      .. 'It works with `d`, `c`, `y`, `~`, `>`, `<`, and every other operator.',
    key_takeaways = {
      '`v` starts character-wise visual selection — any motion extends it',
      'Press an operator to act on the selection: `d` deletes, `~` toggles case',
      '`vt)`, `v/pattern`, `ve` — combine with any motion you know',
    },
    next_lesson = '3.7',
  },
}
