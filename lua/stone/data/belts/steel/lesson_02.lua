-- stone/data/belts/steel/lesson_02.lua
-- Lesson 9.2: Command-Line Window — q: q/

return {
  id = '9.2',
  belt = 9,
  lesson = 2,
  title = 'Command-Line Window',
  belt_name = 'steel',
  estimated_minutes = 7,
  concepts = { 'cmdline-window', 'q-colon', 'q-slash', 'cmdline-window-edit' },

  intro = {
    text = '`q:` opens the command-line window — a full Vim buffer containing your Ex command '
      .. 'history. You can navigate it with `j`/`k`, edit any line with normal Vim commands, '
      .. 'and press `<CR>` to execute the line under the cursor. `q/` does the same for search '
      .. 'history. This is incredibly useful for modifying and re-running complex commands. '
      .. 'Close the window with `:q` or `Ctrl-c` without executing anything.',
    key_takeaways = {
      '`q:` opens the command history window (full Vim buffer)',
      '`q/` opens the search history window',
      'Navigate with `j`/`k`, edit with any Vim commands',
      'Press `<CR>` on a line to execute that command',
      'Close without executing using `:q` or `Ctrl-c`',
    },
    demo = {
      description = 'Watch the command-line window being used to edit and rerun a command.',
      keystrokes = { 'q', ':' },
      initial_content = {
        '-- The command-line window gives you',
        '-- full editing power over your',
        '-- command history.',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'The command-line window is opened with `q:` and search history with `q/`. '
        .. 'Fix the reference card below: line 2 should say `q:` not `Q:`, and line 3 should '
        .. 'say `q/` not `Q/`.',
      initial_content = {
        '-- Command-line window shortcuts:',
        '-- Q:  Open command history window',
        '-- Q/  Open search history window',
        '-- <CR> Execute command under cursor',
      },
      initial_cursor = { 2, 3 },
      par = 6,
      hints = {
        'Change `Q` to `q` on lines 2 and 3.',
        'Use `r` to replace: `rq` on line 2, then `j0f` to find `Q` on line 3, `rq`.',
        'Optimal: `rq` `j0lll` `rq` or similar (6 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- Command-line window shortcuts:',
          '-- q:  Open command history window',
          '-- q/  Open search history window',
          '-- <CR> Execute command under cursor',
        } },
      },
      expected_keystrokes = {
        {'r'}, {'q'},
        {'j'},
        {'r'}, {'q'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'This code lists the wrong shortcut for opening the command window from '
        .. 'inside the command line. Change `Ctrl-b` to `Ctrl-f` on line 3.',
      initial_content = {
        'local cmdline_tips = {',
        '  history = "q: opens command history",',
        '  edit = "Ctrl-b opens edit window from cmdline",',
        '  search = "q/ opens search history",',
        '}',
      },
      initial_cursor = { 3, 10 },
      par = 8,
      hints = {
        'Find `Ctrl-b` on line 3 and change it to `Ctrl-f`.',
        'Use `f-` to jump to the `-` after Ctrl, then `lrfl` or use `fb` then `rf`.',
        'Optimal: `fb` `rf` (find `b`, replace with `f`) — but find the right `b`.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local cmdline_tips = {',
          '  history = "q: opens command history",',
          '  edit = "Ctrl-f opens edit window from cmdline",',
          '  search = "q/ opens search history",',
          '}',
        } },
      },
      expected_keystrokes = {
        {'f'}, {'b'},
        {'r'}, {'f'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Fill in the blanks in this tutorial text. Line 2: replace `BLANK` with `q:`. '
        .. 'Line 3: replace `BLANK` with `q/`. Line 4: replace `BLANK` with `<CR>`.',
      initial_content = {
        'Command-Line Window Tutorial:',
        '1. Press BLANK to open command history',
        '2. Press BLANK to open search history',
        '3. Press BLANK to execute the selected command',
        '4. Press :q to close without executing',
      },
      initial_cursor = { 2, 9 },
      par = 24,
      hints = {
        'Replace each `BLANK` with the correct shortcut.',
        'Line 2: `cw` then type `q:`. Line 3: `cw` then type `q/`. Line 4: `cw` then type `<CR>`.',
        'Use `cw` on each BLANK, type the replacement, `<Esc>`, move to next.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'Command-Line Window Tutorial:',
          '1. Press q: to open command history',
          '2. Press q/ to open search history',
          '3. Press <CR> to execute the selected command',
          '4. Press :q to close without executing',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'i'}, {'w'},
        {'q'},
        {'shift', ';'},
        {'escape'},
        {'j'},
        {'c'}, {'i'}, {'w'},
        {'q'},
        {'/'},
        {'escape'},
        {'j'},
        {'c'}, {'i'}, {'w'},
        {'shift', ','},
        {'shift', 'c'},
        {'shift', 'r'},
        {'shift', '.'},
        {'escape'},
      },
      filetype = 'text',
    },
  },

  keys_introduced = { 'q:', 'q/' },
  xp_base = 110,

  summary = {
    text = 'The command-line window (`q:` and `q/`) gives you a full Vim buffer for editing '
      .. 'commands and searches. This is invaluable for complex commands — instead of retyping '
      .. 'a long substitution, open `q:`, find it in history, edit it, and press `<CR>`. '
      .. 'You can also reach it from the command line with `Ctrl-f`.',
    key_takeaways = {
      '`q:` opens command history as an editable buffer',
      '`q/` opens search history as an editable buffer',
      '`Ctrl-f` switches from command line to the editing window',
      'Press `<CR>` to execute, `:q` or `Ctrl-c` to cancel',
    },
    next_lesson = '9.3',
  },
}
