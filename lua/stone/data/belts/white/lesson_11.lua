-- stone/data/belts/white/lesson_11.lua
-- Lesson 1.11: Sentence & Paragraph Jumps — ( ) { }

local C = {
  lua_functions = {
    'function greet(name)',              -- 1
    '  return "Hello, " .. name',       -- 2
    'end',                              -- 3
    '',                                 -- 4
    'function farewell(name)',           -- 5
    '  return "Goodbye, " .. name',     -- 6
    'end',                              -- 7
    '',                                 -- 8
    'function ask(question)',            -- 9
    '  return question .. "?"',         -- 10
    'end',                              -- 11
  },
  prose = {
    'Vim is a modal text editor. It was created by Bram Moolenaar in 1991.',   -- 1
    'It is based on the older vi editor. Vim stands for Vi IMproved.',          -- 2
    '',                                                                         -- 3
    'Vim uses modes to separate editing from navigation. Normal mode is',       -- 4
    'the default. Insert mode lets you type text.',                             -- 5
    '',                                                                         -- 6
    'Learning Vim takes practice. But once mastered, it is incredibly fast.',   -- 7
  },
  python_classes = {
    'class Dog:',                        -- 1
    '    def __init__(self, name):',     -- 2
    '        self.name = name',          -- 3
    '',                                  -- 4
    'class Cat:',                        -- 5
    '    def __init__(self, name):',     -- 6
    '        self.name = name',          -- 7
    '',                                  -- 8
    'class Bird:',                       -- 9
    '    def __init__(self, name):',     -- 10
    '        self.name = name',          -- 11
  },
}

return {
  id = '1.11',
  belt = 1,
  lesson = 11,
  title = 'Sentence & Paragraph Jumps',
  belt_name = 'white',
  estimated_minutes = 4,
  concepts = { 'paragraph-forward', 'paragraph-backward', 'sentence-forward', 'sentence-backward' },

  intro = {
    text = 'Code is organized in blocks separated by blank lines, and prose is organized in sentences. '
      .. '`}` jumps forward to the next blank line (paragraph boundary), `{` jumps backward to the previous. '
      .. '`)` moves forward to the next sentence, `(` moves backward to the previous sentence. '
      .. 'In code, paragraph motions are especially useful because functions and classes '
      .. 'are typically separated by blank lines.',
    key_takeaways = {
      '`}` jumps forward to the next blank line',
      '`{` jumps backward to the previous blank line',
      '`)` jumps forward to the next sentence',
      '`(` jumps backward to the previous sentence',
    },
  },

  exercises = {
    -- Exercise 1: } forward to first blank line
    -- Cursor at line 1. } jumps to line 4 (blank). par = 1.
    {
      instruction = 'Use `}` to jump forward to the first blank line. '
        .. 'In code, blank lines separate logical blocks like functions.',
      initial_content = C.lua_functions,
      initial_cursor = { 1, 0 },
      par = 1,
      hints = {
        '`}` jumps forward to the next blank line (paragraph boundary).',
        'The first blank line in this code is line 4, between the two functions.',
        'Optimal: `}`',
      },
      validation = {
        { type = 'cursor_position', expected = { row = 4, col = 0 } },
      },
      expected_keystrokes = {
        {'shift',']'},
      },
      filetype = 'lua',
    },
    -- Exercise 2: } from blank line to next blank line
    -- Cursor at line 4. } jumps to line 8 (next blank). par = 1.
    {
      instruction = 'You are on the blank line at line 4. Press `}` again to jump '
        .. 'to the next paragraph boundary.',
      initial_content = C.lua_functions,
      initial_cursor = { 4, 0 },
      par = 1,
      hints = {
        '`}` keeps jumping forward to each successive blank line.',
        'The next blank line is line 8, between the second and third functions.',
        'Optimal: `}`',
      },
      validation = {
        { type = 'cursor_position', expected = { row = 8, col = 0 } },
      },
      expected_keystrokes = {
        {'shift',']'},
      },
      filetype = 'lua',
    },
    -- Exercise 3: { backward to previous blank line
    -- Cursor at line 8. { jumps back to line 4. par = 1.
    {
      instruction = 'You are on the blank line at line 8. Use `{` to jump backward '
        .. 'to the previous paragraph boundary.',
      initial_content = C.lua_functions,
      initial_cursor = { 8, 0 },
      par = 1,
      hints = {
        '`{` is the reverse of `}` — it jumps backward to the previous blank line.',
        'From line 8, the previous blank line is line 4.',
        'Optimal: `{`',
      },
      validation = {
        { type = 'cursor_position', expected = { row = 4, col = 0 } },
      },
      expected_keystrokes = {
        {'shift','['},
      },
      filetype = 'lua',
    },
    -- Exercise 4: } with Python classes
    -- Cursor at line 1. } jumps to line 4. par = 1.
    {
      instruction = 'Use `}` to jump between class definitions. '
        .. 'Each class is separated by a blank line.',
      initial_content = C.python_classes,
      initial_cursor = { 1, 0 },
      par = 1,
      hints = {
        '`}` works the same way regardless of language — it finds blank lines.',
        'The first blank line separates `Dog` from `Cat`.',
        'Optimal: `}`',
      },
      validation = {
        { type = 'cursor_position', expected = { row = 4, col = 0 } },
      },
      expected_keystrokes = {
        {'shift',']'},
      },
      filetype = 'python',
    },
    -- Exercise 5: ) forward to next sentence
    -- Line 1: 'Vim is a modal text editor. It was created by Bram Moolenaar in 1991.'
    -- Cursor at {1,0}. ) jumps to the next sentence start.
    -- 'Vim is a modal text editor. It was created...'
    --  V=0,i=1,m=2,' '=3,i=4,s=5,' '=6,a=7,' '=8,m=9,o=10,d=11,a=12,l=13,' '=14,
    --  t=15,e=16,x=17,t=18,' '=19,e=20,d=21,i=22,t=23,o=24,r=25,.=26,' '=27,I=28
    -- Next sentence 'It' starts at col 28. But wait, that's after '. ' so sentence
    -- starts at 'I'. Let me recount: after 'editor.' the space is at 27, 'I' at 28.
    -- Actually: V(0)i(1)m(2) (3)i(4)s(5) (6)a(7) (8)m(9)o(10)d(11)a(12)l(13) (14)
    --   t(15)e(16)x(17)t(18) (19)e(20)d(21)i(22)t(23)o(24)r(25).(26) (27)I(28)t(29)
    -- So 'It' starts at col 28. par = 1.
    {
      instruction = 'Use `)` to jump forward to the next sentence. '
        .. 'Vim recognizes sentences by punctuation followed by whitespace.',
      initial_content = C.prose,
      initial_cursor = { 1, 0 },
      par = 1,
      hints = {
        '`)` moves forward to the start of the next sentence.',
        'A sentence ends with `.`, `!`, or `?` followed by a space or newline.',
        'Optimal: `)`',
      },
      validation = {
        { type = 'cursor_position', expected = { row = 1, col = 28 } },
      },
      expected_keystrokes = {
        {'shift','0'},
      },
      filetype = 'text',
    },
    -- Exercise 6: ( backward to previous sentence
    -- Cursor at {1, 28} ('It was created...'). ( goes to previous sentence start.
    -- Previous sentence is 'Vim is a modal...' at {1, 0}. par = 1.
    {
      instruction = 'Your cursor is on "It was created" in the middle of line 1. '
        .. 'Use `(` to jump backward to the previous sentence.',
      initial_content = C.prose,
      initial_cursor = { 1, 28 },
      par = 1,
      hints = {
        '`(` moves backward to the start of the previous sentence.',
        'The previous sentence begins at the very start of line 1.',
        'Optimal: `(`',
      },
      validation = {
        { type = 'cursor_position', expected = { row = 1, col = 0 } },
      },
      expected_keystrokes = {
        {'shift','9'},
      },
      filetype = 'text',
    },
  },

  keys_introduced = { '(', ')', '{', '}' },
  xp_base = 100,

  summary = {
    text = 'Paragraph and sentence motions give you medium-range navigation. '
      .. '`}` and `{` are invaluable in code — they hop between functions, classes, and blocks '
      .. 'separated by blank lines. `)` and `(` are great for prose and comments. '
      .. 'Combine with counts for even faster movement: `3}` jumps three paragraphs forward.',
    key_takeaways = {
      '`}` and `{` jump by blank-line-delimited blocks (paragraphs)',
      '`)` and `(` jump by sentences (punctuation boundaries)',
      'Especially useful in code where functions are separated by blank lines',
    },
    next_lesson = '1.12',
  },
}
