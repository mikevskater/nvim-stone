-- stone/data/belts/green/lesson_04.lua
-- Lesson 4.4: One-Shot Normal Mode — Ctrl-o {normal command}

return {
  id = '4.4',
  belt = 4,
  lesson = 4,
  title = 'One-Shot Normal Mode',
  belt_name = 'green',
  estimated_minutes = 5,
  concepts = { 'insert-ctrl-o', 'one-shot-normal' },

  intro = {
    text = '`Ctrl-o` in insert mode lets you execute exactly one normal-mode command, then automatically '
      .. 'returns you to insert mode. This is incredibly powerful for quick adjustments mid-typing: '
      .. 'jump to a different line, delete a word, scroll the screen, indent — all without the '
      .. '`Esc`-command-`i` round trip. Think of it as a one-shot portal into normal mode. The cursor '
      .. 'position is preserved (unless your command moves it), and you\'re back in insert mode '
      .. 'instantly after the command completes.',
    key_takeaways = {
      '`Ctrl-o` executes one normal-mode command then returns to insert mode',
      'Works with any normal-mode command: motions, operators, scrolling',
      'Cursor returns to its position unless the command moved it',
      'Avoids the Esc-command-i round trip for quick adjustments',
    },
    demo = {
      description = 'Watch how Ctrl-o lets you scroll and jump without leaving insert mode.',
      keystrokes = { 'A', ' ', 'h', 'e', 'l', 'l', 'o', '<C-o>', '0', 'w', 'o', 'r', 'l', 'd', '<Esc>' },
      initial_content = {
        'say',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'You are in insert mode typing on line 2. You realize line 1 needs a semicolon '
        .. 'at the end. Use `Ctrl-o` to execute `A;` — wait, `Ctrl-o` only runs ONE command. '
        .. 'Instead, use `Ctrl-o k` to move up, then `Ctrl-o A` to append at end, type `;`, '
        .. 'then use `Ctrl-o j` to return to line 2.',
      initial_content = {
        'let x = 10',
        'let y = ',
      },
      initial_cursor = { 2, 8 },
      start_in_insert = true,
      par = 10,
      hints = {
        '`Ctrl-o` only executes ONE normal command. You need multiple `Ctrl-o` combos.',
        'Sequence: `<C-o>k<C-o>A;<C-o>j` to go up, append semicolon, come back.',
        'Then type `20<Esc>` to finish line 2.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'let x = 10;',
          'let y = 20',
        } },
      },
      expected_keystrokes = {
        {'ctrl','o'}, {'k'},
        {'ctrl','o'}, {'shift','a'},
        {';'},
        {'ctrl','o'}, {'j'},
        {'2'}, {'0'},
        {'escape'},
      },
      filetype = 'javascript',
    },
    {
      instruction = 'You are in insert mode typing a comment. Use `Ctrl-o >>` to indent the current '
        .. 'line one level without leaving insert mode, then continue typing.',
      initial_content = {
        'function setup()',
        'local cfg = {}',
        'end',
      },
      initial_cursor = { 2, 14 },
      start_in_insert = true,
      par = 4,
      hints = {
        '`Ctrl-o >>` indents the current line one shiftwidth level.',
        'After the indent, you\'re automatically back in insert mode.',
        'Optimal: `<C-o>>><Esc>` (4 keystrokes: Ctrl-o, >, >, Esc)',
      },
      validation = {
        { type = 'regex_match', pattern = '^%s+local cfg = {}' , line = 2 },
      },
      expected_keystrokes = {
        {'ctrl','o'},
        {'shift','.'}, {'shift','.'},
        {'escape'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'You are in insert mode at the end of a long line. Use `Ctrl-o zz` to center '
        .. 'the current line on screen without leaving insert mode. Then type ` -- centered` '
        .. 'to prove you\'re still in insert mode.',
      initial_content = {
        '',
        '',
        '',
        '',
        '',
        '',
        '',
        '',
        'local result = compute(alpha, beta, gamma, delta)',
        '',
        '',
        '',
      },
      initial_cursor = { 9, 50 },
      start_in_insert = true,
      par = 15,
      hints = {
        '`Ctrl-o zz` centers the screen on the current line.',
        'After centering, type ` -- centered` and press `<Esc>`.',
        'Optimal: `<C-o>zz -- centered<Esc>` (15 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', line = 9, expected_line = 'local result = compute(alpha, beta, gamma, delta) -- centered' },
      },
      expected_keystrokes = {
        {'ctrl','o'},
        {'z'}, {'z'},
        {'space'},
        {'-'}, {'-'},
        {'space'},
        {'c'}, {'e'}, {'n'}, {'t'}, {'e'}, {'r'}, {'e'}, {'d'},
        {'escape'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'You are in insert mode on line 3 and need to delete line 1 without leaving '
        .. 'insert mode. Use `Ctrl-o` to run `dd` on line 1: first `Ctrl-o k` to go up, then '
        .. '`Ctrl-o k` again, then `Ctrl-o dd` to delete, then continue on your line.',
      initial_content = {
        '-- TODO: remove this debug line',
        'local name = "Alice"',
        'local greeting = ',
      },
      initial_cursor = { 3, 17 },
      start_in_insert = true,
      par = 12,
      hints = {
        'You need to navigate up two lines and delete, all via `Ctrl-o`.',
        'Sequence: `<C-o>gg<C-o>dd` deletes line 1 (gg jumps to first line, dd deletes it).',
        'Then type `"Hi"<Esc>` to finish line 2.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local name = "Alice"',
          'local greeting = "Hi"',
        } },
      },
      expected_keystrokes = {
        {'ctrl','o'}, {'g'}, {'g'},
        {'ctrl','o'}, {'d'}, {'d'},
        {'shift','\''},
        {'shift','h'}, {'i'},
        {'shift','\''},
        {'escape'},
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { '<C-o>' },
  xp_base = 100,

  summary = {
    text = '`Ctrl-o` is your escape hatch from insert mode — without actually escaping. Any time you '
      .. 'need just one quick normal-mode command (move, delete, scroll, indent), `Ctrl-o` keeps your '
      .. 'flow unbroken. Chain multiple `Ctrl-o` commands for complex adjustments that would otherwise '
      .. 'require leaving insert mode entirely.',
    key_takeaways = {
      '`Ctrl-o zz` to center screen while typing — most common use case',
      '`Ctrl-o >>` / `Ctrl-o <<` to adjust indentation without leaving insert mode',
      '`Ctrl-o dd` to delete a line without leaving insert mode',
      'Chain `Ctrl-o {motion}` for navigation within an insert session',
    },
    next_lesson = '4.5',
  },
}
