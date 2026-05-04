-- stone/data/belts/white/lesson_08.lua
-- Lesson 1.8: Line Navigation — 0 ^ $ g_

local C = {
  -- '    local result = compute(values, opts)'
  --  0123 4                                 40
  indented_lua = {
    '    local result = compute(values, opts)',
  },
  -- '        if result.ok then'
  --  01234567 8
  deep_indent = {
    '        if result.ok then',
  },
  -- '    def process(self, data):'
  --  0123 4                     27
  python_def = {
    '    def process(self, data):',
  },
  -- '        result = self.transform(data)'
  --  01234567 8                           36
  python_body = {
    '        result = self.transform(data)',
  },
  -- 'Hello world     '   (5 trailing spaces)
  --  H(0)...d(10)  (11-15)
  trailing_hello = {
    'Hello world     ',
  },
  -- '  Indented text   '  (3 trailing spaces)
  --  01 2             14   (15-17 are spaces)
  trailing_indented = {
    '  Indented text   ',
  },
}

return {
  id = '1.8',
  belt = 1,
  lesson = 8,
  title = 'Line Navigation',
  belt_name = 'white',
  estimated_minutes = 3,
  concepts = { '0-motion', 'caret-motion', 'dollar-motion', 'g_-motion' },

  intro = {
    text = 'Four motions handle horizontal line navigation. '
      .. '`0` jumps to column 0 (the hard beginning of the line). '
      .. '`^` jumps to the first non-blank character (useful for indented code). '
      .. '`$` jumps to the end of the line. '
      .. '`g_` jumps to the last non-blank character — handy when lines have trailing whitespace. '
      .. 'In practice, `^` is more useful than `0` because most code is indented.',
    key_takeaways = {
      '`0` jumps to column 0 (hard beginning)',
      '`^` jumps to first non-blank character',
      '`$` jumps to end of line',
      '`g_` jumps to last non-blank character',
    },
  },

  exercises = {
    -- Exercise 1: Press 0 to jump to column 0
    -- '    local result = compute(values, opts)'
    -- Cursor at col 21, press 0 -> col 0. par = 1
    {
      instruction = 'Press `0` to jump to the very beginning of the line (column 0). '
        .. 'Your cursor starts in the middle of the code.',
      initial_content = C.indented_lua,
      initial_cursor = { 1, 21 },
      par = 1,
      hints = {
        '`0` always takes you to the leftmost column, even if there is whitespace.',
        'This is a single keystroke — just press `0`.',
        'Optimal: `0`',
      },
      validation = {
        { type = 'cursor_position', expected = { row = 1, col = 0 } },
      },
      expected_keystrokes = {
        {'0'},
      },
      filetype = 'lua',
    },
    -- Exercise 2: Press ^ to jump to first non-blank
    -- '    local result = compute(values, opts)'
    -- First non-blank is 'l' at col 4. Cursor at col 0. par = 1
    {
      instruction = 'Press `^` to jump to the first non-blank character. '
        .. 'The line starts with four spaces — `^` skips them.',
      initial_content = C.indented_lua,
      initial_cursor = { 1, 0 },
      par = 1,
      hints = {
        '`^` ignores leading whitespace and lands on the first real character.',
        'For this line, that is the "l" in "local".',
        'Optimal: `^`',
      },
      validation = {
        { type = 'cursor_position', expected = { row = 1, col = 4 } },
      },
      expected_keystrokes = {
        {'shift','6'},
      },
      filetype = 'lua',
    },
    -- Exercise 3: Press $ to jump to end of line
    -- '    local result = compute(values, opts)'
    -- Last char ')' at col 39. Cursor at col 4. par = 1
    {
      instruction = 'Press `$` to jump to the end of the line.',
      initial_content = C.indented_lua,
      initial_cursor = { 1, 4 },
      par = 1,
      hints = {
        '`$` moves to the very last character on the line.',
        'This is a single keystroke.',
        'Optimal: `$`',
      },
      validation = {
        { type = 'cursor_position', expected = { row = 1, col = 39 } },
      },
      expected_keystrokes = {
        {'shift','4'},
      },
      filetype = 'lua',
    },
    -- Exercise 4: Press ^ on a deeply indented line
    -- '        if result.ok then'
    -- 8 spaces, first non-blank 'i' at col 8. Cursor at col 0. par = 1
    {
      instruction = 'Press `^` on this deeply indented line to jump to "if". '
        .. 'Notice how `^` skips all eight leading spaces.',
      initial_content = C.deep_indent,
      initial_cursor = { 1, 0 },
      par = 1,
      hints = {
        '`^` always finds the first non-whitespace character, regardless of indentation depth.',
        'For this line, the "i" in "if" is at column 8.',
        'Optimal: `^`',
      },
      validation = {
        { type = 'cursor_position', expected = { row = 1, col = 8 } },
      },
      expected_keystrokes = {
        {'shift','6'},
      },
      filetype = 'lua',
    },
    -- Exercise 5: Combine $ then ^ — practice jumping between ends
    -- '    def process(self, data):'
    -- d(4)e(5)f(6) (7)p(8)r(9)o(10)c(11)e(12)s(13)s(14)((15)s(16)e(17)l(18)f(19)
    -- ,(20) (21)d(22)a(23)t(24)a(25))(26):(27)
    -- $ from col 15 -> col 27 (':'), then ^ -> col 4 ('d'). par = 2
    {
      instruction = 'Press `$` to jump to the end of the line, then `^` to jump back '
        .. 'to the first non-blank character. Practice the round trip.',
      initial_content = C.python_def,
      initial_cursor = { 1, 15 },
      par = 2,
      hints = {
        '`$` goes to the end, `^` goes to the first non-blank character.',
        'The final position will be on the "d" in "def".',
        'Optimal: `$^`',
      },
      validation = {
        { type = 'cursor_position', expected = { row = 1, col = 4 } },
      },
      expected_keystrokes = {
        {'shift','4'}, {'shift','6'},
      },
      filetype = 'python',
    },
    -- Exercise 6: Use g_ to jump to last non-blank character
    -- 'Hello world     '   trailing spaces
    -- H(0)e(1)l(2)l(3)o(4) (5)w(6)o(7)r(8)l(9)d(10) (11) (12) (13) (14) (15)
    -- Last non-blank is 'd' at col 10. Cursor at col 0. par = 2 (g then _)
    {
      instruction = 'Use `g_` to jump to the last non-blank character. '
        .. 'This line has trailing spaces — `$` would land on a space, but `g_` lands on "d".',
      initial_content = C.trailing_hello,
      initial_cursor = { 1, 0 },
      par = 2,
      hints = {
        '`g_` is a two-key motion: press `g` then `_`.',
        'It skips trailing whitespace and lands on the last real character.',
        'Optimal: `g_`',
      },
      validation = {
        { type = 'cursor_position', expected = { row = 1, col = 10 } },
      },
      expected_keystrokes = {
        {'g'}, {'shift','-'},
      },
      filetype = 'text',
    },
  },

  keys_introduced = { '0', '^', '$', 'g_' },
  xp_base = 100,

  summary = {
    text = 'You now have four ways to navigate within a line. '
      .. '`^` is more useful than `0` in practice because most code is indented — '
      .. 'it skips leading whitespace and lands where the code begins. '
      .. '`$` jumps to the end, and `g_` is its whitespace-aware cousin. '
      .. 'Combined with word motions from the previous lesson, you can reach any position on a line quickly.',
    key_takeaways = {
      '`0` goes to column 0, `^` goes to first non-blank — prefer `^` for code',
      '`$` goes to end of line, `g_` goes to last non-blank character',
      'Combine these with `w`/`b`/`e` for fast horizontal navigation',
    },
    next_lesson = '1.9',
  },
}
