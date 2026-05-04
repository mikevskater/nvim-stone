-- stone/data/belts/white/lesson_10.lua
-- Lesson 1.10: Searching Basics — / ? n N * #

local C = {
  lua_validate = {
    'function validate(input)',           -- 1
    '  if not input then',                -- 2
    '    local msg = "missing input"',    -- 3
    '    log.warn(msg)',                   -- 4
    '    return nil, error(msg)',          -- 5
    '  end',                              -- 6
    '  return true',                      -- 7
    'end',                                -- 8
  },
  config_module = {
    'local M = {}',                       -- 1
    '',                                   -- 2
    'M.defaults = {',                     -- 3
    '  timeout = 5000,',                  -- 4
    '  retries = 3,',                     -- 5
    '}',                                  -- 6
    '',                                   -- 7
    'function M.setup(config)',           -- 8
    '  M.config = vim.tbl_deep_extend("force", M.defaults, config or {})', -- 9
    '  if M.config.timeout < 0 then',     -- 10
    '    M.config.timeout = 0',           -- 11
    '  end',                              -- 12
    'end',                                -- 13
    '',                                   -- 14
    'return M',                           -- 15
  },
  repeated_words = {
    'The cat sat on the mat.',            -- 1
    'The cat chased the mouse.',          -- 2
    'The dog watched the cat.',           -- 3
    'The cat slept on the rug.',          -- 4
  },
}

return {
  id = '1.10',
  belt = 1,
  lesson = 10,
  title = 'Searching Basics',
  belt_name = 'white',
  estimated_minutes = 5,
  concepts = { 'forward-search', 'backward-search', 'n-next', 'N-prev', 'star-search', 'hash-search' },

  intro = {
    text = 'Search is one of the fastest ways to navigate. '
      .. '`/pattern` searches forward, `?pattern` searches backward. '
      .. 'After a search, `n` repeats the search in the same direction and `N` reverses it. '
      .. '`*` searches forward for the word under the cursor, and `#` searches backward for it. '
      .. 'These six commands turn any visible word into a teleport target.',
    key_takeaways = {
      '`/pattern<CR>` searches forward for "pattern"',
      '`?pattern<CR>` searches backward for "pattern"',
      '`n` repeats last search, `N` reverses direction',
      '`*` searches forward for word under cursor, `#` searches backward',
    },
  },

  exercises = {
    -- Exercise 1: /error<CR>
    -- Line 5: '    return nil, error(msg)'
    -- Cols: ' '=0,1,2,3, r=4,e=5,t=6,u=7,r=8,n=9,' '=10,n=11,i=12,l=13,','=14,' '=15,
    --        e=16,r=17,r=18,o=19,r=20,'('=21,m=22,s=23,g=24,')'=25
    -- 'error' starts at col 16. Keystrokes: /error<CR> = 7.
    {
      instruction = 'Use `/error` followed by Enter to search forward for the word "error".',
      initial_content = C.lua_validate,
      initial_cursor = { 1, 0 },
      par = 7,
      hints = {
        'Press `/` to open the search prompt at the bottom of the screen.',
        'Type `error` and press Enter — the cursor jumps to the first match.',
        'Optimal: `/error<CR>`',
      },
      validation = {
        { type = 'cursor_position', expected = { row = 5, col = 16 } },
      },
      expected_keystrokes = {
        {'/'},
        {'e'}, {'r'}, {'r'}, {'o'}, {'r'},
        {'enter'},
      },
      filetype = 'lua',
    },
    -- Exercise 2: /config<CR>
    -- Line 8: 'function M.setup(config)' -> config at col 18.
    -- f=0,u=1,n=2,c=3,t=4,i=5,o=6,n=7,' '=8,M=9,.=10,s=11,e=12,t=13,u=14,p=15,'('=16,
    -- c=17... wait: 'function M.setup(config)'
    -- f(0)u(1)n(2)c(3)t(4)i(5)o(6)n(7) (8)M(9).(10)s(11)e(12)t(13)u(14)p(15)((16)c(17)o(18)n(19)f(20)i(21)g(22))(23)
    -- Hmm that gives 'config' at col 17. Let me recount carefully:
    -- 'function M.setup(config)'
    --  f=0, u=1, n=2, c=3, t=4, i=5, o=6, n=7, ' '=8, M=9, .=10, s=11, e=12, t=13, u=14, p=15
    --  (=16, c=17, o=18, n=19, f=20, i=21, g=22, )=23
    -- So 'config' starts at col 17. Keystrokes: /config<CR> = 8.
    {
      instruction = 'Use `/config` followed by Enter to find the first occurrence of "config".',
      initial_content = C.config_module,
      initial_cursor = { 1, 0 },
      par = 8,
      hints = {
        'Press `/`, type `config`, then press Enter.',
        'The cursor will land on the first match — in the function signature on line 8.',
        'Optimal: `/config<CR>`',
      },
      validation = {
        { type = 'cursor_position', expected = { row = 8, col = 17 } },
      },
      expected_keystrokes = {
        {'/'},
        {'c'}, {'o'}, {'n'}, {'f'}, {'i'}, {'g'},
        {'enter'},
      },
      filetype = 'lua',
    },
    -- Exercise 3: Search then n to next match
    -- /config<CR> from line 1 -> line 8 col 17, then n -> line 9 col 4.
    -- par = 9 (/config<CR> = 8, n = 1)
    {
      instruction = 'Search for "config" with `/config` and Enter, which will land on the first match. '
        .. 'Then press `n` to jump to the next occurrence.',
      initial_content = C.config_module,
      initial_cursor = { 1, 0 },
      par = 9,
      hints = {
        'First type `/config<CR>` to find the first match (in the function signature).',
        'Then press `n` to cycle to the next match — `n` repeats the search forward.',
        'Optimal: `/config<CR>n`',
      },
      validation = {
        { type = 'cursor_position', expected = { row = 9, col = 4 } },
      },
      expected_keystrokes = {
        {'/'},
        {'c'}, {'o'}, {'n'}, {'f'}, {'i'}, {'g'},
        {'enter'},
        {'n'},
      },
      filetype = 'lua',
    },
    -- Exercise 4: Search then n then N to go back
    -- /config<CR> from line 1 -> line 8 col 17, n -> line 9 col 4, N -> line 8 col 17.
    -- par = 10 (/config<CR> = 8, n = 1, N = 1)
    {
      instruction = 'Search for "config" with `/config` and Enter, press `n` to go to the next match, '
        .. 'then press `N` to reverse direction and go back to the previous match.',
      initial_content = C.config_module,
      initial_cursor = { 1, 0 },
      par = 10,
      hints = {
        'After searching, `n` goes forward through matches and `N` goes backward.',
        'The sequence is: `/config<CR>` then `n` then `N` — you end up back at the first match.',
        'Optimal: `/config<CR>nN`',
      },
      checkpoints = {
        { validation = {
          { type = 'cursor_position', expected = { row = 9, col = 4 } },
        } },
      },
      validation = {
        { type = 'cursor_position', expected = { row = 8, col = 17 } },
      },
      expected_keystrokes = {
        {'/'},
        {'c'}, {'o'}, {'n'}, {'f'}, {'i'}, {'g'},
        {'enter'},
        {'n'}, {'shift','n'},
      },
      filetype = 'lua',
    },
    -- Exercise 5: * to search word under cursor
    -- Line 1: 'The cat sat on the mat.' -> cat at col 4.
    -- * searches forward. Next 'cat' is line 2, col 4. par = 1.
    {
      instruction = 'Your cursor is on "cat" in line 1. Press `*` to search forward '
        .. 'for the word under the cursor.',
      initial_content = C.repeated_words,
      initial_cursor = { 1, 4 },
      par = 1,
      hints = {
        '`*` automatically grabs the word under the cursor and searches forward.',
        'No need to type the word — it is picked up from the cursor position.',
        'Optimal: `*`',
      },
      validation = {
        { type = 'cursor_position', expected = { row = 2, col = 4 } },
      },
      expected_keystrokes = {
        {'shift','8'},
      },
      filetype = 'text',
    },
    -- Exercise 6: # to search backward
    -- Line 3: 'The dog watched the cat.' -> T=0,h=1,e=2,' '=3,d=4,o=5,g=6,' '=7,
    --   w=8,a=9,t=10,c=11,h=12,e=13,d=14,' '=15,t=16,h=17,e=18,' '=19,c=20,a=21,t=22,.=23
    -- 'cat' starts at col 20. # searches backward. Previous 'cat' is line 2, col 4. par = 1.
    {
      instruction = 'Your cursor is on "cat" at the end of line 3. Press `#` to search '
        .. 'backward for the previous occurrence of "cat".',
      initial_content = C.repeated_words,
      initial_cursor = { 3, 20 },
      par = 1,
      hints = {
        '`#` works like `*` but searches backward instead of forward.',
        'It grabs the word under the cursor and finds the previous match.',
        'Optimal: `#`',
      },
      validation = {
        { type = 'cursor_position', expected = { row = 2, col = 4 } },
      },
      expected_keystrokes = {
        {'shift','3'},
      },
      filetype = 'text',
    },
    -- Exercise 7: ?msg<CR> backward search
    -- Cursor at line 8 col 0. Searching backward for 'msg'.
    -- 'msg' appears on lines 3, 4, 5. Backward from line 8 finds line 5 first.
    -- Line 5: '    return nil, error(msg)'
    -- ' '=0,1,2,3, r=4,e=5,t=6,u=7,r=8,n=9,' '=10,n=11,i=12,l=13,','=14,' '=15,
    --  e=16,r=17,r=18,o=19,r=20,'('=21,m=22,s=23,g=24,')'=25
    -- 'msg' starts at col 22. Keystrokes: ?msg<CR> = 5.
    {
      instruction = 'Use `?msg` followed by Enter to search backward for "msg". '
        .. 'Your cursor is on the last line.',
      initial_content = C.lua_validate,
      initial_cursor = { 8, 0 },
      par = 5,
      hints = {
        'Press `?` to start a backward search, then type the term.',
        '`?` works just like `/` but searches upward through the file.',
        'Optimal: `?msg<CR>`',
      },
      validation = {
        { type = 'cursor_position', expected = { row = 5, col = 22 } },
      },
      expected_keystrokes = {
        {'shift','/'},
        {'m'}, {'s'}, {'g'},
        {'enter'},
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { '/', '?', 'n', 'N', '*', '#' },
  xp_base = 100,

  summary = {
    text = 'Search is your fastest navigation tool. `/pattern` and `?pattern` let you jump '
      .. 'to any text instantly, and `n`/`N` cycle through matches without re-typing. '
      .. '`*` and `#` are even faster when your cursor is already on the word you want. '
      .. 'Combine search with line navigation (`{n}G`) and you can reach any position in any file.',
    key_takeaways = {
      '`/` searches forward, `?` searches backward',
      '`n` repeats last search, `N` reverses it',
      '`*` and `#` search for the word under the cursor (forward and backward)',
    },
    next_lesson = '1.11',
  },
}
