-- stone/data/belts/white/lesson_07.lua
-- Lesson 1.7: Word Motions — w b e ge W B E gE

local C = {
  -- 'local function calculate_total(price, tax_rate)'
  --  0    5 6       15                              48
  lua_line = { 'local function calculate_total(price, tax_rate)' },
  -- 'self.frame.width = opts.max_width or 80'
  --  0   4     10     16 18  22       31 33 36
  css_rule = { 'self.frame.width = opts.max_width or 80' },
  -- 'local path = /home/user/docs/file.txt'
  --  0    5    10 12 13                   36
  path_line = { 'local path = /home/user/docs/file.txt' },
  -- 'local url = "https://api.example.com/v2/users"'
  --  0    5   9 11 12                             45
  url_line = { 'local url = "https://api.example.com/v2/users"' },
  mixed = {
    'const result = get_data(user.id, opts)',
    'if result.status ~= "ok" then',
    '  log.error("fetch failed:", result.msg)',
    'end',
  },
  -- 'return self.config.timeout + default_value'
  --  0     7   11     18       27 29
  dot_chain = { 'return self.config.timeout + default_value' },
}

return {
  id = '1.7',
  belt = 1,
  lesson = 7,
  title = 'Word Motions',
  belt_name = 'white',
  estimated_minutes = 5,
  concepts = { 'w-motion', 'b-motion', 'e-motion', 'ge-motion',
    'W-motion', 'B-motion', 'E-motion', 'gE-motion' },

  intro = {
    text = 'Word motions are the fastest way to move horizontally. '
      .. '`w` jumps to the start of the next word, `b` jumps back to the start of the previous word, '
      .. '`e` jumps to the end of the current or next word, and `ge` jumps backward to the end of the previous word. '
      .. 'Vim also has big-WORD motions (`W`, `B`, `E`, `gE`) that treat any non-whitespace sequence '
      .. 'as a single WORD — useful for paths, URLs, and dotted identifiers.',
    key_takeaways = {
      '`w`/`b` move to start of next/previous word',
      '`e`/`ge` move to end of next/previous word',
      'Small-word (`w`) splits on punctuation: `opts.max` is three words',
      'Big-WORD (`W`) splits only on whitespace: `opts.max` is one WORD',
    },
  },

  exercises = {
    -- Exercise 1: Use w to jump to 'calculate_total'
    -- 'local function calculate_total(price, tax_rate)'
    --  ^0   ^5     ^6        ^15
    -- From col 0: w -> col 6 ('function'), w -> col 15 ('calculate_total')
    -- par = 2
    {
      instruction = 'Use `w` to jump forward word by word. '
        .. 'From "local", jump to "calculate_total" with two presses of `w`.',
      initial_content = C.lua_line,
      initial_cursor = { 1, 0 },
      par = 2,
      hints = {
        '`w` moves the cursor to the start of the next word.',
        'First `w` lands on "function", second `w` lands on "calculate_total".',
        'Optimal: `ww`',
      },
      validation = {
        { type = 'cursor_position', expected = { row = 1, col = 15 } },
      },
      expected_keystrokes = {
        {'w'}, {'w'},
      },
      filetype = 'lua',
    },
    -- Exercise 2: Use b to jump backward
    -- 'const result = get_data(user.id, opts)'
    --  0     6      13 14       23   27 28 30 34
    -- From col 34 ('opts'), b -> col 33 (',') wait...
    -- Let me recount: c(0)o(1)n(2)s(3)t(4) (5)r(6)e(7)s(8)u(9)l(10)t(11) (12)=(13) (14)
    -- g(15)e(16)t(17)_(18)d(19)a(20)t(21)a(22)((23)u(24)s(25)e(26)r(27).(28)i(29)d(30)
    -- ,(31) (32)o(33)p(34)t(35)s(36))(37)
    -- From col 33 ('o' of opts): b -> col 31 (','), b -> col 29 ('i' of id), b -> col 28 ('.'),
    -- b -> col 24 ('u' of user), b -> col 23 ('('), b -> col 15 ('g' of get_data)
    -- That's too complex. Let me use C.lua_line instead.
    -- 'local function calculate_total(price, tax_rate)'
    --  l(0)o(1)c(2)a(3)l(4) (5)f(6)u(7)n(8)c(9)t(10)i(11)o(12)n(13) (14)
    --  c(15)a(16)l(17)c(18)u(19)l(20)a(21)t(22)e(23)_(24)t(25)o(26)t(27)a(28)l(29)
    --  ((30)p(31)r(32)i(33)c(34)e(35),(36) (37)t(38)a(39)x(40)_(41)r(42)a(43)t(44)e(45))(46)
    -- From col 38 ('t' of tax_rate): b -> col 37... wait, col 37 is space.
    -- b from col 38: previous word start. Words: 'tax_rate' starts at 38, before that ','
    -- at 36, 'price' at 31, '(' at 30, 'calculate_total' at 15, 'function' at 6, 'local' at 0
    -- From col 38: b -> col 36 (','), b -> col 31 ('price'), b -> col 30 ('(')
    -- b -> col 15 ('calculate_total')
    -- 4 presses of b from col 38 to col 15. par=4
    {
      instruction = 'Use `b` to jump backward from "tax_rate" to "calculate_total". '
        .. 'Count how many `b` presses it takes.',
      initial_content = C.lua_line,
      initial_cursor = { 1, 38 },
      par = 4,
      hints = {
        '`b` moves to the start of the previous word.',
        'Small words split on punctuation, so `(`, `,` are separate words.',
        'Optimal: `bbbb` — passes through `,`, `price`, `(`',
      },
      validation = {
        { type = 'cursor_position', expected = { row = 1, col = 15 } },
      },
      expected_keystrokes = {
        {'b'}, {'b'}, {'b'}, {'b'},
      },
      filetype = 'lua',
    },
    -- Exercise 3: Use e to jump to end of 'width'
    -- 'self.frame.width = opts.max_width or 80'
    --  s(0)e(1)l(2)f(3).(4)f(5)r(6)a(7)m(8)e(9).(10)w(11)i(12)d(13)t(14)h(15)
    --  From col 0: e -> col 3 (end of 'self'), e -> col 4 (end of '.'),
    --  e -> col 9 (end of 'frame'), e -> col 10 (end of '.'), e -> col 15 (end of 'width')
    -- par = 5
    {
      instruction = 'Use `e` to jump forward to the end of each word until you reach '
        .. 'the "h" at the end of "width".',
      initial_content = C.css_rule,
      initial_cursor = { 1, 0 },
      par = 5,
      hints = {
        '`e` moves to the end of the current or next word.',
        'Dots and punctuation are their own words, so `self.frame.width` has five word-ends.',
        'Optimal: `eeeee` — lands on "f", ".", "e", ".", "h"',
      },
      validation = {
        { type = 'cursor_position', expected = { row = 1, col = 15 } },
      },
      expected_keystrokes = {
        {'e'}, {'e'}, {'e'}, {'e'}, {'e'},
      },
      filetype = 'lua',
    },
    -- Exercise 4: Use W (big WORD) to jump forward
    -- 'local path = /home/user/docs/file.txt'
    --  ^0    ^6    ^10^13
    -- WORDs (whitespace-delimited): 'local'(0), 'path'(6), '='(10), '/home/...'(13) -- wait
    -- l(0)o(1)c(2)a(3)l(4) (5)p(6)a(7)t(8)h(9) (10)=(11) (12)/(13)h(14)...
    -- W from 0 -> 6 ('path'), W -> 10 ('='), W -> 13 ('/home/...')  -- wait, col 10 is '='
    -- Actually: '=' is at col 11 not 10. Let me recount.
    -- l(0)o(1)c(2)a(3)l(4) (5)p(6)a(7)t(8)h(9) (10)=(11) (12)/(13)
    -- W from 0: next whitespace boundary -> col 6 (start of 'path')
    -- W from 6: -> col 11 (start of '=')  -- wait, col 10 is space
    -- Actually 'local'(0-4), space(5), 'path'(6-9), space(10), '='(11), space(12), '/'(13)
    -- W from 0 -> 6, W from 6 -> 11, W from 11 -> 13
    -- 3 presses of W to reach col 13. par = 3
    {
      instruction = 'Use `W` (big WORD) to jump from "local" to the path "/home/user/docs/file.txt". '
        .. 'Big WORD treats any non-whitespace sequence as one unit.',
      initial_content = C.path_line,
      initial_cursor = { 1, 0 },
      par = 3,
      hints = {
        '`W` jumps to the start of the next whitespace-delimited WORD.',
        'The entire path is one big WORD because it contains no spaces.',
        'Optimal: `WWW` — passes through "path", "="',
      },
      validation = {
        { type = 'cursor_position', expected = { row = 1, col = 13 } },
      },
      expected_keystrokes = {
        {'shift','w'}, {'shift','w'}, {'shift','w'},
      },
      filetype = 'lua',
    },
    -- Exercise 5: Use ge to jump backward to end of previous word
    -- 'self.frame.width = opts.max_width or 80'
    --  s(0)e(1)l(2)f(3).(4)f(5)r(6)a(7)m(8)e(9).(10)w(11)i(12)d(13)t(14)h(15)
    --   (16)=(17) (18)o(19)p(20)t(21)s(22).(23)m(24)a(25)x(26)_(27)w(28)i(29)d(30)t(31)h(32)
    --   (33)o(34)r(35) (36)8(37)0(38)
    -- From col 34 ('o' of 'or'): ge -> col 32 ('h' end of 'max_width')
    -- par = 2 (g, e)
    {
      instruction = 'Use `ge` to move backward to the end of the previous word. '
        .. 'Your cursor is on "or" — jump back to the "h" at the end of "max_width".',
      initial_content = C.css_rule,
      initial_cursor = { 1, 34 },
      par = 2,
      hints = {
        '`ge` moves backward to the end of the previous word.',
        'It is the reverse of `e` — instead of forward-to-end, it goes backward-to-end.',
        'Optimal: `ge`',
      },
      validation = {
        { type = 'cursor_position', expected = { row = 1, col = 32 } },
      },
      expected_keystrokes = {
        {'g'}, {'e'},
      },
      filetype = 'lua',
    },
    -- Exercise 6: Use B (big WORD backward)
    -- 'return self.config.timeout + default_value'
    -- WORDs: 'return'(0-5), 'self.config.timeout'(7-25), '+'(27), 'default_value'(29-41)
    -- From col 29 ('d' of default_value): B -> col 27 ('+'), B -> col 7 ('s' of self.config.timeout)
    -- par = 2
    {
      instruction = 'Use `B` to jump backward by big WORD. From "default_value", '
        .. 'jump back to the start of "self.config.timeout". '
        .. 'Notice how `B` treats the entire dotted chain as one WORD.',
      initial_content = C.dot_chain,
      initial_cursor = { 1, 29 },
      par = 2,
      hints = {
        '`B` moves backward to the start of the previous whitespace-delimited WORD.',
        'Two jumps: "default_value" -> "+" -> "self.config.timeout".',
        'Optimal: `BB`',
      },
      validation = {
        { type = 'cursor_position', expected = { row = 1, col = 7 } },
      },
      expected_keystrokes = {
        {'shift','b'}, {'shift','b'},
      },
      filetype = 'lua',
    },
    -- Exercise 7: Use E to jump to end of big WORD
    -- 'local path = /home/user/docs/file.txt'
    --  From col 13 ('/'): E -> end of '/home/user/docs/file.txt' at col 36
    -- par = 1
    {
      instruction = 'Use `E` to jump to the end of the current big WORD. '
        .. 'Your cursor is on the "/" — the entire path is one WORD.',
      initial_content = C.path_line,
      initial_cursor = { 1, 13 },
      par = 1,
      hints = {
        '`E` moves to the end of the current or next whitespace-delimited WORD.',
        'Since the path has no spaces, `E` jumps all the way to "t" in ".txt".',
        'Optimal: `E`',
      },
      validation = {
        { type = 'cursor_position', expected = { row = 1, col = 36 } },
      },
      expected_keystrokes = {
        {'shift','e'},
      },
      filetype = 'lua',
    },
    -- Exercise 8: Use gE to jump backward to end of previous big WORD
    -- 'return self.config.timeout + default_value'
    --  r(0)e(1)t(2)u(3)r(4)n(5) (6)s(7)e(8)l(9)f(10).(11)c(12)o(13)n(14)f(15)i(16)g(17)
    --  .(18)t(19)i(20)m(21)e(22)o(23)u(24)t(25) (26)+(27) (28)d(29)e(30)f(31)a(32)u(33)
    --  l(34)t(35)_(36)v(37)a(38)l(39)u(40)e(41)
    -- WORDs: 'return'(0-5), 'self.config.timeout'(7-25), '+'(27), 'default_value'(29-41)
    -- From col 29 ('d' of 'default_value'): gE -> col 27 (end of '+' WORD)
    -- That's just '+' which is boring. Let me adjust.
    -- From col 27 ('+'): gE -> col 25 ('t', end of 'self.config.timeout')
    -- par = 2 (g, E)
    {
      instruction = 'Use `gE` to jump backward to the end of the previous big WORD. '
        .. 'Your cursor is on "+" — jump back to the "t" at the end of "self.config.timeout".',
      initial_content = C.dot_chain,
      initial_cursor = { 1, 27 },
      par = 2,
      hints = {
        '`gE` is the big-WORD version of `ge` — it moves backward to the end of the previous WORD.',
        'The entire dotted chain "self.config.timeout" is one WORD.',
        'Optimal: `gE`',
      },
      validation = {
        { type = 'cursor_position', expected = { row = 1, col = 25 } },
      },
      expected_keystrokes = {
        {'g'}, {'shift','e'},
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { 'w', 'b', 'e', 'ge', 'W', 'B', 'E', 'gE' },
  xp_base = 100,

  summary = {
    text = 'Word motions are your primary horizontal navigation tool. '
      .. 'Small-word motions (`w`, `b`, `e`, `ge`) split on punctuation — useful for precise edits. '
      .. 'Big-WORD motions (`W`, `B`, `E`, `gE`) split only on whitespace — useful for jumping over '
      .. 'paths, URLs, and dotted identifiers. Choosing the right one gets you where you need to be '
      .. 'in fewer keystrokes.',
    key_takeaways = {
      '`w`/`b` move by word starts, `e`/`ge` move by word ends',
      'Big-WORD (`W`/`B`/`E`/`gE`) treats non-whitespace runs as single units',
      'Use small-word for code tokens, big-WORD for paths and URLs',
    },
    next_lesson = '1.8',
  },
}
