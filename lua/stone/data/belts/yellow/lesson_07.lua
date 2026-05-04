-- stone/data/belts/yellow/lesson_07.lua
-- Lesson 2.7: Find & Till on Line — f F t T ; ,

local C = {
  js_calc = {
    'const result = calculate(price, tax, discount);',
  },
  sql_select = {
    'SELECT id, name, email, created_at FROM users;',
  },
  js_logger = {
    'logger.info("User " + name + " logged in at " + timestamp);',
  },
  js_middleware = {
    'const handler = createMiddleware(authConfig, options);',
  },
  py_call = {
    'result = transform(data, config, verbose=True)',
  },
  css_props = {
    'border: 1px solid #333; padding: 8px; margin: 0 auto;',
  },
  js_array = {
    'const items = ["apple", "banana", "cherry", "date"];',
  },
}

return {
  id = '2.7',
  belt = 2,
  lesson = 7,
  title = 'Find & Till on Line',
  belt_name = 'yellow',
  estimated_minutes = 5,
  concepts = { 'find-char', 'till-char', 'repeat-find' },

  intro = {
    text = 'The `f` command finds a character on the current line and jumps to it. '
      .. '`F` does the same but searches backward. `t` jumps to just before a character (till), '
      .. 'and `T` jumps backward to just after it. After any of these, `;` repeats the search '
      .. 'in the same direction and `,` repeats it in the opposite direction. '
      .. 'These are the fastest way to move within a single line.',
    key_takeaways = {
      '`f{char}` jumps forward to {char}, `F{char}` jumps backward',
      '`t{char}` jumps to just before {char}, `T{char}` jumps backward to just after',
      '`;` repeats the last find, `,` reverses it',
    },
  },

  exercises = {
    -- 1. f) — jump to closing paren (KEEP)
    {
      instruction = 'Your cursor is at the start of the line. Use `f)` to jump to the closing parenthesis.',
      initial_content = C.js_calc,
      initial_cursor = { 1, 0 },
      par = 2,
      hints = {
        'Type `f` followed by `)` to jump forward to the first `)` on the line.',
        'The cursor will land directly on the `)` character.',
        'Optimal: `f)`',
      },
      validation = {
        -- 'const result = calculate(price, tax, discount);'
        --  c(0)...)(45);(46)
        { type = 'cursor_position', expected = { row = 1, col = 45 } },
      },
      expected_keystrokes = {
        {'f'}, {'shift','0'},
      },
      filetype = 'javascript',
    },
    -- 2. t,;; — till comma with repeats (KEEP)
    {
      instruction = 'Your cursor is at the start. Use `t,` to jump to just before the first comma, '
        .. 'then press `;` twice to advance to just before each subsequent comma.',
      initial_content = C.sql_select,
      initial_cursor = { 1, 0 },
      par = 4,
      hints = {
        '`t,` places the cursor one character before the first comma.',
        'Press `;` to repeat the find — it jumps to just before the next comma.',
        'Optimal: `t,;;`',
      },
      validation = {
        -- 'SELECT id, name, email, created_at FROM users;'
        --  commas at 9, 15, 22 — t,;; lands BEFORE 3rd comma at col 21
        { type = 'cursor_position', expected = { row = 1, col = 21 } },
      },
      expected_keystrokes = {
        {'t'}, {','},
        {';'}, {';'},
      },
      filetype = 'sql',
    },
    -- 3. f";;; — hop through quotes (KEEP)
    {
      instruction = 'Your cursor is at the start. Use `f"` to jump to the first double-quote, '
        .. 'then `;` to hop through each successive double-quote until you reach the last one.',
      initial_content = C.js_logger,
      initial_cursor = { 1, 0 },
      -- f";;; = 4 keystrokes: f" -> col 12, ; -> 18, ; -> 29, ; -> 44
      par = 4,
      hints = {
        '`f"` jumps to the first `"`. Then `;` repeats to find the next `"`.',
        'There are 4 double-quotes total. Press `;` three times after `f"` to reach the last one.',
        'Optimal: `f";;;`',
      },
      validation = {
        -- quotes at cols 12, 18, 29, 44 — last quote is at col 44
        { type = 'cursor_position', expected = { row = 1, col = 44 } },
      },
      expected_keystrokes = {
        {'f'}, {'shift','\''},
        {';'}, {';'}, {';'},
      },
      filetype = 'javascript',
    },
    -- 4. F( — backward find (KEEP)
    {
      instruction = 'Your cursor is at the end of the line (on the semicolon). '
        .. 'Use `F(` to search backward and jump to the opening parenthesis.',
      initial_content = C.js_middleware,
      initial_cursor = { 1, 54 },
      par = 2,
      hints = {
        '`F` searches backward on the line. `F(` jumps back to `(`.',
        'The cursor will land on the `(` character.',
        'Optimal: `F(`',
      },
      validation = {
        -- 'const handler = createMiddleware(authConfig, options);'
        --  ((32)
        { type = 'cursor_position', expected = { row = 1, col = 32 } },
      },
      expected_keystrokes = {
        {'shift','f'}, {'shift','9'},
      },
      filetype = 'javascript',
    },
    -- 5. t) — till closing paren (NEW)
    {
      instruction = 'Your cursor is at the start. Use `t)` to jump to just BEFORE the closing parenthesis.',
      initial_content = C.py_call,
      initial_cursor = { 1, 0 },
      par = 2,
      hints = {
        '`t)` jumps to the character just before `)` — the "till" motion.',
        'Unlike `f)` which lands ON the `)`, `t)` lands one character before it.',
        'Optimal: `t)`',
      },
      validation = {
        -- 'result = transform(data, config, verbose=True)'
        --  r(0)...e(45))(46)
        -- t) lands on 'e' of True at col 45
        { type = 'cursor_position', expected = { row = 1, col = 45 } },
      },
      expected_keystrokes = {
        {'t'}, {'shift','0'},
      },
      filetype = 'python',
    },
    -- 6. f; then , — reverse find (NEW)
    {
      instruction = 'Jump to the last semicolon with `f;;;`, then press `,` to go back to the previous one.',
      initial_content = C.css_props,
      initial_cursor = { 1, 0 },
      par = 5,
      hints = {
        '`f;` finds the first semicolon. Press `;` twice more to reach the third semicolon.',
        'Then press `,` to reverse direction — it jumps back to the second semicolon.',
        'Optimal: `f;;;,`',
      },
      validation = {
        -- 'border: 1px solid #333; padding: 8px; margin: 0 auto;'
        --  ;(22) ;(36) ;(54)
        -- f;;; -> col 54 (third ;), then , -> col 36 (second ;)
        { type = 'cursor_position', expected = { row = 1, col = 36 } },
      },
      expected_keystrokes = {
        {'f'}, {';'},
        {';'}, {';'},
        {','},
      },
      filetype = 'css',
    },
    -- 7. dt, — delete till comma (NEW — combine find with operator)
    {
      instruction = 'Delete everything from the cursor up to (but not including) the first comma. '
        .. 'Your cursor is on the opening quote of "apple" (just after the `[`). Use `dt,`.',
      initial_content = C.js_array,
      -- 'const items = ["apple", "banana", "cherry", "date"];'
      --  [(14)"(15)
      initial_cursor = { 1, 15 },
      par = 3,
      hints = {
        '`dt,` combines the delete operator with the till motion.',
        'It deletes from cursor to just before the first comma.',
        'Optimal: `dt,`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'const items = [, "banana", "cherry", "date"];',
        } },
      },
      expected_keystrokes = {
        {'d'}, {'t'}, {','},
      },
      filetype = 'javascript',
    },
  },

  keys_introduced = { 'f', 'F', 't', 'T', ';', ',' },
  xp_base = 100,

  summary = {
    text = 'Line-level find and till are the fastest way to reach a specific character on the current line. '
      .. 'They become even more powerful when combined with operators like `d`, `c`, and `y` — '
      .. 'for example, `dt,` deletes everything up to the next comma.',
    key_takeaways = {
      '`f`/`t` for forward, `F`/`T` for backward — on current line only',
      '`;` repeats the last find, `,` reverses it',
      'Combine with operators: `df)`, `ct"`, `yt,` etc.',
    },
    next_lesson = '2.8',
  },
}
