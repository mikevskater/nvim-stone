-- stone/data/belts/yellow/lesson_07.lua
-- Lesson 2.7: Find & Till on Line — f F t T ; ,

return {
  id = '2.7',
  belt = 2,
  lesson = 7,
  title = 'Find & Till on Line',
  belt_name = 'yellow',
  estimated_minutes = 4,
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
    {
      instruction = 'Your cursor is at the start of the line. Use `f)` to jump to the closing parenthesis.',
      initial_content = {
        'const result = calculate(price, tax, discount);',
      },
      initial_cursor = { 1, 0 },
      par = 2,
      hints = {
        'Type `f` followed by `)` to jump forward to the first `)` on the line.',
        'The cursor will land directly on the `)` character.',
        'Optimal: `f)`',
      },
      validation = {
        { type = 'cursor_position', expected = { row = 1, col = 40 } },
      },
      filetype = 'javascript',
    },
    {
      instruction = 'Your cursor is at the start. Use `t,` to jump to just before the first comma, '
        .. 'then press `;` twice to advance to just before each subsequent comma.',
      initial_content = {
        'SELECT id, name, email, created_at FROM users;',
      },
      initial_cursor = { 1, 0 },
      par = 4,
      hints = {
        '`t,` places the cursor one character before the first comma.',
        'Press `;` to repeat the find — it jumps to just before the next comma.',
        'Optimal: `t,;;`',
      },
      validation = {
        { type = 'cursor_position', expected = { row = 1, col = 22 } },
      },
      filetype = 'sql',
    },
    {
      instruction = 'Your cursor is at the start. Use `f"` to jump to the first double-quote, '
        .. 'then `;` to jump to each successive double-quote until you reach the last one.',
      initial_content = {
        'logger.info("User " + name + " logged in at " + timestamp);',
      },
      initial_cursor = { 1, 0 },
      par = 6,
      hints = {
        '`f"` jumps to the first `"`. Then `;` repeats to find the next `"`.',
        'Keep pressing `;` to hop through all the double-quote characters.',
        'Optimal: `f";;;;;`',
      },
      validation = {
        { type = 'cursor_position', expected = { row = 1, col = 52 } },
      },
      filetype = 'javascript',
    },
    {
      instruction = 'Your cursor is at the end of the line (on the semicolon). '
        .. 'Use `F(` to search backward and jump to the opening parenthesis.',
      initial_content = {
        'const handler = createMiddleware(authConfig, options);',
      },
      initial_cursor = { 1, 54 },
      par = 2,
      hints = {
        '`F` searches backward on the line. `F(` jumps back to `(`.',
        'The cursor will land on the `(` character.',
        'Optimal: `F(`',
      },
      validation = {
        { type = 'cursor_position', expected = { row = 1, col = 32 } },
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
