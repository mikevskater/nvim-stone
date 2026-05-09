-- stone/data/belts/steel/lesson_08.lua
-- Lesson 9.8: Abbreviations — :abbr :iabbr :cabbr :unabbr

return {
  id = '9.8',
  belt = 9,
  lesson = 8,
  title = 'Abbreviations',
  belt_name = 'steel',
  estimated_minutes = 7,
  concepts = { 'abbreviation', 'insert-abbr', 'cmdline-abbr', 'unabbreviate' },

  intro = {
    text = 'Abbreviations auto-expand short text into longer text as you type. `:iabbr teh the` '
      .. 'corrects "teh" to "the" in insert mode. `:cabbr` works on the command line. `:abbr` '
      .. 'works in both. The expansion triggers when you type a non-keyword character after the '
      .. 'abbreviation (space, enter, punctuation). `:unabbr teh` removes an abbreviation. '
      .. '`:iabbr` with no arguments lists all insert-mode abbreviations.',
    key_takeaways = {
      '`:iabbr short long` — expand in insert mode when you type "short"',
      '`:cabbr short long` — expand on the command line',
      '`:abbr short long` — expand in both insert mode and command line',
      '`:unabbr short` — remove an abbreviation',
      'Expansion triggers on space, enter, or punctuation after the abbreviation',
    },
    demo = {
      description = 'Watch an abbreviation being defined and triggered.',
      keystrokes = { ':', 'i', 'a', 'b', 'b', 'r', ' ', 'f', 'n', ' ', 'f', 'u', 'n', 'c', 't', 'i', 'o', 'n', '<CR>' },
      initial_content = {
        '-- Abbreviations save typing on',
        '-- frequently used text patterns.',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'Fix the abbreviation definitions in this config. Line 2 uses `abr` — it '
        .. 'should be `iabbr`. Line 3 uses `cab` — it should be `cabbr`. Line 4 uses `unab` '
        .. '— it should be `unabbr`.',
      initial_content = {
        '-- Vim abbreviation commands:',
        ':abr teh the',
        ':cab w write',
        ':unab teh',
      },
      initial_cursor = { 2, 1 },
      par = 18,
      hints = {
        'Change the command names: `abr` → `iabbr`, `cab` → `cabbr`, `unab` → `unabbr`.',
        'Use `cw` on each command name to replace it.',
        'Line 2: position on `abr`, `cw` then `iabbr`. Line 3: `cw` then `cabbr`. Line 4: `cw` then `unabbr`.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- Vim abbreviation commands:',
          ':iabbr teh the',
          ':cabbr w write',
          ':unabbr teh',
        } },
      },
      expected_keystrokes = {
        {'s'},
        {'i'}, {'a'}, {'b'},
        {'escape'},
        {'j'},
        {'a'},
        {'b'}, {'r'},
        {'escape'},
        {'j'},
        {'h'},
        {'a'},
        {'b'}, {'r'},
        {'escape'},
      },
      filetype = 'vim',
    },
    {
      instruction = 'Complete this Lua config that sets up abbreviations for common typos. '
        .. 'Replace each `TODO` with the correct misspelled word that should trigger the '
        .. 'correction.',
      initial_content = {
        'local abbrevs = {',
        '  { trigger = "TODO", correction = "the" },',
        '  { trigger = "TODO", correction = "function" },',
        '  { trigger = "TODO", correction = "return" },',
        '}',
      },
      initial_cursor = { 2, 16 },
      par = 24,
      hints = {
        'Common typos: "teh" → "the", "fucntion" → "function", "retrun" → "return".',
        'Use `ci"` to change inside quotes on each `TODO`.',
        'Line 2: `teh`. Line 3: `fucntion`. Line 4: `retrun`.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local abbrevs = {',
          '  { trigger = "teh", correction = "the" },',
          '  { trigger = "fucntion", correction = "function" },',
          '  { trigger = "retrun", correction = "return" },',
          '}',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'i'}, {'shift', "'"},
        {'t'}, {'e'}, {'h'},
        {'escape'},
        {'j'},
        {'c'}, {'i'}, {'shift', "'"},
        {'f'}, {'u'}, {'c'}, {'n'}, {'t'}, {'i'}, {'o'}, {'n'},
        {'escape'},
        {'j'},
        {'shift', 'f'}, {'shift', 't'},
        {'c'}, {'i'}, {'shift', "'"},
        {'r'}, {'e'}, {'t'}, {'r'}, {'u'}, {'n'},
        {'escape'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'This abbreviation reference has the trigger and expansion swapped on lines '
        .. '2 and 3. Fix them: the short trigger should come first, then the long expansion.',
      initial_content = {
        '-- Abbreviation definitions (trigger → expansion):',
        ':iabbr function fn',
        ':iabbr return ret',
        ':iabbr pr print',
      },
      initial_cursor = { 2, 7 },
      par = 12,
      hints = {
        'Lines 2-3 are backwards: `function` should expand to `fn`, not the other way around.',
        'Swap the two words on each line. Line 2: `fn function`. Line 3: `ret return`.',
        'Use `dwea ` `<Esc>p` or similar technique to swap words on each line.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- Abbreviation definitions (trigger → expansion):',
          ':iabbr fn function',
          ':iabbr ret return',
          ':iabbr pr print',
        } },
      },
      expected_keystrokes = {
        {'d'}, {'w'},
        {'shift', 'a'},
        {'space'},
        {'escape'},
        {'p'},
        {'x'},
        {'j'}, {'0'},
        {'w'}, {'w'},
        {'d'}, {'w'},
        {'shift', 'a'},
        {'space'},
        {'escape'},
        {'p'},
        {'x'},
      },
      filetype = 'vim',
    },
  },

  keys_introduced = { ':abbr', ':iabbr', ':cabbr', ':unabbr' },
  xp_base = 110,

  summary = {
    text = 'Abbreviations are Vim\'s built-in text expansion. `:iabbr` for insert mode, `:cabbr` '
      .. 'for the command line. They are perfect for fixing common typos (`:iabbr teh the`) and '
      .. 'expanding shortcuts (`:iabbr fn function`). The expansion triggers automatically when '
      .. 'you type a non-keyword character after the abbreviation.',
    key_takeaways = {
      '`:iabbr short long` auto-expands in insert mode',
      '`:cabbr short long` auto-expands on the command line',
      '`:unabbr short` removes the abbreviation',
      'Triggers on space, enter, or punctuation after typing the abbreviation',
    },
    next_lesson = '9.9',
  },
}
