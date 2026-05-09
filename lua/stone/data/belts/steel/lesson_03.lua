-- stone/data/belts/steel/lesson_03.lua
-- Lesson 9.3: Ranges — :1,5 :% :. :'<,'> :.+1,.+5 :/pat1/,/pat2/

return {
  id = '9.3',
  belt = 9,
  lesson = 3,
  title = 'Ranges',
  belt_name = 'steel',
  estimated_minutes = 9,
  concepts = { 'range-absolute', 'range-percent', 'range-relative', 'range-pattern', 'range-visual' },

  intro = {
    text = 'Every Ex command can take a range — a specification of which lines to affect. '
      .. '`:1,5d` deletes lines 1-5. `:%s/a/b/g` substitutes across the whole file. '
      .. '`.` means current line, `$` means last line, `.+1,.+5` means the next 5 lines. '
      .. '`\'<,\'>` is the visual selection range. You can even use patterns: '
      .. '`:/start/,/end/d` deletes from the line matching "start" to the line matching "end". '
      .. 'Ranges make every Ex command surgical.',
    key_takeaways = {
      '`:1,5` — absolute line range (lines 1 through 5)',
      '`:%` — entire file (shorthand for `:1,$`)',
      '`:.` — current line; `:$` — last line',
      '`:.+1,.+5` — relative range (next 5 lines from cursor)',
      '`:/pat1/,/pat2/` — pattern range (first match to second match)',
    },
    demo = {
      description = 'Watch different range types being used with delete and substitute.',
      keystrokes = { ':', '2', ',', '4', 'd', '<CR>' },
      initial_content = {
        'keep this line',
        'delete this',
        'delete this',
        'delete this',
        'keep this line',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'Use `:2,4d` to delete lines 2 through 4, leaving only the function '
        .. 'wrapper and return statement.',
      initial_content = {
        'function clean() {',
        '  // old code',
        '  // deprecated',
        '  // remove me',
        '  return true',
        '}',
      },
      initial_cursor = { 1, 0 },
      par = 6,
      hints = {
        'Type `:2,4d` and press Enter.',
        'Lines 2, 3, and 4 are deleted.',
        'The function wrapper and return statement remain.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'function clean() {',
          '  return true',
          '}',
        } },
      },
      expected_keystrokes = {
        {'shift', ';'},
        {'2'},
        {','},
        {'4'},
        {'d'},
        {'enter'},
      },
      filetype = 'javascript',
    },
    {
      instruction = 'Use `:%s/TODO/DONE/g` to mark all TODOs as DONE across the entire file.',
      initial_content = {
        'task1: TODO',
        'task2: TODO',
        'task3: DONE',
        'task4: TODO',
        'task5: DONE',
      },
      initial_cursor = { 1, 0 },
      par = 17,
      hints = {
        'The `%` range means every line in the file.',
        'Type `:%s/TODO/DONE/g` and press Enter.',
        'All TODO items become DONE.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'task1: DONE',
          'task2: DONE',
          'task3: DONE',
          'task4: DONE',
          'task5: DONE',
        } },
      },
      expected_keystrokes = {
        {'shift', ';'},
        {'shift', '5'},
        {'s'},
        {'/'},
        {'shift', 't'}, {'shift', 'o'}, {'shift', 'd'}, {'shift', 'o'},
        {'/'},
        {'shift', 'd'}, {'shift', 'o'}, {'shift', 'n'}, {'shift', 'e'},
        {'/'},
        {'g'},
        {'enter'},
      },
      filetype = 'text',
    },
    {
      instruction = 'Use `:3,$d` to delete from line 3 to the end of the file, keeping only '
        .. 'the first two imports.',
      initial_content = {
        'import React from "react"',
        'import useState from "react"',
        'import lodash from "lodash"',
        'import moment from "moment"',
        'import axios from "axios"',
        'import debug from "debug"',
      },
      initial_cursor = { 1, 0 },
      par = 6,
      hints = {
        '`$` means the last line of the file.',
        'Type `:3,$d` and press Enter.',
        'Lines 3 through the end are deleted.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'import React from "react"',
          'import useState from "react"',
        } },
      },
      expected_keystrokes = {
        {'shift', ';'},
        {'3'},
        {','},
        {'shift', '4'},
        {'d'},
        {'enter'},
      },
      filetype = 'javascript',
    },
    {
      instruction = 'Use `:1,3s/let/const/g` to change `let` to `const` only on lines 1-3. '
        .. 'The `let` on line 4 should remain unchanged.',
      initial_content = {
        'let name = "Alice"',
        'let age = 30',
        'let role = "admin"',
        'let mutable = "this stays let"',
      },
      initial_cursor = { 1, 0 },
      par = 19,
      hints = {
        'The range `:1,3` restricts the substitution to lines 1 through 3.',
        'Type `:1,3s/let/const/g` and press Enter.',
        'Line 4 is outside the range and keeps `let`.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'const name = "Alice"',
          'const age = 30',
          'const role = "admin"',
          'let mutable = "this stays let"',
        } },
      },
      expected_keystrokes = {
        {'shift', ';'},
        {'1'},
        {','},
        {'3'},
        {'s'},
        {'/'},
        {'l'}, {'e'}, {'t'},
        {'/'},
        {'c'}, {'o'}, {'n'}, {'s'}, {'t'},
        {'/'},
        {'g'},
        {'enter'},
      },
      filetype = 'javascript',
    },
    {
      instruction = 'Use `:.,.+2d` to delete the current line and the two lines after it. '
        .. 'Your cursor starts on the comment block (line 3).',
      initial_content = {
        'const x = 1',
        'const y = 2',
        '// BEGIN REMOVE',
        '// This block',
        '// should go',
        'const z = 3',
      },
      initial_cursor = { 3, 0 },
      par = 8,
      hints = {
        '`.` means current line, `.+2` means 2 lines after current.',
        'Type `:.,.+2d` and press Enter.',
        'Lines 3, 4, and 5 are deleted.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'const x = 1',
          'const y = 2',
          'const z = 3',
        } },
      },
      expected_keystrokes = {
        {'shift', ';'},
        {'.'},
        {','},
        {'.'},
        {'shift', '='},
        {'2'},
        {'d'},
        {'enter'},
      },
      filetype = 'javascript',
    },
  },

  keys_introduced = { ':1,5', ':%', ':$', ':.', ':.+1,.+5', ":'<,'>", ':/pat1/,/pat2/' },
  xp_base = 140,

  summary = {
    text = 'Ranges give Ex commands surgical precision. Absolute ranges like `:2,5` target specific '
      .. 'lines. `%` covers the whole file. Relative ranges like `:.,.+3` work from the cursor. '
      .. 'Pattern ranges like `:/start/,/end/` target sections by content. Every Ex command — '
      .. '`:s`, `:d`, `:normal`, `:g` — accepts ranges, making them incredibly versatile.',
    key_takeaways = {
      '`:1,5` — lines 1-5; `:%` — entire file; `:.` — current line; `:$` — last line',
      '`:.,.+N` — current line plus N lines below',
      '`:/start/,/end/` — from line matching "start" to line matching "end"',
      'Every Ex command accepts a range prefix',
    },
    next_lesson = '9.4',
  },
}
