-- stone/data/belts/brown/lesson_05.lua
-- Lesson 8.5: Recursive Macros — qa ... @a q

return {
  id = '8.5',
  belt = 8,
  lesson = 5,
  title = 'Recursive Macros',
  belt_name = 'brown',
  estimated_minutes = 8,
  concepts = { 'macro-recursive', 'macro-self-call', 'macro-clear-register' },

  intro = {
    text = 'A recursive macro calls itself as its last step: `qa ... @a q`. When played, it '
      .. 'performs its edit, then invokes itself, repeating until a motion fails. This is equivalent '
      .. 'to running the macro with an infinite count — it processes every remaining line automatically. '
      .. 'Critical step: clear the register first with `qaq` (record nothing into `a`) before '
      .. 'recording the recursive macro, otherwise the old contents execute during recording.',
    key_takeaways = {
      '`qa ... @a q` records a macro that calls itself at the end',
      'The macro repeats until a motion fails (e.g., `j` at last line)',
      'Always clear the register first with `qaq` before recording a recursive macro',
      'Recursive macros process all remaining lines from the cursor position',
      'Equivalent to `999@a` but more elegant',
    },
    demo = {
      description = 'Watch a recursive macro processing all lines automatically.',
      keystrokes = { 'q', 'a', 'q', 'q', 'a', 'A', ';', '<Esc>', 'j', '@', 'a', 'q', 'g', 'g', '@', 'a' },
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
      instruction = 'These Python function calls are missing closing parentheses. Record a recursive '
        .. 'macro into register `a`: first clear it with `qaq`, then record `qa A) <Esc> j @a q`. '
        .. 'Finally, go to line 1 and play it with `@a`.',
      initial_content = {
        'print("hello"',
        'print("world"',
        'print("done"',
      },
      initial_cursor = { 1, 0 },
      par = 14,
      hints = {
        'Clear register a with `qaq`, then record: `qa` `A)` `<Esc>` `j` `@a` `q`.',
        'After recording, go to line 1 with `gg` and play with `@a`.',
        'Optimal: `qaq` `qa` `A)` `<Esc>` `j` `@a` `q` `gg` `@a` (14 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'print("hello")',
          'print("world")',
          'print("done")',
        } },
      },
      expected_keystrokes = {
        {'q'}, {'a'}, {'q'},
        {'q'}, {'a'},
        {'shift', 'a'}, {'shift', '0'},
        {'escape'},
        {'j'},
        {'shift', '2'}, {'a'},
        {'q'},
        {'g'}, {'g'},
        {'shift', '2'}, {'a'},
      },
      filetype = 'python',
    },
    {
      instruction = 'Each line has trailing whitespace that needs to be removed. The macro in register '
        .. '`a` is already set up as a recursive macro that strips trailing spaces and moves down. '
        .. 'Run `@a` from line 1 to clean all lines.',
      initial_content = {
        'name = "Alice"   ',
        'age = 30  ',
        'city = "Portland"    ',
        'role = "Engineer" ',
      },
      initial_cursor = { 1, 0 },
      par = 2,
      hints = {
        'The recursive macro is pre-loaded in register `a`. Just run it.',
        'Type `@a` on line 1 — it will process all lines automatically.',
        'Optimal: `@a` (2 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'name = "Alice"',
          'age = 30',
          'city = "Portland"',
          'role = "Engineer"',
        } },
      },
      expected_keystrokes = {
        {'shift', '2'}, {'a'},
      },
      filetype = 'python',
      setup = function()
        -- Recursive macro: go to end, delete trailing spaces, move down, call self
        -- $   - go to end of line
        -- diw - delete trailing whitespace (when cursor is on spaces)
        -- Using a substitution approach instead: 0 :s/\s\+$// <CR> j @a
        vim.fn.setreg('a', ':s/\\s\\+$//e\rj@a')
      end,
    },
    {
      instruction = 'These CSS properties are missing their trailing semicolons. The macro in '
        .. 'register `b` appends `;`, moves down, and calls itself. Run it from line 2 to '
        .. 'fix only the property lines (not the selector on line 1 or the closing brace).',
      initial_content = {
        '.container {',
        '  display: flex',
        '  justify-content: center',
        '  align-items: center',
        '  gap: 1rem',
        '}',
      },
      initial_cursor = { 2, 0 },
      par = 2,
      hints = {
        'Start on line 2 and run the recursive macro. It will stop at `}` because `j` will fail or the pattern won\'t match.',
        'Type `@b` — the macro handles the rest.',
        'Optimal: `@b` (2 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '.container {',
          '  display: flex;',
          '  justify-content: center;',
          '  align-items: center;',
          '  gap: 1rem;',
          '}',
        } },
      },
      expected_keystrokes = {
        {'shift', '2'}, {'b'},
      },
      filetype = 'css',
      setup = function()
        vim.fn.setreg('b', 'A;\x1bj@b')
      end,
    },
  },

  keys_introduced = { 'qa...@aq', 'qaq' },
  xp_base = 140,

  summary = {
    text = 'Recursive macros are self-calling: they perform an edit, move to the next target, '
      .. 'then invoke themselves. They stop automatically when a motion fails. The key setup '
      .. 'step is clearing the register first with `qaq` — otherwise old contents interfere '
      .. 'during recording. Recursive macros are ideal when you don\'t know how many repetitions '
      .. 'you need; they just keep going until the work is done.',
    key_takeaways = {
      '`qa ... @a q` creates a self-calling macro that repeats until failure',
      'Always clear the register first with `qaq` before recording',
      'The macro stops when any motion in the sequence fails',
      'Perfect for processing an unknown number of lines or matches',
    },
    next_lesson = '8.6',
  },
}
