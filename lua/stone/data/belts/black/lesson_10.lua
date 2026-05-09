-- stone/data/belts/black/lesson_10.lua
-- Lesson 10.10: Spell Checking — :set spell, ]s, [s, z=, zg, zw, zug

return {
  id = '10.10',
  belt = 10,
  lesson = 10,
  title = 'Spell Checking',
  belt_name = 'black',
  estimated_minutes = 7,
  concepts = { 'spell-checking', 'spell-navigation', 'spell-correction', 'spell-wordlist' },

  intro = {
    text = 'Vim has a built-in spell checker activated with `:set spell`. Misspelled words are '
      .. 'highlighted automatically. Press `]s` to jump to the next misspelled word and `[s` to jump '
      .. 'to the previous one. With the cursor on a misspelled word, press `z=` to see a list of '
      .. 'suggested corrections. If a word is correct but not in the dictionary (like a technical '
      .. 'term), press `zg` to add it to your personal word list. Press `zw` to mark a word as '
      .. 'incorrect, and `zug` to undo a `zg` addition. Spell checking is invaluable for writing '
      .. 'documentation, commit messages, and comments.',
    key_takeaways = {
      '`:set spell` enables spell checking; `:set nospell` disables it',
      '`]s` jumps to the next misspelled word; `[s` jumps to the previous',
      '`z=` shows spelling suggestions for the word under the cursor',
      '`zg` adds a word to the personal dictionary; `zw` marks it as wrong',
      '`zug` undoes the last `zg` (removes word from personal dictionary)',
    },
    demo = {
      description = 'Watch spell navigation: move between misspelled words and fix them.',
      keystrokes = { 'c', 'i', 'w', 'r', 'e', 'c', 'e', 'i', 'v', 'e', '<Esc>' },
      initial_content = {
        'The package was recieve by the customer.',
        'They were very hapy with the delivery.',
        'All items were in excelent condition.',
      },
      initial_cursor = { 1, 20 },
    },
  },

  exercises = {
    {
      instruction = 'Fix the misspelled words in this documentation comment. Change `recieve` to '
        .. '`receive` on line 2 and `seperate` to `separate` on line 3. In practice, `]s` would '
        .. 'jump you to each misspelled word and `z=` would suggest corrections.',
      initial_content = {
        '-- HTTP Client Module',
        '-- This module will recieve data from the API',
        '-- and seperate the response into chunks.',
        '-- Each chunk is processed independently.',
      },
      initial_cursor = { 2, 21 },
      par = 28,
      hints = {
        'Navigate to `recieve` on line 2 and use `ciw` to change it to `receive`.',
        'Then move to `seperate` on line 3 and change it to `separate`.',
        'Use `ciw` on each word, type the correction, `<Esc>`, then navigate to the next.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- HTTP Client Module',
          '-- This module will receive data from the API',
          '-- and separate the response into chunks.',
          '-- Each chunk is processed independently.',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'i'}, {'w'},
        {'r'}, {'e'}, {'c'}, {'e'}, {'i'}, {'v'}, {'e'},
        {'escape'},
        {'j'}, {'0'},
        {'f'}, {'s'},
        {'c'}, {'i'}, {'w'},
        {'s'}, {'e'}, {'p'}, {'a'}, {'r'}, {'a'}, {'t'}, {'e'},
        {'escape'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Fix three spelling errors in this Git commit message. Change `refactored` is '
        .. 'correct, but `authentification` should be `authentication` (line 2), `implmented` should '
        .. 'be `implemented` (line 3), and `dependancies` should be `dependencies` (line 4).',
      initial_content = {
        'Refactored the login system:',
        '- Updated authentification logic',
        '- Implmented rate limiting',
        '- Cleaned up dependancies',
      },
      initial_cursor = { 2, 10 },
      par = 50,
      hints = {
        'Change `authentification` to `authentication` on line 2 using `ciw`.',
        'Move to line 3 and fix `Implmented` to `Implemented`, then line 4 `dependancies` to `dependencies`.',
        'Use `ciw` on each misspelled word, type the correction, `<Esc>`, then navigate to the next.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'Refactored the login system:',
          '- Updated authentication logic',
          '- Implemented rate limiting',
          '- Cleaned up dependencies',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'i'}, {'w'},
        {'a'}, {'u'}, {'t'}, {'h'}, {'e'}, {'n'}, {'t'}, {'i'}, {'c'}, {'a'}, {'t'}, {'i'}, {'o'}, {'n'},
        {'escape'},
        {'j'}, {'0'},
        {'shift', 'w'},
        {'c'}, {'i'}, {'w'},
        {'shift', 'i'}, {'m'}, {'p'}, {'l'}, {'e'}, {'m'}, {'e'}, {'n'}, {'t'}, {'e'}, {'d'},
        {'escape'},
        {'j'},
        {'shift', '4'},
        {'b'},
        {'c'}, {'i'}, {'w'},
        {'d'}, {'e'}, {'p'}, {'e'}, {'n'}, {'d'}, {'e'}, {'n'}, {'c'}, {'i'}, {'e'}, {'s'},
        {'escape'},
      },
      filetype = 'gitcommit',
    },
    {
      instruction = 'This README has spelling issues in technical prose. Fix `occurence` to '
        .. '`occurrence` on line 2, and `neccessary` to `necessary` on line 3.',
      initial_content = {
        '## Error Handling',
        'Each occurence of a timeout is logged.',
        'Retries are not always neccessary, but',
        'they improve reliability significantly.',
      },
      initial_cursor = { 2, 5 },
      par = 30,
      hints = {
        'Change `occurence` to `occurrence` on line 2.',
        'Then change `neccessary` to `necessary` on line 3.',
        'Use `ciw` on each misspelled word, type the correction, `<Esc>`, then navigate to the next.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '## Error Handling',
          'Each occurrence of a timeout is logged.',
          'Retries are not always necessary, but',
          'they improve reliability significantly.',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'i'}, {'w'},
        {'o'}, {'c'}, {'c'}, {'u'}, {'r'}, {'r'}, {'e'}, {'n'}, {'c'}, {'e'},
        {'escape'},
        {'j'},
        {'f'}, {'n'},
        {'c'}, {'i'}, {'w'},
        {'n'}, {'e'}, {'c'}, {'e'}, {'s'}, {'s'}, {'a'}, {'r'}, {'y'},
        {'escape'},
      },
      filetype = 'markdown',
    },
    {
      instruction = 'Complete this spell-checking reference card. Replace each `???` with the '
        .. 'correct command: line 2 is `]s`, line 3 is `z=`, line 4 is `zg`.',
      initial_content = {
        '-- Spell Checking Reference:',
        '-- ??? = jump to next misspelled word',
        '-- ??? = show spelling suggestions',
        '-- ??? = add word to personal dictionary',
        '-- zw = mark word as incorrect',
      },
      initial_cursor = { 2, 3 },
      par = 16,
      hints = {
        'Replace `???` on line 2 with `]s`, line 3 with `z=`, line 4 with `zg`.',
        'Use `cW` to change each `???` placeholder, then navigate to the next line.',
        'Position on each `???` and change it to the correct command.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- Spell Checking Reference:',
          '-- ]s = jump to next misspelled word',
          '-- z= = show spelling suggestions',
          '-- zg = add word to personal dictionary',
          '-- zw = mark word as incorrect',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'shift', 'w'},
        {']'}, {'s'},
        {'escape'},
        {'j'}, {'shift', 'b'}, {'c'}, {'shift', 'w'},
        {'z'}, {'='},
        {'escape'},
        {'j'}, {'shift', 'b'}, {'c'}, {'shift', 'w'},
        {'z'}, {'g'},
        {'escape'},
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { ']s', '[s', 'z=', 'zg', 'zw', 'zug' },
  xp_base = 120,

  summary = {
    text = 'Vim\'s built-in spell checker is activated with `:set spell` and works in any buffer. '
      .. 'Navigate misspelled words with `]s` / `[s`, see suggestions with `z=`, and manage your '
      .. 'personal dictionary with `zg` (add) and `zw` (remove). For programming, use '
      .. '`:set spell spelllang=en_us` and Vim will intelligently check only comments and strings '
      .. 'in code files, leaving identifiers alone. Spell checking is especially valuable for '
      .. 'documentation, commit messages, and prose.',
    key_takeaways = {
      '`:set spell` enables checking; `]s` / `[s` navigate errors',
      '`z=` suggests corrections for the word under the cursor',
      '`zg` adds a word to your dictionary; `zw` marks one as wrong',
      'In code files, Vim spell-checks only comments and strings',
    },
    next_lesson = '10.11',
  },
}
