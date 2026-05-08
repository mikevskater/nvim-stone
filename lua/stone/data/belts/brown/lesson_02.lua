-- stone/data/belts/brown/lesson_02.lua
-- Lesson 8.2: Playing Macros — @a @@ (replay last)

return {
  id = '8.2',
  belt = 8,
  lesson = 2,
  title = 'Playing Macros',
  belt_name = 'brown',
  estimated_minutes = 7,
  concepts = { 'macro-play', 'macro-replay-last' },

  intro = {
    text = 'Once a macro is recorded in a register, you replay it with `@{register}`. '
      .. 'For example, `@a` replays whatever you recorded into register `a`. After running '
      .. 'a macro once, you can use `@@` to replay the last-used macro — this is faster than '
      .. 'typing `@a` repeatedly. The power of macros comes from replay: record once, apply many times.',
    key_takeaways = {
      '`@a` replays the macro stored in register `a`',
      '`@@` replays whichever macro was last executed',
      'Macros execute exactly the keystrokes that were recorded',
      'If a macro fails mid-way (e.g., motion hits end of file), it stops cleanly',
    },
    demo = {
      description = 'Watch a recorded macro being replayed to add semicolons.',
      keystrokes = { '@', 'a', '@', '@', '@', '@' },
      initial_content = {
        'const name = "Alice";',
        'const age = 30',
        'const city = "Portland"',
        'const role = "Engineer"',
      },
      initial_cursor = { 2, 0 },
    },
  },

  exercises = {
    {
      instruction = 'Each line is missing a semicolon at the end. The macro in register `a` '
        .. 'contains `A;<Esc>j` (append semicolon, move down). Use `@a` to run it on line 1, '
        .. 'then use `@@` to repeat for the remaining lines.',
      initial_content = {
        'let width = 800',
        'let height = 600',
        'let title = "App"',
        'let debug = false',
      },
      initial_cursor = { 1, 0 },
      par = 5,
      hints = {
        'Run the macro once with `@a`, then repeat with `@@` for each remaining line.',
        '`@a` fixes line 1 and moves to line 2. Then `@@` three times fixes lines 2-4.',
        'Optimal: `@a` `@@` `@@` `@@` (5 keystrokes — each `@@` counts as 2)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'let width = 800;',
          'let height = 600;',
          'let title = "App";',
          'let debug = false;',
        } },
      },
      expected_keystrokes = {
        {'shift', '2'}, {'a'},
        {'shift', '2'}, {'shift', '2'},
        {'shift', '2'}, {'shift', '2'},
        {'shift', '2'}, {'shift', '2'},
      },
      filetype = 'javascript',
      setup = function()
        vim.fn.setreg('a', 'A;\x1bj')
      end,
    },
    {
      instruction = 'The macro in register `b` contains `I// <Esc>j` (comment out line, move down). '
        .. 'Use it to comment out all four lines of debug logging.',
      initial_content = {
        'console.log("entering function")',
        'console.log("value:", x)',
        'console.log("result:", y)',
        'console.log("exiting function")',
      },
      initial_cursor = { 1, 0 },
      par = 5,
      hints = {
        'Run `@b` on the first line, then `@@` for the remaining three.',
        'Each invocation prepends `// ` and moves down one line.',
        'Optimal: `@b` `@@` `@@` `@@` (5 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '// console.log("entering function")',
          '// console.log("value:", x)',
          '// console.log("result:", y)',
          '// console.log("exiting function")',
        } },
      },
      expected_keystrokes = {
        {'shift', '2'}, {'b'},
        {'shift', '2'}, {'shift', '2'},
        {'shift', '2'}, {'shift', '2'},
        {'shift', '2'}, {'shift', '2'},
      },
      filetype = 'javascript',
      setup = function()
        vim.fn.setreg('b', 'I// \x1bj')
      end,
    },
    {
      instruction = 'The macro in register `c` contains `0f=lC "REDACTED"<Esc>j` — it replaces '
        .. 'everything after `=` with `"REDACTED"`. Use it to redact lines 2 and 3 (the lines with '
        .. 'sensitive data). Do NOT apply it to lines 1 or 4.',
      initial_content = {
        'username = "admin"',
        'password = "s3cret!@#"',
        'api_key = "ak_live_9f8e7d6c5b4a"',
        'debug_mode = true',
      },
      initial_cursor = { 2, 0 },
      par = 3,
      hints = {
        'Your cursor starts on line 2. Run the macro there, then once more on line 3.',
        'Use `@c` for line 2, then `@@` for line 3.',
        'Optimal: `@c` `@@` (3 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'username = "admin"',
          'password = "REDACTED"',
          'api_key = "REDACTED"',
          'debug_mode = true',
        } },
      },
      expected_keystrokes = {
        {'shift', '2'}, {'c'},
        {'shift', '2'}, {'shift', '2'},
      },
      filetype = 'python',
      setup = function()
        vim.fn.setreg('c', '0f=lC "REDACTED"\x1bj')
      end,
    },
    {
      instruction = 'The macro in register `d` wraps the current line in a `<li>...</li>` tag '
        .. 'and moves down. Use it to convert all five plain-text list items into HTML.',
      initial_content = {
        'Home',
        'About',
        'Services',
        'Blog',
        'Contact',
      },
      initial_cursor = { 1, 0 },
      par = 6,
      hints = {
        'Run `@d` on line 1, then `@@` four more times.',
        'Each replay wraps one line and moves to the next.',
        'Optimal: `@d` `@@` `@@` `@@` `@@` (6 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '<li>Home</li>',
          '<li>About</li>',
          '<li>Services</li>',
          '<li>Blog</li>',
          '<li>Contact</li>',
        } },
      },
      expected_keystrokes = {
        {'shift', '2'}, {'d'},
        {'shift', '2'}, {'shift', '2'},
        {'shift', '2'}, {'shift', '2'},
        {'shift', '2'}, {'shift', '2'},
        {'shift', '2'}, {'shift', '2'},
      },
      filetype = 'html',
      setup = function()
        vim.fn.setreg('d', 'I<li>\x1bA</li>\x1bj')
      end,
    },
  },

  keys_introduced = { '@a', '@@' },
  xp_base = 120,

  summary = {
    text = 'Replaying macros is where the real power kicks in. `@{register}` plays a macro once, '
      .. 'and `@@` repeats the last one. The pattern is always: record a macro that handles one instance '
      .. 'and positions for the next, then replay it as many times as needed. Combined with the count '
      .. 'prefix you will learn next, macros become a one-keystroke batch editor.',
    key_takeaways = {
      '`@{register}` plays the macro stored in that register',
      '`@@` replays the most recently executed macro',
      'A well-designed macro positions the cursor for the next replay',
      'Macros stop executing if a motion fails (natural boundary detection)',
    },
    next_lesson = '8.3',
  },
}
