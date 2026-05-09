-- stone/data/belts/black/lesson_12.lua
-- Lesson 10.12: Digraphs & Special Characters — Ctrl-k, :digraphs, ga

return {
  id = '10.12',
  belt = 10,
  lesson = 12,
  title = 'Digraphs & Special Characters',
  belt_name = 'black',
  estimated_minutes = 7,
  concepts = { 'digraphs', 'special-characters', 'ctrl-k', 'character-info' },

  intro = {
    text = 'Neovim can insert thousands of special characters via digraphs. In insert mode, '
      .. 'press `Ctrl-k` followed by a two-character sequence to insert a special character. '
      .. 'For example, `Ctrl-k Co` inserts `©`, `Ctrl-k TM` inserts `™`, and `Ctrl-k ->` '
      .. 'inserts `→`. Use `:digraphs` to browse the full list, and `ga` in normal mode to '
      .. 'inspect the character under the cursor (showing its ASCII/Unicode value).',
    key_takeaways = {
      '`Ctrl-k {char1}{char2}` in insert mode inserts a digraph character',
      '`:digraphs` lists all available digraph sequences',
      '`ga` shows the ASCII/Unicode value of the character under the cursor',
      'Common digraphs: `Co` = ©, `TM` = ™, `->` = →, `<-` = ←, `-M` = —',
      'Digraphs follow mnemonic patterns: arrow direction, letter pairs, etc.',
    },
    demo = {
      description = 'Watch inserting a copyright symbol using Ctrl-k Co in insert mode.',
      keystrokes = { 'A', ' ', '<C-k>', 'C', 'o', '<Esc>' },
      initial_content = {
        'Copyright 2024 Acme Corp',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'Replace the placeholder `(c)` with the actual copyright symbol. '
        .. 'Position your cursor on the `(` of `(c)`, delete the three characters with `3x`, '
        .. 'then enter insert mode with `i` and type `Ctrl-k Co` to insert `©`.',
      initial_content = {
        '(c) 2024 Acme Corporation. All rights reserved.',
      },
      initial_cursor = { 1, 0 },
      par = 7,
      hints = {
        'First delete `(c)` — press `3x` to remove the three characters.',
        'Enter insert mode with `i`, then press `Ctrl-k` followed by `Co` to insert ©.',
        'Full sequence: `3x` `i` `Ctrl-k` `C` `o` `<Esc>` — the line becomes `© 2024 Acme Corporation...`.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '© 2024 Acme Corporation. All rights reserved.',
        } },
      },
      expected_keystrokes = {
        {'3'}, {'x'},
        {'i'},
        {'ctrl', 'k'},
        {'shift', 'c'}, {'o'},
        {'escape'},
      },
      filetype = 'text',
    },
    {
      instruction = 'This document uses plain ASCII dashes where em dashes belong. Replace '
        .. 'each `--` with a proper em dash `—`. There are two occurrences. '
        .. 'Use `/%-%- ` to find each one, delete the two dashes with `2x`, then insert '
        .. 'the em dash with `i Ctrl-k -M <Esc>`.',
      initial_content = {
        'The quick brown fox-- the one from the story-- jumped over the lazy dog.',
      },
      initial_cursor = { 1, 0 },
      par = 18,
      hints = {
        'Search for `--` with `/--<CR>` to jump to the first occurrence.',
        'Delete the two dashes with `2x`, then `i` `Ctrl-k` `-M` `<Esc>` to insert —.',
        'Press `n` to find the next `--` and repeat: `2x` `i` `Ctrl-k` `-M` `<Esc>`.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'The quick brown fox— the one from the story— jumped over the lazy dog.',
        } },
      },
      expected_keystrokes = {
        {'/'}, {'-'}, {'-'},
        {'enter'},
        {'2'}, {'x'},
        {'i'},
        {'ctrl', 'k'},
        {'-'}, {'shift', 'm'},
        {'escape'},
        {'n'},
        {'2'}, {'x'},
        {'i'},
        {'ctrl', 'k'},
        {'-'}, {'shift', 'm'},
        {'escape'},
      },
      filetype = 'text',
    },
    {
      instruction = 'Add arrow symbols to this legend. Replace the `->` with `→` and the '
        .. '`<-` with `←`. Use search to locate them, delete the two ASCII characters, '
        .. 'and insert the digraph with `Ctrl-k`.',
      initial_content = {
        'Legend:',
        '  Input -> Output',
        '  Error <- Source',
      },
      initial_cursor = { 1, 0 },
      par = 18,
      hints = {
        'Search `/->` to find the arrow. Delete with `2x`, insert with `i Ctrl-k -> <Esc>`.',
        'Then search `/<-` and replace: `2x` `i` `Ctrl-k` `<-` `<Esc>`.',
        'The digraph `->` produces → and `<-` produces ←.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'Legend:',
          '  Input → Output',
          '  Error ← Source',
        } },
      },
      expected_keystrokes = {
        {'/'}, {'-'}, {'shift', '.'},
        {'enter'},
        {'2'}, {'x'},
        {'i'},
        {'ctrl', 'k'},
        {'-'}, {'shift', '.'},
        {'escape'},
        {'/'}, {'shift', ','}, {'-'},
        {'enter'},
        {'2'}, {'x'},
        {'i'},
        {'ctrl', 'k'},
        {'shift', ','}, {'-'},
        {'escape'},
      },
      filetype = 'text',
    },
    {
      instruction = 'Build a properly formatted citation line. Replace the placeholders: '
        .. 'change `(c)` to `©`, `(tm)` to `™`, and `--` to `—`. The result should read: '
        .. '`© 2024 Acme™ — All rights reserved.`',
      initial_content = {
        '(c) 2024 Acme(tm) -- All rights reserved.',
      },
      initial_cursor = { 1, 0 },
      par = 30,
      hints = {
        'Start with `(c)` at position 0: `3x` then `i Ctrl-k Co <Esc>` to insert ©.',
        'Find `(tm)` — delete the 4 characters with `4x`, then `i Ctrl-k TM <Esc>` to insert ™.',
        'Find `--` — delete with `2x`, then `i Ctrl-k -M <Esc>` to insert —.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '© 2024 Acme™ — All rights reserved.',
        } },
      },
      expected_keystrokes = {
        {'3'}, {'x'},
        {'i'},
        {'ctrl', 'k'},
        {'shift', 'c'}, {'o'},
        {'escape'},
        {'f'}, {'shift', '9'},
        {'4'}, {'x'},
        {'i'},
        {'ctrl', 'k'},
        {'shift', 't'}, {'shift', 'm'},
        {'escape'},
        {'f'}, {'-'},
        {'2'}, {'x'},
        {'i'},
        {'ctrl', 'k'},
        {'-'}, {'shift', 'm'},
        {'escape'},
      },
      filetype = 'text',
    },
  },

  keys_introduced = { 'Ctrl-k', ':digraphs', 'ga' },
  xp_base = 140,

  summary = {
    text = 'Digraphs give you access to hundreds of special characters without leaving Neovim. '
      .. 'Press `Ctrl-k` in insert mode followed by a two-character mnemonic to insert symbols '
      .. 'like ©, ™, —, →, and many more. Use `:digraphs` to browse what is available and `ga` '
      .. 'to inspect any character under the cursor. This is essential for technical writing, '
      .. 'documentation, and internationalization work.',
    key_takeaways = {
      '`Ctrl-k Co` = ©, `Ctrl-k TM` = ™, `Ctrl-k -M` = — (em dash)',
      '`Ctrl-k ->` = →, `Ctrl-k <-` = ← (arrows)',
      '`:digraphs` lists all available sequences',
      '`ga` reveals the Unicode value of the character under the cursor',
    },
    next_lesson = '10.13',
  },
}
