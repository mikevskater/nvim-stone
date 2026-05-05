-- stone/data/belts/green/lesson_06.lua
-- Lesson 4.6: Insert Literal & Digraphs — Ctrl-v {char} Ctrl-k {digraph}

return {
  id = '4.6',
  belt = 4,
  lesson = 6,
  title = 'Insert Literal & Digraphs',
  belt_name = 'green',
  estimated_minutes = 5,
  concepts = { 'insert-ctrl-v', 'insert-ctrl-k', 'literal-char', 'digraph' },

  intro = {
    text = '`Ctrl-v` in insert mode inserts the next character literally — even control characters or '
      .. 'special keys that Vim would normally interpret. `Ctrl-v <Tab>` inserts a real tab character '
      .. 'even if `expandtab` is on. `Ctrl-v 065` inserts the character with decimal code 65 (which '
      .. 'is "A"). `Ctrl-v u00e9` inserts a Unicode character (e with accent). `Ctrl-k` followed by '
      .. 'a two-character digraph code inserts special characters: `Ctrl-k ->` gives you a right '
      .. 'arrow, `Ctrl-k >=` gives you a greater-than-or-equal sign. Use `:digraphs` to see all '
      .. 'available codes.',
    key_takeaways = {
      '`Ctrl-v` inserts the next keystroke literally (bypasses Vim interpretation)',
      '`Ctrl-v <Tab>` inserts a real tab even with expandtab',
      '`Ctrl-v {decimal}` or `Ctrl-v u{hex}` inserts by character code',
      '`Ctrl-k {two-chars}` inserts a digraph (special character)',
    },
    demo = {
      description = 'Watch Ctrl-v insert a literal tab and Ctrl-k insert a special character.',
      keystrokes = { 'A', '<C-v>', '9', '<C-k>', '-', '>', '<Esc>' },
      initial_content = {
        'arrow: ',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'You are in insert mode. Insert a literal tab character using `Ctrl-v <Tab>` '
        .. 'between "key" and "value" to create a tab-separated line.',
      initial_content = {
        'keyvalue',
      },
      initial_cursor = { 1, 3 },
      start_in_insert = true,
      par = 4,
      hints = {
        '`Ctrl-v` followed by `<Tab>` inserts a real tab character.',
        'Position is already between "key" and "value". Just press `Ctrl-v <Tab>`.',
        'Optimal: `<C-v><Tab><Esc>` (4 keystrokes: Ctrl-v, Tab, Esc)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'key\tvalue',
        } },
      },
      expected_keystrokes = {
        {'ctrl','v'},
        {'tab'},
        {'escape'},
      },
      filetype = 'text',
    },
    {
      instruction = 'Insert the copyright symbol using the digraph `Ctrl-k Co`. You are in '
        .. 'insert mode after "Copyright ".',
      initial_content = {
        'Copyright  2024 Acme Corp',
      },
      initial_cursor = { 1, 10 },
      start_in_insert = true,
      par = 5,
      hints = {
        '`Ctrl-k` followed by two characters inserts a digraph.',
        'The digraph code for the copyright symbol is `Co`.',
        'Optimal: `<C-k>Co<Esc>` (5 keystrokes: Ctrl-k, C, o, Esc)',
      },
      validation = {
        { type = 'regex_match', pattern = 'Copyright .+ 2024 Acme Corp', line = 1 },
      },
      expected_keystrokes = {
        {'ctrl','k'},
        {'shift','c'},
        {'o'},
        {'escape'},
      },
      filetype = 'text',
    },
    {
      instruction = 'Insert the right arrow character using `Ctrl-k ->`. You are in insert mode '
        .. 'between "input " and " output" to create "input -> output".',
      initial_content = {
        'input  output',
      },
      initial_cursor = { 1, 6 },
      start_in_insert = true,
      par = 5,
      hints = {
        '`Ctrl-k ->` inserts a right arrow character.',
        'Position is between the two spaces. Press `Ctrl-k` then `-` then `>`.',
        'Optimal: `<C-k>-><Esc>` (5 keystrokes)',
      },
      validation = {
        { type = 'regex_match', pattern = 'input .+ output', line = 1 },
      },
      expected_keystrokes = {
        {'ctrl','k'},
        {'-'},
        {'shift','.'},
        {'escape'},
      },
      filetype = 'text',
    },
    {
      instruction = 'Insert a literal `Escape` character (shown as `^[` in the buffer) using '
        .. '`Ctrl-v <Esc>`. This is useful for terminal escape sequences in scripts. You are in '
        .. 'insert mode at the end of line 1.',
      initial_content = {
        'RESET="',
        '"',
      },
      initial_cursor = { 1, 7 },
      start_in_insert = true,
      par = 4,
      hints = {
        '`Ctrl-v <Esc>` inserts a literal Escape character instead of leaving insert mode.',
        'The character will show as `^[` in the buffer.',
        'Optimal: `<C-v><Esc><Esc>` (4 keystrokes: Ctrl-v, Esc to insert literal, Esc to exit)',
      },
      validation = {
        { type = 'regex_match', pattern = 'RESET="', line = 1 },
      },
      expected_keystrokes = {
        {'ctrl','v'},
        {'escape'},
        {'escape'},
      },
      filetype = 'sh',
    },
  },

  keys_introduced = { '<C-v>', '<C-k>' },
  xp_base = 100,

  summary = {
    text = '`Ctrl-v` and `Ctrl-k` handle the edge cases of text insertion — characters that Vim '
      .. 'would otherwise interpret or that aren\'t on your keyboard. `Ctrl-v` is your "insert '
      .. 'literally" escape hatch, and `Ctrl-k` gives you access to hundreds of special characters '
      .. 'through memorable two-character codes.',
    key_takeaways = {
      '`Ctrl-v <Tab>` for real tabs regardless of expandtab setting',
      '`Ctrl-v <Esc>` for literal escape characters in scripts',
      '`Ctrl-k` digraphs: `Co` for copyright, `->` for arrow, `>=` for greater-or-equal',
      '`:digraphs` to browse all available digraph codes',
    },
    next_lesson = '4.7',
  },
}
