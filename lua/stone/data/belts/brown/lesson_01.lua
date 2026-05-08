-- stone/data/belts/brown/lesson_01.lua
-- Lesson 8.1: Recording a Macro — qa ... q

return {
  id = '8.1',
  belt = 8,
  lesson = 1,
  title = 'Recording a Macro',
  belt_name = 'brown',
  estimated_minutes = 7,
  concepts = { 'macro-record', 'macro-register', 'macro-stop' },

  intro = {
    text = 'A macro lets you record a sequence of keystrokes and replay them later. '
      .. 'Press `qa` to start recording into register `a` (you can use any letter a-z). '
      .. 'Vim shows "recording @a" in the status line while active. Perform your edits, '
      .. 'then press `q` again to stop recording. The entire keystroke sequence is now '
      .. 'stored in register `a`. Macros are one of Vim\'s most powerful features — they '
      .. 'turn any manual edit into a repeatable automation.',
    key_takeaways = {
      '`qa` starts recording a macro into register `a`',
      'Any letter a-z can be used as a macro register',
      '`q` stops recording when a macro is active',
      'Vim displays "recording @a" in the status line during recording',
      'The recorded keystrokes are stored as text in the register',
    },
    demo = {
      description = 'Watch a macro being recorded to add semicolons to lines.',
      keystrokes = { 'q', 'a', 'A', ';', '<Esc>', 'j', 'q' },
      initial_content = {
        'let x = 1',
        'let y = 2',
        'let z = 3',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'This JavaScript file is missing semicolons. Your cursor is on line 1. '
        .. 'Record a macro into register `a` that appends a semicolon to the end of the line '
        .. 'and moves down. Then stop recording. The macro should affect only line 1 — '
        .. 'we will replay it in the next lesson.',
      initial_content = {
        'const name = "Alice"',
        'const age = 30',
        'const city = "Portland"',
        'const role = "Engineer"',
      },
      initial_cursor = { 1, 0 },
      par = 7,
      hints = {
        'Start recording with `qa`, then append a semicolon to the end of the line.',
        'Use `A` to enter insert mode at the end, type `;`, press `<Esc>`, move down with `j`, then `q` to stop.',
        'Optimal: `qa` `A` `;` `<Esc>` `j` `q` (7 keystrokes) — only line 1 gets the semicolon.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'const name = "Alice";',
          'const age = 30',
          'const city = "Portland"',
          'const role = "Engineer"',
        } },
      },
      expected_keystrokes = {
        {'q'}, {'a'},
        {'shift', 'a'},
        {';'},
        {'escape'},
        {'j'},
        {'q'},
      },
      filetype = 'javascript',
    },
    {
      instruction = 'Record a macro into register `b` that deletes the `-- TODO: ` prefix from '
        .. 'the current line and moves down one line. Apply it to line 1 only.',
      initial_content = {
        '-- TODO: implement validation',
        '-- TODO: add error handling',
        '-- TODO: write unit tests',
        '-- TODO: update documentation',
      },
      initial_cursor = { 1, 0 },
      par = 9,
      hints = {
        'You need to remove the first 10 characters (`-- TODO: `) from line 1.',
        'Start with `qb` to record into register b, then use `0` to go to start, `10x` or `df ` to delete the prefix.',
        'Optimal: `qb` `0` `d2f ` `j` `q` (9 keystrokes) — `d2f ` deletes through the second space.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'implement validation',
          '-- TODO: add error handling',
          '-- TODO: write unit tests',
          '-- TODO: update documentation',
        } },
      },
      expected_keystrokes = {
        {'q'}, {'b'},
        {'0'},
        {'d'}, {'2'}, {'f'}, {'space'},
        {'j'},
        {'q'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Record a macro into register `c` that surrounds the word under the cursor '
        .. 'with double quotes and moves to the next line. Apply it to line 1 only (the word `Alice`).',
      initial_content = {
        'name: Alice',
        'city: Portland',
        'role: Engineer',
      },
      initial_cursor = { 1, 6 },
      par = 11,
      hints = {
        'You need to insert a `"` before and after the word `Alice`.',
        'Use `qc` to start, `bi"` to insert quote before word, `<Esc>ea"` to append quote after word.',
        'Optimal: `qc` `bi"` `<Esc>` `ea"` `<Esc>` `j` `q` (11 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'name: "Alice"',
          'city: Portland',
          'role: Engineer',
        } },
      },
      expected_keystrokes = {
        {'q'}, {'c'},
        {'b'},
        {'i'}, {'shift', "'"},
        {'escape'},
        {'e'},
        {'a'}, {'shift', "'"},
        {'escape'},
        {'j'},
        {'q'},
      },
      filetype = 'yaml',
    },
    {
      instruction = 'Record a macro into register `d` that changes the `var` keyword to `const` '
        .. 'on the current line and moves down. Apply it to line 1 only.',
      initial_content = {
        'var server = createServer()',
        'var port = 3000',
        'var host = "localhost"',
        'var debug = true',
      },
      initial_cursor = { 1, 0 },
      par = 11,
      hints = {
        'You need to change `var` to `const` on line 1.',
        'Use `qd` to record, `cw` to change the first word, type `const`, escape, move down.',
        'Optimal: `qd` `cw` `const` `<Esc>` `j` `q` (11 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'const server = createServer()',
          'var port = 3000',
          'var host = "localhost"',
          'var debug = true',
        } },
      },
      expected_keystrokes = {
        {'q'}, {'d'},
        {'c'}, {'w'},
        {'c'}, {'o'}, {'n'}, {'s'}, {'t'},
        {'escape'},
        {'j'},
        {'q'},
      },
      filetype = 'javascript',
    },
  },

  keys_introduced = { 'qa', 'q' },
  xp_base = 120,

  summary = {
    text = 'Macro recording is the foundation of Vim automation. Press `q` followed by a register '
      .. 'letter to start recording, perform your edits, then press `q` again to stop. The key insight '
      .. 'is to make your macro repeatable: start at a predictable position, make your edit, and end '
      .. 'by moving to the next target. This pattern makes macros composable with counts and ranges.',
    key_takeaways = {
      '`q{register}` starts recording, `q` stops recording',
      'Any letter a-z works as a macro register',
      'Design macros to end on the next target for easy repetition',
      'Macros store the exact keystrokes you type — including motions and mode changes',
    },
    next_lesson = '8.2',
  },
}
