-- stone/data/belts/green/lesson_02.lua
-- Lesson 4.2: Delete in Insert Mode — Ctrl-h Ctrl-w Ctrl-u

return {
  id = '4.2',
  belt = 4,
  lesson = 2,
  title = 'Delete in Insert Mode',
  belt_name = 'green',
  estimated_minutes = 4,
  concepts = { 'insert-ctrl-h', 'insert-ctrl-w', 'insert-ctrl-u' },

  intro = {
    text = 'You don\'t have to leave insert mode just to fix a typo. Vim provides three deletion shortcuts '
      .. 'that work while you\'re still typing: `Ctrl-h` deletes the character before the cursor (like '
      .. 'Backspace), `Ctrl-w` deletes the word before the cursor, and `Ctrl-u` deletes everything from '
      .. 'the cursor back to the start of the line. These work in insert mode and on the command line, '
      .. 'making them universally useful. Master these and you\'ll rarely need to reach for Backspace '
      .. 'or leave insert mode to fix mistakes.',
    key_takeaways = {
      '`Ctrl-h` deletes one character before cursor (same as Backspace)',
      '`Ctrl-w` deletes the word before cursor',
      '`Ctrl-u` deletes from cursor to start of line',
      'All three work in insert mode AND on the Vim command line',
    },
    demo = {
      description = 'Watch how Ctrl-w and Ctrl-u quickly erase without leaving insert mode.',
      keystrokes = { 'A', ' ', 'o', 'o', 'p', 's', '<C-w>', 'g', 'o', 'o', 'd', '<Esc>' },
      initial_content = {
        'this is',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'You are in insert mode at the end of "mistakke". Delete the extra "k" using '
        .. '`Ctrl-h` (one character back), then type `e` to fix the word to "mistake".',
      initial_content = {
        'This is a common mistakk',
      },
      initial_cursor = { 1, 24 },
      start_in_insert = true,
      par = 3,
      hints = {
        '`Ctrl-h` deletes one character to the left, just like Backspace.',
        'Press `Ctrl-h` to delete the extra "k", then type `e`.',
        'Optimal: `<C-h>e<Esc>` (3 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'This is a common mistake',
        } },
      },
      expected_keystrokes = {
        {'ctrl','h'},
        {'e'},
        {'escape'},
      },
      filetype = 'text',
    },
    {
      instruction = 'You are in insert mode after typing "wrong_variable". Delete the entire word using '
        .. '`Ctrl-w`, then type `correct_name`.',
      initial_content = {
        'local wrong_variable = 42',
      },
      initial_cursor = { 1, 20 },
      start_in_insert = true,
      par = 15,
      hints = {
        '`Ctrl-w` deletes the word before the cursor while staying in insert mode.',
        'Press `Ctrl-w` to remove "wrong_variable", then type `correct_name`.',
        'Optimal: `<C-w>correct_name<Esc>` (15 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local correct_name = 42',
        } },
      },
      expected_keystrokes = {
        {'ctrl','w'},
        {'c'}, {'o'}, {'r'}, {'r'}, {'e'}, {'c'}, {'t'},
        {'shift','-'},
        {'n'}, {'a'}, {'m'}, {'e'},
        {'escape'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'You are in insert mode at the end of a badly typed line. Delete everything you typed '
        .. 'on this line using `Ctrl-u`, then type `print("fixed")`.',
      initial_content = {
        'def process():',
        '    pritn(wrogn_valu',
      },
      initial_cursor = { 2, 20 },
      start_in_insert = true,
      par = 17,
      hints = {
        '`Ctrl-u` deletes from the cursor back to the start of the line (or start of insert).',
        'Press `Ctrl-u` to clear the garbled text, then type the correct code.',
        'Optimal: `<C-u>    print("fixed")<Esc>` (17 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'def process():',
          '    print("fixed")',
        } },
      },
      expected_keystrokes = {
        {'ctrl','u'},
        {'space'}, {'space'}, {'space'}, {'space'},
        {'p'}, {'r'}, {'i'}, {'n'}, {'t'},
        {'shift','9'},
        {'shift','\''},
        {'f'}, {'i'}, {'x'}, {'e'}, {'d'},
        {'shift','\''},
        {'shift','0'},
        {'escape'},
      },
      filetype = 'python',
    },
    {
      instruction = 'You are in insert mode. The line has "config.settigns.value". Delete back through '
        .. '"settigns" using `Ctrl-w` twice (once for "settigns", once for the dot), then type '
        .. '`.settings.value` to fix the typo.',
      initial_content = {
        'return config.settigns.value',
      },
      initial_cursor = { 1, 21 },
      start_in_insert = true,
      par = 19,
      hints = {
        '`Ctrl-w` considers punctuation boundaries. The dot may be its own "word" or grouped differently.',
        'You may need multiple `Ctrl-w` presses to delete back through the dot and the misspelled word.',
        'Optimal: `<C-w><C-w>.settings.value<Esc>` (19 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'return config.settings.value',
        } },
      },
      expected_keystrokes = {
        {'ctrl','w'}, {'ctrl','w'},
        {'.'},
        {'s'}, {'e'}, {'t'}, {'t'}, {'i'}, {'n'}, {'g'}, {'s'},
        {'.'},
        {'v'}, {'a'}, {'l'}, {'u'}, {'e'},
        {'escape'},
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { '<C-h>', '<C-w>', '<C-u>' },
  xp_base = 100,

  summary = {
    text = 'Insert-mode deletion shortcuts let you fix mistakes at typing speed without ever switching '
      .. 'modes. `Ctrl-h` for a character, `Ctrl-w` for a word, `Ctrl-u` for the whole line — three '
      .. 'levels of "undo what I just typed" that become second nature with practice.',
    key_takeaways = {
      '`Ctrl-h` = delete one character (works everywhere, not just Vim)',
      '`Ctrl-w` = delete one word back — the fastest way to retype a mistyped identifier',
      '`Ctrl-u` = nuke the whole line entry — start fresh without leaving insert mode',
    },
    next_lesson = '4.3',
  },
}
