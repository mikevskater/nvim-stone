-- stone/data/belts/white/lesson_12.lua
-- Lesson 1.12: Putting It Together — White Belt capstone

local C = {
  -- 'fucntion' typo on line 4: f(0)u(1)c(2)n(3)t(4)i(5)o(6)n(7)
  -- Fix: swap c and n -> 'function'
  buggy_module = {
    'local M = {}',                      -- 1
    '',                                  -- 2
    '--- Create a handler',              -- 3
    'fucntion M.create(name)',           -- 4
    '  local handler = {',               -- 5
    '    nme = name,',                   -- 6
    '    active = true,',                -- 7
    '  }',                               -- 8
    '  return handler',                  -- 9
    'end',                               -- 10
    '',                                  -- 11
    'return M',                          -- 12
  },
  messy_config = {
    'host = "localhost"',                -- 1
    'port = 8080',                       -- 2
    '',                                  -- 3
    'debug = true',                      -- 4
    'verbose = true',                    -- 5
    '',                                  -- 6
    'timeout = 5000',                    -- 7
    'retries = 3',                       -- 8
  },
  code_with_todos = {
    'function process(data)',            -- 1
    '  -- TODO: validate input',         -- 2
    '  local result = transform(data)',  -- 3
    '  print("DEBUG: result =", result)', -- 4
    '  return result',                   -- 5
    'end',                               -- 6
  },
}

return {
  id = '1.12',
  belt = 1,
  lesson = 12,
  title = 'Putting It Together',
  belt_name = 'white',
  estimated_minutes = 6,
  concepts = {
    'combined-navigation', 'mode-switching', 'word-motions-applied',
    'file-nav-applied', 'search-applied', 'delete-applied',
  },

  intro = {
    text = 'Time to combine everything from the White Belt. These exercises require mode switching, '
      .. 'insertion, deletion, navigation, and search — all skills from lessons 1 through 11. '
      .. 'There is no single right way, but efficient solutions use fewer keystrokes. '
      .. 'Think about your destination first, then pick the fastest motion to get there.',
    key_takeaways = {
      'Real editing combines motions, mode switches, and deletes fluidly',
      'Think destination first, then pick the fastest motion',
      'Minimize keystrokes by choosing the right tool for each situation',
    },
  },

  exercises = {
    -- Exercise 1: Fix 'fucntion' -> 'function' on line 4
    -- Approach: 4G -> col 0 of line 4. 'fucntion M.create(name)'
    --   f(0)u(1)c(2)n(3)t(4)i(5)o(6)n(7)
    -- ll to reach col 2 (on 'c'), x deletes 'c' (line becomes 'funtion M.create(name)'),
    -- cursor on 'n' at col 2. p pastes 'c' after cursor -> 'function M.create(name)'.
    -- 4G(2) + ll(2) + x(1) + p(1) = 6.
    {
      instruction = 'Fix the typo on line 4: "fucntion" should be "function". '
        .. 'Navigate there, delete the misplaced "c" with `x`, then paste it '
        .. 'in the correct position with `p`.',
      initial_content = C.buggy_module,
      initial_cursor = { 1, 0 },
      par = 6,
      hints = {
        'Use `4G` to jump to line 4, then `ll` to move to the "c" at column 2.',
        'Press `x` to delete the "c", then `p` to paste it after the cursor.',
        'Optimal: `4Gllxp` (6 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local M = {}',
          '',
          '--- Create a handler',
          'function M.create(name)',
          '  local handler = {',
          '    nme = name,',
          '    active = true,',
          '  }',
          '  return handler',
          'end',
          '',
          'return M',
        } },
      },
      expected_keystrokes = {
        {'4'}, {'shift','g'},
        {'l'}, {'l'},
        {'x'}, {'p'},
      },
      filetype = 'lua',
    },
    -- Exercise 2: Fix 'nme' -> 'name' on line 6
    -- Line 6: '    nme = name,' -> ' '(0,1,2,3), n(4), m(5), e(6)
    -- Approach: 6G + w (to 'nme' at col 4) + a (append after 'n') + 'a' + Esc
    -- Wait: w from col 0 lands on 'n' at col 4. Cursor on 'n'. Press 'a' to append
    -- after 'n', type 'a', Esc. 6G(2) + w(1) + a(1) + a(1) + Esc(1) = 6.
    {
      instruction = 'Fix the typo on line 6: "nme" should be "name". '
        .. 'Navigate there and insert the missing "a" after the "n".',
      initial_content = C.buggy_module,
      initial_cursor = { 1, 0 },
      par = 6,
      hints = {
        'Use `6G` to jump to line 6, then `w` to land on "nme".',
        'Press `a` to append after the "n", type `a`, then press `Esc`.',
        'Optimal: `6Gwaa<Esc>` (6 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local M = {}',
          '',
          '--- Create a handler',
          'fucntion M.create(name)',
          '  local handler = {',
          '    name = name,',
          '    active = true,',
          '  }',
          '  return handler',
          'end',
          '',
          'return M',
        } },
      },
      expected_keystrokes = {
        {'6'}, {'shift','g'},
        {'w'},
        {'a'}, {'a'}, {'escape'},
      },
      filetype = 'lua',
    },
    -- Exercise 3: Delete the DEBUG print on line 4
    -- Line 4: '  print("DEBUG: result =", result)'
    -- Approach: 4G + dd. 4G(2) + dd(2) = 4.
    {
      instruction = 'Delete the debug print statement on line 4. '
        .. 'It should not be in production code.',
      initial_content = C.code_with_todos,
      initial_cursor = { 1, 0 },
      par = 4,
      hints = {
        'Use `4G` to jump to line 4 (the print statement).',
        'Then press `dd` to delete the entire line.',
        'Optimal: `4Gdd` (4 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'function process(data)',
          '  -- TODO: validate input',
          '  local result = transform(data)',
          '  return result',
          'end',
        } },
      },
      expected_keystrokes = {
        {'4'}, {'shift','g'},
        {'d'}, {'d'},
      },
      filetype = 'lua',
    },
    -- Exercise 4: Navigate to last line and append ' -- v1.0'
    -- Last line (12): 'return M'. G + A + ' -- v1.0' + Esc.
    -- G(1) + A(1) + ' -- v1.0'(8) + Esc(1) = 11.
    {
      instruction = 'Navigate to the last line and append " -- v1.0" at the end. '
        .. 'Use `G` to go to the last line and `A` to append.',
      initial_content = C.buggy_module,
      initial_cursor = { 1, 0 },
      par = 11,
      hints = {
        'Press `G` to jump to the last line ("return M").',
        'Press `A` to start appending at the end of the line.',
        'Optimal: `GA -- v1.0<Esc>` (11 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local M = {}',
          '',
          '--- Create a handler',
          'fucntion M.create(name)',
          '  local handler = {',
          '    nme = name,',
          '    active = true,',
          '  }',
          '  return handler',
          'end',
          '',
          'return M -- v1.0',
        } },
      },
      expected_keystrokes = {
        {'shift','g'},
        {'shift','a'},
        {'space'}, {'-'}, {'-'}, {'space'},
        {'v'}, {'1'}, {'.'}, {'0'},
        {'escape'},
      },
      filetype = 'lua',
    },
    -- Exercise 5: Delete blank line and debug/verbose lines
    -- Original lines 3(blank), 4(debug), 5(verbose) need deleting.
    -- After: host, port, (blank from line 6), timeout, retries.
    -- Approach: 3G + dd + dd + dd = 2+2+2+2 = 8.
    {
      instruction = 'Clean up the config: delete the blank line 3, then delete "debug = true" '
        .. 'and "verbose = true" (which shift up after the first delete). Three `dd` commands total.',
      initial_content = C.messy_config,
      initial_cursor = { 1, 0 },
      par = 8,
      hints = {
        'Use `3G` to jump to the blank line 3, then `dd` to delete it.',
        'Lines shift up — "debug = true" is now line 3. Delete it with `dd`, then delete "verbose = true" with another `dd`.',
        'Optimal: `3Gdddddd` (8 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'host = "localhost"',
          'port = 8080',
          '',
          'timeout = 5000',
          'retries = 3',
        } },
      },
      expected_keystrokes = {
        {'3'}, {'shift','g'},
        {'d'}, {'d'}, {'d'}, {'d'}, {'d'}, {'d'},
      },
      filetype = 'lua',
    },
    -- Exercise 6: Use search to find 'TODO' and delete that line
    -- Line 2: '  -- TODO: validate input'
    -- /TODO<CR> = 6 keystrokes (/, T, O, D, O, <CR>), then dd = 2. Total = 8.
    {
      instruction = 'Use search to find "TODO" and delete that line. '
        .. 'The comment is a placeholder that needs to be removed.',
      initial_content = C.code_with_todos,
      initial_cursor = { 1, 0 },
      par = 8,
      hints = {
        'Type `/TODO` then Enter to jump to the TODO comment.',
        'Once there, press `dd` to delete the entire line.',
        'Optimal: `/TODO<CR>dd` (8 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'function process(data)',
          '  local result = transform(data)',
          '  print("DEBUG: result =", result)',
          '  return result',
          'end',
        } },
      },
      expected_keystrokes = {
        {'/'},
        {'shift','t'}, {'shift','o'}, {'shift','d'}, {'shift','o'},
        {'enter'},
        {'d'}, {'d'},
      },
      filetype = 'lua',
    },
    -- Exercise 7: Add a header line using gg + O
    -- Content: C.buggy_module. Cursor at {6,0}.
    -- gg(2) + O(1) + '-- Module: handlers'(19) + Esc(1) = 23.
    {
      instruction = 'Add a new first line "-- Module: handlers" above the existing code. '
        .. 'Use `gg` to jump to the top, then `O` to open a line above.',
      initial_content = C.buggy_module,
      initial_cursor = { 6, 0 },
      par = 23,
      hints = {
        'Press `gg` to jump to line 1, then `O` (uppercase) to open a new line above.',
        'Type "-- Module: handlers" then press `Esc`.',
        'Optimal: `ggO-- Module: handlers<Esc>` (23 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- Module: handlers',
          'local M = {}',
          '',
          '--- Create a handler',
          'fucntion M.create(name)',
          '  local handler = {',
          '    nme = name,',
          '    active = true,',
          '  }',
          '  return handler',
          'end',
          '',
          'return M',
        } },
      },
      expected_keystrokes = {
        {'g'}, {'g'},
        {'shift','o'},
        {'-'}, {'-'}, {'space'},
        {'shift','m'}, {'o'}, {'d'}, {'u'}, {'l'}, {'e'},
        {'shift',';'}, {'space'},
        {'h'}, {'a'}, {'n'}, {'d'}, {'l'}, {'e'}, {'r'}, {'s'},
        {'escape'},
      },
      filetype = 'lua',
    },
  },

  keys_introduced = {},
  xp_base = 150,

  summary = {
    text = 'Congratulations — you have completed the White Belt! You can now switch modes, '
      .. 'insert and delete text, navigate by character, word, line, paragraph, and file, '
      .. 'undo and redo changes, and use search to jump anywhere. '
      .. 'These fundamentals are the building blocks for everything that follows. '
      .. 'In the Yellow Belt, you will learn operators like `d`, `c`, and `y` combined with motions '
      .. '— the composable grammar that makes Vim truly powerful.',
    key_takeaways = {
      'Vim editing is about composing small, precise actions',
      'Choose the right motion for each distance: hjkl (short), w/b/e (medium), /? (long), gg/G (file-wide)',
      'Practice these basics until they become automatic — speed comes from muscle memory',
    },
    next_lesson = nil,
  },
}
