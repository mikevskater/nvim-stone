-- stone/data/belts/white/lesson_01.lua
-- Lesson 1.1: The Two Worlds — Normal mode vs Insert mode

local C = {
  empty = { '' },
  greeting = { 'Hello, world!' },
  lua_hello = {
    'local msg = "Hello"',
    'print(msg)',
  },
  shopping = {
    'milk',
    'eggs',
    'bread',
  },
}

return {
  id = '1.1',
  belt = 1,
  lesson = 1,
  title = 'The Two Worlds',
  belt_name = 'white',
  estimated_minutes = 3,
  concepts = { 'normal-mode', 'insert-mode', 'mode-switching' },

  intro = {
    text = 'Vim has two primary modes: Normal mode and Insert mode. '
      .. 'In Normal mode, every key is a command — you move, delete, copy, and paste. '
      .. 'In Insert mode, keys type text just like any other editor. '
      .. 'Press `i` to enter Insert mode, and `Esc` to return to Normal mode. '
      .. 'You will spend most of your time in Normal mode, dipping into Insert mode only to add text.',
    key_takeaways = {
      'Normal mode is for commands, Insert mode is for typing',
      'Press `i` to enter Insert mode',
      'Press `Esc` to return to Normal mode',
      'You start in Normal mode when you open a file',
    },
  },

  exercises = {
    -- Exercise 1: Type "Hello" on an empty line
    -- Keystrokes: i H e l l o <Esc> = 7
    {
      instruction = 'You are in Normal mode. Press `i` to enter Insert mode, '
        .. 'then type "Hello" (without quotes), then press `Esc` to return to Normal mode.',
      initial_content = C.empty,
      initial_cursor = { 1, 0 },
      par = 7,
      hints = {
        'Press `i` to enter Insert mode — the cursor should not move.',
        'Now type the five letters: H e l l o',
        'Optimal: `iHello<Esc>`',
      },
      validation = {
        { type = 'buffer_match', expected = { 'Hello' } },
      },
      expected_keystrokes = {
        {'i'},
        {'shift','h'}, {'e'}, {'l'}, {'l'}, {'o'},
        {'escape'},
      },
      filetype = 'text',
    },
    -- Exercise 2: Fix "wrld" -> "world"
    -- Cursor is on 'l' (col 8). Press i to insert before 'l', type 'o', press Esc = 3
    {
      instruction = 'The buffer contains a sentence with a typo. The cursor is on the "r" in "wrld". '
        .. 'Enter Insert mode with `i`, type the missing letter "o" before it, then press `Esc`.',
      initial_content = { 'Hello, wrld!' },
      initial_cursor = { 1, 8 },
      par = 3,
      hints = {
        'The cursor is on "r" — pressing `i` lets you insert before it.',
        'Type "o" to fix the spelling, then press `Esc` to return to Normal mode.',
        'Optimal: `io<Esc>`',
      },
      validation = {
        { type = 'buffer_match', expected = C.greeting },
      },
      expected_keystrokes = {
        {'i'}, {'o'}, {'escape'},
      },
      filetype = 'text',
    },
    -- Exercise 3: Type "vim is powerful" then Esc
    -- Keystrokes: i + 14 chars ("vim is powerful") + Esc = 16
    {
      instruction = 'Practice switching modes: enter Insert mode, type "vim is powerful", '
        .. 'then return to Normal mode with `Esc`.',
      initial_content = C.empty,
      initial_cursor = { 1, 0 },
      par = 16,
      hints = {
        'Press `i` to enter Insert mode.',
        'Type: vim is powerful (14 characters including spaces).',
        'Optimal: `ivim is powerful<Esc>`',
      },
      validation = {
        { type = 'buffer_match', expected = { 'vim is powerful' } },
      },
      expected_keystrokes = {
        {'i'},
        {'v'}, {'i'}, {'m'}, {'space'},
        {'i'}, {'s'}, {'space'},
        {'p'}, {'o'}, {'w'}, {'e'}, {'r'}, {'f'}, {'u'}, {'l'},
        {'escape'},
      },
      filetype = 'text',
    },
    -- Exercise 4: Insert "butter" on line 2
    -- Cursor on line 2, col 0. Keystrokes: i b u t t e r Esc = 8
    {
      instruction = 'Your cursor is on the empty line 2. Enter Insert mode and type "butter", '
        .. 'then press `Esc` to return to Normal mode.',
      initial_content = { 'milk', '', 'bread' },
      initial_cursor = { 2, 0 },
      par = 8,
      hints = {
        'The cursor is already on line 2 — just press `i` to start inserting.',
        'Type "butter" (6 characters), then press `Esc`.',
        'Optimal: `ibutter<Esc>`',
      },
      validation = {
        { type = 'buffer_match', expected = { 'milk', 'butter', 'bread' } },
      },
      expected_keystrokes = {
        {'i'},
        {'b'}, {'u'}, {'t'}, {'t'}, {'e'}, {'r'},
        {'escape'},
      },
      filetype = 'text',
    },
    -- Exercise 5: Fix "Hllo" -> "Hello"
    -- Cursor on 'H' (col 0). Need to insert 'e' after 'H'. Move right with l to col 1,
    -- then i, type 'e', Esc. That's l i e Esc = 4. Or: cursor at col 1, i e Esc = 3.
    -- Let's put cursor at col 1 (on the first 'l'), press i, type 'e', Esc = 3.
    {
      instruction = 'The buffer says "Hllo, Vim!" — the "e" is missing. Your cursor is on '
        .. 'the first "l". Press `i` to insert before the cursor, type "e", then press `Esc`.',
      initial_content = { 'Hllo, Vim!' },
      initial_cursor = { 1, 1 },
      par = 3,
      hints = {
        'The cursor is on the "l" — pressing `i` will let you type before it.',
        'Type "e" to spell "Hello", then press `Esc`.',
        'Optimal: `ie<Esc>`',
      },
      validation = {
        { type = 'buffer_match', expected = { 'Hello, Vim!' } },
      },
      expected_keystrokes = {
        {'i'}, {'e'}, {'escape'},
      },
      filetype = 'text',
    },
    -- Exercise 6: Type "I love Neovim" then Esc
    -- Keystrokes: i + 13 chars ("I love Neovim") + Esc = 15
    {
      instruction = 'Enter Insert mode, type "I love Neovim", then press `Esc` to return '
        .. 'to Normal mode. The key thing is always returning to Normal mode when done.',
      initial_content = C.empty,
      initial_cursor = { 1, 0 },
      par = 15,
      hints = {
        'Press `i` first to enter Insert mode.',
        'Type "I love Neovim" — remember the capital I and N.',
        'Optimal: `iI love Neovim<Esc>`',
      },
      validation = {
        { type = 'buffer_match', expected = { 'I love Neovim' } },
      },
      expected_keystrokes = {
        {'i'},
        {'shift','i'}, {'space'},
        {'l'}, {'o'}, {'v'}, {'e'}, {'space'},
        {'shift','n'}, {'e'}, {'o'}, {'v'}, {'i'}, {'m'},
        {'escape'},
      },
      filetype = 'text',
    },
  },

  keys_introduced = { 'i', '<Esc>' },
  xp_base = 100,

  summary = {
    text = 'You now know the most fundamental concept in Vim: there are two worlds. '
      .. 'Normal mode is your home base — you will always return here. '
      .. 'Insert mode is where you type, but you visit it briefly and leave. '
      .. 'Every time you finish typing, press `Esc` to come back to Normal mode.',
    key_takeaways = {
      '`i` enters Insert mode before the cursor',
      '`Esc` returns to Normal mode — always come back',
      'Normal mode is the default state of Vim',
    },
    next_lesson = '1.2',
  },
}
