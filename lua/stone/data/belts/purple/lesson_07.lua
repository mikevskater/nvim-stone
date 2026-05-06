-- stone/data/belts/purple/lesson_07.lua
-- Lesson 6.7: Viewing & Managing Registers — :reg :reg a

return {
  id = '6.7',
  belt = 6,
  lesson = 7,
  title = 'Viewing & Managing Registers',
  belt_name = 'purple',
  estimated_minutes = 5,
  concepts = { 'view-registers', 'reg-command', 'register-inspection', 'register-workflow' },

  intro = {
    text = 'Use `:reg` (or `:registers`) to see the contents of all registers at once. '
      .. 'Use `:reg abc` to view only specific registers — for example, `:reg a` shows just '
      .. 'register `a`, and `:reg 012` shows the unnamed, yank, and first delete registers. '
      .. 'This is invaluable for debugging paste issues, checking what you have stored, '
      .. 'and understanding how Vim manages your yank/delete history. Combine `:reg` with '
      .. 'named registers to build confident multi-register workflows.',
    key_takeaways = {
      '`:reg` shows all registers and their contents',
      '`:reg a` shows only register `a`',
      '`:reg 012` shows unnamed, yank, and first delete registers',
      'Use `:reg` before pasting to verify you have the right content',
    },
    demo = {
      description = 'Watch how :reg reveals register contents after yanking and deleting.',
      keystrokes = { '"', 'a', 'y', 'y', 'j', 'd', 'd', ':', 'r', 'e', 'g', ' ', 'a', '0', '<CR>' },
      initial_content = {
        'yanked_into_a = true',
        'deleted_line = false',
        'remaining = nil',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'Yank line 1 into register `a` with `"ayy`, then yank line 2 into register `b` '
        .. 'with `"byy`. Now run `:reg ab` to inspect both registers. After viewing, press `q` or '
        .. 'Enter to dismiss, then go to line 5 and paste register `a` with `"ap`.',
      initial_content = {
        'local name = "Alice"',
        'local role = "admin"',
        '',
        '-- User info:',
        '-- paste here',
      },
      initial_cursor = { 1, 0 },
      par = 16,
      hints = {
        '`:reg ab` shows the contents of registers `a` and `b` side by side.',
        '`"ayy` on line 1, `j` `"byy` on line 2, `:reg ab<CR>`, then `3j` `"ap`.',
        'Inspecting registers with `:reg` helps confirm you stored the right text.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local name = "Alice"',
          'local role = "admin"',
          '',
          '-- User info:',
          '-- paste here',
          'local name = "Alice"',
        } },
      },
      expected_keystrokes = {
        {'shift', "'"}, {'a'}, {'y'}, {'y'},
        {'j'},
        {'shift', "'"}, {'b'}, {'y'}, {'y'},
        {'shift', ';'}, {'r'}, {'e'}, {'g'}, {'space'}, {'a'}, {'b'},
        {'enter'},
        {'enter'},
        {'3'}, {'j'},
        {'shift', "'"}, {'a'}, {'p'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Yank line 1 with `yy`, then delete line 3 with `jjdd`. Run `:reg "01` '
        .. 'to see the unnamed, yank, and first delete registers. Dismiss the display, then '
        .. 'paste the yank register `"0` below the current line with `"0p`.',
      initial_content = {
        'keep_this = "important"',
        'also_keep = "needed"',
        'remove_this = "trash"',
        'final_line = "done"',
      },
      initial_cursor = { 1, 0 },
      par = 14,
      hints = {
        '`:reg "01` shows the unnamed register (`""`), yank register (`"0`), and delete register (`"1`).',
        '`yy` `jj` `dd` `:reg "01<CR>` then `"0p` pastes the yanked line (not the deleted one).',
        'After inspecting, you can confidently choose `"0` for the yank or `"1` for the delete.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'keep_this = "important"',
          'also_keep = "needed"',
          'final_line = "done"',
          'keep_this = "important"',
        } },
      },
      expected_keystrokes = {
        {'y'}, {'y'},
        {'j'}, {'j'},
        {'d'}, {'d'},
        {'shift', ';'}, {'r'}, {'e'}, {'g'}, {'space'}, {'shift', "'"}, {'0'}, {'1'},
        {'enter'},
        {'enter'},
        {'shift', "'"}, {'0'}, {'p'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Store three lines into separate named registers: line 1 into `"a`, line 2 '
        .. 'into `"b`, line 3 into `"c`. Then go to line 5 and paste them in reverse order: '
        .. '`"cp` then `"bp` then `"ap`.',
      initial_content = {
        'alpha = 1',
        'beta = 2',
        'gamma = 3',
        '',
        '-- reversed:',
      },
      initial_cursor = { 1, 0 },
      par = 21,
      hints = {
        '`"ayy` on line 1, `j"byy` on line 2, `j"cyy` on line 3.',
        'Go to line 5 with `jj`, then `"cp` `"bp` `"ap` pastes in reverse.',
        'Optimal: "ayy j "byy j "cyy jj "cp "bp "ap (21 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'alpha = 1',
          'beta = 2',
          'gamma = 3',
          '',
          '-- reversed:',
          'gamma = 3',
          'beta = 2',
          'alpha = 1',
        } },
      },
      expected_keystrokes = {
        {'shift', "'"}, {'a'}, {'y'}, {'y'},
        {'j'},
        {'shift', "'"}, {'b'}, {'y'}, {'y'},
        {'j'},
        {'shift', "'"}, {'c'}, {'y'}, {'y'},
        {'j'}, {'j'},
        {'shift', "'"}, {'c'}, {'p'},
        {'shift', "'"}, {'b'}, {'p'},
        {'shift', "'"}, {'a'}, {'p'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Yank line 2 with `yy`. Then delete line 4 with `jjdd`. Use `:reg` to view '
        .. 'all registers. Dismiss the view, then paste from the unnamed register with `p` on '
        .. 'the last line. The unnamed register should hold the deleted line.',
      initial_content = {
        '-- header',
        'data = "yanked"',
        'temp = "skip"',
        'noise = "deleted"',
        '-- footer',
      },
      initial_cursor = { 2, 0 },
      par = 10,
      hints = {
        '`:reg` (no arguments) shows all registers — a comprehensive view of Vim\'s state.',
        'After `yy` and `dd`, the unnamed register holds the delete (most recent operation).',
        '`yy` `jj` `dd` `:reg<CR>` `G` `p` (keystrokes vary with dismissal).',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- header',
          'data = "yanked"',
          'temp = "skip"',
          '-- footer',
          'noise = "deleted"',
        } },
      },
      expected_keystrokes = {
        {'y'}, {'y'},
        {'j'}, {'j'},
        {'d'}, {'d'},
        {'shift', ';'}, {'r'}, {'e'}, {'g'},
        {'enter'},
        {'enter'},
        {'shift', 'g'},
        {'p'},
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { ':reg', ':registers' },
  xp_base = 110,

  summary = {
    text = 'The `:reg` command is your window into Vim\'s register system. Before a critical '
      .. 'paste, `:reg` lets you verify exactly what each register holds. Use `:reg abc` to '
      .. 'filter to specific registers. Building the habit of checking registers before pasting '
      .. 'prevents the frustration of pasting the wrong text.',
    key_takeaways = {
      '`:reg` shows all registers, `:reg abc` filters to specific ones',
      'Check registers before pasting to avoid surprises',
      'Named registers let you juggle multiple pieces of text with confidence',
    },
    next_lesson = '6.8',
  },
}
