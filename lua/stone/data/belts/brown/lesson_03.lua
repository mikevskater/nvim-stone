-- stone/data/belts/brown/lesson_03.lua
-- Lesson 8.3: Counted Macro Replay — 10@a

return {
  id = '8.3',
  belt = 8,
  lesson = 3,
  title = 'Counted Macro Replay',
  belt_name = 'brown',
  estimated_minutes = 6,
  concepts = { 'macro-count', 'macro-batch' },

  intro = {
    text = 'Instead of pressing `@@` repeatedly, you can prefix a macro replay with a count. '
      .. '`5@a` runs macro `a` five times in sequence. If the macro moves to the next line at '
      .. 'the end, `5@a` processes five consecutive lines. A useful trick: use a count larger '
      .. 'than needed (e.g., `100@a` on 20 lines). The macro stops cleanly when a motion fails, '
      .. 'so excess repetitions are harmless.',
    key_takeaways = {
      '`{count}@{register}` runs a macro count times',
      'Over-counting is safe — the macro stops when a motion fails',
      '`5@a` is equivalent to `@a @@ @@ @@ @@` but much faster',
      'Design macros to move to the next target so counted replay works',
    },
    demo = {
      description = 'Watch a counted macro replay adding semicolons to multiple lines at once.',
      keystrokes = { '3', '@', 'a' },
      initial_content = {
        'let a = 1;',
        'let b = 2',
        'let c = 3',
        'let d = 4',
      },
      initial_cursor = { 2, 0 },
    },
  },

  exercises = {
    {
      instruction = 'The macro in register `a` appends a semicolon and moves down (`A;<Esc>j`). '
        .. 'Use a single counted replay to fix all six lines at once.',
      initial_content = {
        'import fs from "fs"',
        'import path from "path"',
        'import http from "http"',
        'import url from "url"',
        'import crypto from "crypto"',
        'import zlib from "zlib"',
      },
      initial_cursor = { 1, 0 },
      par = 3,
      hints = {
        'You need to apply the macro to all 6 lines. Use a count prefix.',
        'Type `6@a` to run the macro 6 times.',
        'Optimal: `6@a` (3 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'import fs from "fs";',
          'import path from "path";',
          'import http from "http";',
          'import url from "url";',
          'import crypto from "crypto";',
          'import zlib from "zlib";',
        } },
      },
      expected_keystrokes = {
        {'6'},
        {'shift', '2'}, {'a'},
      },
      filetype = 'javascript',
      setup = function()
        vim.fn.setreg('a', 'A;\x1bj')
      end,
    },
    {
      instruction = 'The macro in register `b` deletes the leading `# ` from a line and moves down '
        .. '(`0xx j`). Lines 2-5 are incorrectly commented out. Use a counted replay starting on line 2 '
        .. 'to uncomment exactly those 4 lines.',
      initial_content = {
        'server:',
        '# host: localhost',
        '# port: 8080',
        '# workers: 4',
        '# timeout: 30',
        'logging:',
      },
      initial_cursor = { 2, 0 },
      par = 3,
      hints = {
        'You need to fix 4 lines starting from line 2.',
        'Type `4@b` to run the macro 4 times.',
        'Optimal: `4@b` (3 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'server:',
          'host: localhost',
          'port: 8080',
          'workers: 4',
          'timeout: 30',
          'logging:',
        } },
      },
      expected_keystrokes = {
        {'4'},
        {'shift', '2'}, {'b'},
      },
      filetype = 'yaml',
      setup = function()
        vim.fn.setreg('b', '0xxj')
      end,
    },
    {
      instruction = 'The macro in register `c` changes `self.` to `this.` on the current line '
        .. 'and moves down. Use a counted replay to convert all 5 lines from Python-style to '
        .. 'JavaScript-style references.',
      initial_content = {
        'self.name = name',
        'self.age = age',
        'self.email = email',
        'self.role = role',
        'self.active = true',
      },
      initial_cursor = { 1, 0 },
      par = 3,
      hints = {
        'Apply the macro to all 5 lines with a single counted command.',
        'Type `5@c` to run the macro 5 times.',
        'Optimal: `5@c` (3 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'this.name = name',
          'this.age = age',
          'this.email = email',
          'this.role = role',
          'this.active = true',
        } },
      },
      expected_keystrokes = {
        {'5'},
        {'shift', '2'}, {'c'},
      },
      filetype = 'javascript',
      setup = function()
        vim.fn.setreg('c', '0f.hciwthis\x1bj')
      end,
    },
    {
      instruction = 'The macro in register `d` indents the current line by 2 spaces and moves down '
        .. '(`I  <Esc>j`). Use over-counting: type `99@d` to indent all lines. The macro will stop '
        .. 'safely when it runs out of lines.',
      initial_content = {
        'if (ready) {',
        'start()',
        'log("started")',
        'notify(user)',
        '}',
      },
      initial_cursor = { 2, 0 },
      par = 4,
      hints = {
        'You want to indent lines 2-4 (3 lines), but try over-counting to see it stop safely.',
        'Type `99@d` — it will indent lines 2-4 and stop at line 5 (which also gets indented, but that is the `}`).',
        'Actually you want lines 2-4 only. Use `3@d` for precision: 3 keystrokes.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'if (ready) {',
          '  start()',
          '  log("started")',
          '  notify(user)',
          '}',
        } },
      },
      expected_keystrokes = {
        {'3'},
        {'shift', '2'}, {'d'},
      },
      filetype = 'javascript',
      setup = function()
        vim.fn.setreg('d', 'I  \x1bj')
      end,
    },
  },

  keys_introduced = { '10@a' },
  xp_base = 110,

  summary = {
    text = 'Counted macro replay is the natural extension of the record-replay pattern. Instead of '
      .. 'pressing `@@` over and over, prefix with a count: `5@a` runs the macro five times. '
      .. 'Over-counting is safe because macros abort when a motion fails. This makes macros '
      .. 'practical for batch editing dozens or hundreds of lines with a single command.',
    key_takeaways = {
      '`{count}@{register}` replays a macro count times in sequence',
      'Over-counting is safe — the macro stops at end-of-file or failed motion',
      'Design macros to move to the next line so counted replay processes consecutive lines',
      'A single `100@a` can process an entire file if the macro is well-designed',
    },
    next_lesson = '8.4',
  },
}
