-- stone/data/belts/red/lesson_02.lua
-- Lesson 7.2: The Alternate File — Ctrl-^ # :b#

return {
  id = '7.2',
  belt = 7,
  lesson = 2,
  title = 'The Alternate File',
  belt_name = 'red',
  estimated_minutes = 6,
  concepts = { 'alternate-file', 'ctrl-caret', 'buffer-hash', 'quick-switch' },

  intro = {
    text = 'Vim tracks the "alternate file" — the buffer you were editing just before the current one. '
      .. 'Press `Ctrl-^` (also written `Ctrl-6` on most keyboards) to instantly toggle between the '
      .. 'current buffer and the alternate buffer. The `#` symbol represents the alternate file in '
      .. 'commands, so `:b#` also switches to it. This is incredibly useful when you are bouncing '
      .. 'between two related files — like a module and its tests, or a header and implementation. '
      .. 'In `:ls` output, the alternate file is marked with `#`.',
    key_takeaways = {
      '`Ctrl-^` toggles between the current and alternate buffer instantly',
      '`#` represents the alternate file — `:b#` switches to it',
      'The alternate file is the last buffer you edited before the current one',
      'In `:ls` output, `%` marks the current buffer and `#` marks the alternate',
    },
    demo = {
      description = 'Watch how the alternate file marker is used in a buffer listing.',
      keystrokes = { 'j', 'j', 'A', ' ', '<', '-', '-', ' ', 'a', 'l', 't', 'e', 'r', 'n', 'a', 't', 'e', '<Esc>' },
      initial_content = {
        '  1 %a   "main.lua"          line 12',
        '  2 #    "test_main.lua"      line 5',
        '  3      "utils.lua"          line 1',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'This `:ls` output shows buffer flags. Add the `#` flag to mark `test_api.lua` as '
        .. 'the alternate file. Place `#` where the space is after the buffer number on line 2.',
      initial_content = {
        '  1 %a   "api.lua"            line 24',
        '  2      "test_api.lua"       line 1',
        '  3      "config.lua"         line 8',
      },
      initial_cursor = { 2, 3 },
      par = 3,
      hints = {
        'The `#` flag goes right after the buffer number, replacing the space.',
        'Position the cursor on the space at column 4 of line 2 and use `r#` to replace it.',
        'Optimal: `r#` (2 keystrokes if cursor is already positioned)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '  1 %a   "api.lua"            line 24',
          '  2 #    "test_api.lua"       line 1',
          '  3      "config.lua"         line 8',
        } },
      },
      expected_keystrokes = {
        {'l'},
        {'r'},
        {'shift', '3'},
      },
      filetype = 'text',
    },
    {
      instruction = 'Fix the keybinding reference below. Line 3 incorrectly says `Ctrl-#` but the '
        .. 'correct key for toggling the alternate file is `Ctrl-^`. Change `Ctrl-#` to `Ctrl-^`.',
      initial_content = {
        '# Quick-Switch Keybindings',
        '',
        'Ctrl-#    Toggle alternate file',
        ':b#       Switch to alternate buffer',
        ':e#       Edit alternate file',
      },
      initial_cursor = { 3, 0 },
      par = 4,
      hints = {
        'You need to change the `#` after `Ctrl-` to `^` on line 3.',
        'Move to the `#` character and use `r^` to replace it.',
        'Optimal: `f#` `r^` (4 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '# Quick-Switch Keybindings',
          '',
          'Ctrl-^    Toggle alternate file',
          ':b#       Switch to alternate buffer',
          ':e#       Edit alternate file',
        } },
      },
      expected_keystrokes = {
        {'f'}, {'shift', '3'},
        {'r'}, {'shift', '6'},
      },
      filetype = 'markdown',
    },
    {
      instruction = 'Complete this workflow script. Replace each `FIXME` with the correct command. '
        .. 'The comments describe what each command should do.',
      initial_content = {
        '-- Two-file workflow: module + test',
        'vim.cmd("e app/server.lua")     -- open module',
        'vim.cmd("e test/server_spec.lua") -- open test',
        'vim.cmd("FIXME")                -- go back to module',
        'vim.cmd("FIXME")                -- toggle to test again',
      },
      initial_cursor = { 4, 10 },
      par = 13,
      hints = {
        'Both lines need a command that toggles to the alternate file.',
        'The command `:b#` switches to the alternate buffer. Replace each `FIXME` with `b#`.',
        'Optimal: `ci"` type `b#` `<Esc>`, `j` `ci"` type `b#` `<Esc>` (13 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- Two-file workflow: module + test',
          'vim.cmd("e app/server.lua")     -- open module',
          'vim.cmd("e test/server_spec.lua") -- open test',
          'vim.cmd("b#")                -- go back to module',
          'vim.cmd("b#")                -- toggle to test again',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'i'}, {'shift', "'"},
        {'b'}, {'shift', '3'},
        {'escape'},
        {'j'},
        {'c'}, {'i'}, {'shift', "'"},
        {'b'}, {'shift', '3'},
        {'escape'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Delete the lines that describe WRONG behavior for `Ctrl-^`. Keep only the lines '
        .. 'that are true about the alternate file toggle.',
      initial_content = {
        'Ctrl-^ switches to the alternate (last edited) buffer.',
        'Ctrl-^ opens a new empty buffer.',
        'Ctrl-^ works even if the alternate buffer is hidden.',
        'Ctrl-^ closes the current buffer first.',
        'Ctrl-^ is the fastest way to bounce between two files.',
      },
      initial_cursor = { 2, 0 },
      par = 5,
      hints = {
        'Lines 2 and 4 are incorrect. `Ctrl-^` does not open a new buffer or close the current one.',
        'Delete line 2 with `dd`, then navigate to the new line 3 (which says "closes") and `dd` again.',
        'Optimal: `dd` `j` `dd` (5 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'Ctrl-^ switches to the alternate (last edited) buffer.',
          'Ctrl-^ works even if the alternate buffer is hidden.',
          'Ctrl-^ is the fastest way to bounce between two files.',
        } },
      },
      expected_keystrokes = {
        {'d'}, {'d'},
        {'j'},
        {'d'}, {'d'},
      },
      filetype = 'text',
    },
    {
      instruction = 'Reorder these lines so the workflow makes logical sense: first open the main '
        .. 'file, then open the test file, then toggle back with `:b#`. Move line 1 to the end.',
      initial_content = {
        ':b#             -- toggle back to server.lua',
        ':e server.lua   -- open main file',
        ':e test.lua     -- open test file',
      },
      initial_cursor = { 1, 0 },
      par = 4,
      hints = {
        'The logical order is: open main file, open test file, toggle back.',
        'Cut line 1 with `dd` and paste it at the bottom with `Gp`.',
        'Optimal: `dd` `G` `p` (4 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          ':e server.lua   -- open main file',
          ':e test.lua     -- open test file',
          ':b#             -- toggle back to server.lua',
        } },
      },
      expected_keystrokes = {
        {'d'}, {'d'},
        {'shift', 'g'},
        {'p'},
      },
      filetype = 'vim',
    },
  },

  keys_introduced = { 'Ctrl-^', '#', ':b#' },
  xp_base = 110,

  summary = {
    text = 'The alternate file is one of Vim\'s most underused features. Once you build the habit of '
      .. 'pressing `Ctrl-^` to toggle between two buffers, switching between a source file and its test '
      .. '(or any two related files) becomes instantaneous. The `#` symbol represents the alternate '
      .. 'buffer in Ex commands, and `:ls` marks it so you always know which buffer it is.',
    key_takeaways = {
      '`Ctrl-^` instantly toggles between current and alternate buffer',
      '`#` represents the alternate file — use it in commands like `:b#`',
      'The alternate file appears with a `#` flag in `:ls` output',
      'Build the habit of `Ctrl-^` for any two-file workflow',
    },
    next_lesson = '7.3',
  },
}
