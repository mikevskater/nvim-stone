-- stone/data/belts/purple/lesson_11.lua
-- Lesson 6.11: Real Scenario: Multi-Register Juggling

return {
  id = '6.11',
  belt = 6,
  lesson = 11,
  title = 'Real Scenario: Multi-Register Juggling',
  belt_name = 'purple',
  estimated_minutes = 7,
  concepts = { 'multi-register-workflow', 'register-juggling', 'collect-and-paste', 'black-hole-with-named' },

  intro = {
    text = 'In real editing, you often need to move multiple pieces of text simultaneously — '
      .. 'extract a function name from one place, a parameter list from another, and assemble '
      .. 'them elsewhere. Named registers, the black hole register, and append operations '
      .. 'combine into powerful workflows. This lesson practices realistic scenarios where you '
      .. 'juggle data between registers to refactor code efficiently.',
    key_takeaways = {
      'Use named registers to hold multiple independent pieces of text',
      'Use `"_d` to delete without overwriting your stored registers',
      'Use uppercase registers (`"A`) to collect scattered text into one register',
      'Plan your register usage before starting a multi-step edit',
    },
    demo = {
      description = 'Watch a multi-register workflow: store two values, delete junk, paste both.',
      keystrokes = { '"', 'a', 'y', 'y', 'j', 'j', '"', 'b', 'y', 'y', 'j', '"', '_', 'd', 'd', '"', 'a', 'p', '"', 'b', 'p' },
      initial_content = {
        'name = "Alice"',
        '',
        'role = "admin"',
        'junk = "remove"',
        '-- paste both below:',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'You need to swap the values on lines 2 and 4. Yank line 2 into register `a` '
        .. 'with `"ayy`. Yank line 4 into register `b` with `"byy`. Now go to line 2, replace '
        .. 'it: `"_dd` then `"bP`. Go to line 4, replace it: `"_dd` then `"aP`.',
      initial_content = {
        '-- config',
        'primary = "database_A"',
        'separator = "---"',
        'secondary = "database_B"',
        '-- end',
      },
      initial_cursor = { 2, 0 },
      par = 18,
      hints = {
        'Store both lines in named registers first, then replace using black hole delete + named paste.',
        '`"ayy` on line 2, `jj` `"byy` on line 4. Back to line 2: `gg` `j` `"_dd` `"bP`. To line 4: `jj` `"_dd` `"aP`.',
        'The `"_dd` prevents the deleted line from polluting your registers.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- config',
          'secondary = "database_B"',
          'separator = "---"',
          'primary = "database_A"',
          '-- end',
        } },
      },
      expected_keystrokes = {
        {'shift', "'"}, {'a'}, {'y'}, {'y'},
        {'j'}, {'j'},
        {'shift', "'"}, {'b'}, {'y'}, {'y'},
        {'g'}, {'g'},
        {'j'},
        {'shift', "'"}, {'shift', '-'}, {'d'}, {'d'},
        {'shift', "'"}, {'b'}, {'shift', 'p'},
        {'j'}, {'j'},
        {'shift', "'"}, {'shift', '-'}, {'d'}, {'d'},
        {'shift', "'"}, {'a'}, {'shift', 'p'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Collect all `require` lines into register `r` using append. Yank line 1 '
        .. 'into `"r` with `"ryy`. Append line 3 with `"Ryy`. Append line 5 with `"Ryy`. '
        .. 'Then go to line 7 and paste all three with `"rp`.',
      initial_content = {
        'local json = require("json")',
        'local x = 1',
        'local http = require("http")',
        'local y = 2',
        'local fs = require("fs")',
        '',
        '-- all requires:',
      },
      initial_cursor = { 1, 0 },
      par = 16,
      hints = {
        '`"Ryy` (uppercase R) appends to register `r` instead of overwriting.',
        '`"ryy` on line 1, `jj` `"Ryy` on line 3, `jj` `"Ryy` on line 5, `jj` `"rp`.',
        'Optimal: `"ryy` `jj` `"Ryy` `jj` `"Ryy` `jj` `"rp` (16 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local json = require("json")',
          'local x = 1',
          'local http = require("http")',
          'local y = 2',
          'local fs = require("fs")',
          '',
          '-- all requires:',
          'local json = require("json")',
          'local http = require("http")',
          'local fs = require("fs")',
        } },
      },
      expected_keystrokes = {
        {'shift', "'"}, {'r'}, {'y'}, {'y'},
        {'j'}, {'j'},
        {'shift', "'"}, {'shift', 'r'}, {'y'}, {'y'},
        {'j'}, {'j'},
        {'shift', "'"}, {'shift', 'r'}, {'y'}, {'y'},
        {'j'}, {'j'},
        {'shift', "'"}, {'r'}, {'p'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Extract the function name `validate` from line 1 into register `n` and '
        .. 'the parameter `input` from line 1 into register `p`. Then on line 4, construct '
        .. 'the call by typing `i`, then `Ctrl-r n`, then `(`, then `Ctrl-r p`, then `)`, then `<Esc>`.',
      initial_content = {
        'function validate(input)',
        '  return input ~= nil',
        'end',
        '',
      },
      initial_cursor = { 1, 9 },
      par = 20,
      hints = {
        '`"nyiw` yanks `validate` into register `n`. Move to `input`, `"pyiw` stores it in `p`.',
        'On line 4: `i` `<C-r>n` `(` `<C-r>p` `)` `<Esc>` assembles the call.',
        'Position cursor on `validate` first (col 9), then find `input` with `f(`l`.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'function validate(input)',
          '  return input ~= nil',
          'end',
          'validate(input)',
        } },
      },
      expected_keystrokes = {
        {'shift', "'"}, {'n'}, {'y'}, {'i'}, {'w'},
        {'f'}, {'shift', '9'},
        {'l'},
        {'shift', "'"}, {'p'}, {'y'}, {'i'}, {'w'},
        {'shift', 'g'},
        {'i'},
        {'ctrl', 'r'}, {'n'},
        {'shift', '9'},
        {'ctrl', 'r'}, {'p'},
        {'shift', '0'},
        {'escape'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Move lines 4-5 above line 2. Yank them into register `m` using visual line '
        .. 'mode: go to line 4, press `V`, then `j` to extend to line 5, then `"my` to yank. '
        .. 'Delete the original lines with `gv` `"_d`. Go to line 1 and paste below with `"mp`.',
      initial_content = {
        '-- header',
        'process()',
        'finalize()',
        'setup()',
        'configure()',
        '-- footer',
      },
      initial_cursor = { 4, 0 },
      par = 14,
      hints = {
        '`V` `j` `"my` yanks lines 4-5 into register `m`. `gv` reselects, `"_d` deletes without register pollution.',
        'Then `gg` `"mp` pastes below line 1.',
        'Optimal: `Vj"my` `gv"_d` `gg` `"mp` (14 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- header',
          'setup()',
          'configure()',
          'process()',
          'finalize()',
          '-- footer',
        } },
      },
      expected_keystrokes = {
        {'shift', 'v'},
        {'j'},
        {'shift', "'"}, {'m'}, {'y'},
        {'g'}, {'v'},
        {'shift', "'"}, {'shift', '-'}, {'d'},
        {'g'}, {'g'},
        {'shift', "'"}, {'m'}, {'p'},
      },
      filetype = 'lua',
    },
  },

  keys_introduced = {},
  xp_base = 140,

  summary = {
    text = 'Multi-register workflows are the key to efficient code reorganization. Store pieces '
      .. 'in named registers, use `"_d` to clean up without side effects, and use uppercase '
      .. 'registers to collect scattered content. Planning which registers to use before you '
      .. 'start editing saves time and avoids the frustration of overwritten yanks.',
    key_takeaways = {
      'Plan register assignments before multi-step edits (e.g., `a` for name, `b` for value)',
      'Use `"_d` between register operations to avoid polluting stored text',
      'Uppercase append (`"Ayy`) collects non-contiguous lines into one register',
    },
    next_lesson = '6.12',
  },
}
