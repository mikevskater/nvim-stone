-- stone/data/belts/red/lesson_04.lua
-- Lesson 7.4: Window Navigation — Ctrl-w h/j/k/l, Ctrl-w w, Ctrl-w p

return {
  id = '7.4',
  belt = 7,
  lesson = 4,
  title = 'Window Navigation',
  belt_name = 'red',
  estimated_minutes = 6,
  concepts = { 'window-nav-hjkl', 'window-cycle', 'window-previous' },

  intro = {
    text = 'When you have multiple splits open, you need efficient ways to move between them. '
      .. 'Vim uses `Ctrl-w` as a prefix for all window commands. The most natural navigation '
      .. 'keys mirror normal movement: `Ctrl-w h` moves to the window on the left, `Ctrl-w j` '
      .. 'moves down, `Ctrl-w k` moves up, and `Ctrl-w l` moves to the right. For quick cycling, '
      .. '`Ctrl-w w` jumps to the next window in order, and `Ctrl-w p` jumps back to the previous '
      .. 'window you were in — perfect for toggling between two files.',
    key_takeaways = {
      '`Ctrl-w h/j/k/l` navigates to the window in that direction',
      '`Ctrl-w w` cycles forward through all windows',
      '`Ctrl-w p` jumps to the previously active window',
      'All window commands start with the `Ctrl-w` prefix',
    },
    demo = {
      description = 'Demonstrate navigating between windows using Ctrl-w with direction keys.',
      keystrokes = { '<C-w>', 'j', '<C-w>', 'l', '<C-w>', 'p', '<C-w>', 'w' },
      initial_content = {
        '-- Window 1: editor.lua',
        'local M = {}',
        'function M.open() end',
        'return M',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'This keymap config has the direction letters wrong. Each `<C-w>` mapping should '
        .. 'match the leader key hint: `wh` should map to `<C-w>h`, but line 2 has `<C-w>l` instead. '
        .. 'Fix the last letter of each `<C-w>` mapping on lines 2-5.',
      initial_content = {
        '-- Window navigation keymaps',
        'vim.keymap.set("n", "<leader>wh", "<C-w>l")  -- move to left window',
        'vim.keymap.set("n", "<leader>wj", "<C-w>k")  -- move to window below',
        'vim.keymap.set("n", "<leader>wk", "<C-w>j")  -- move to window above',
        'vim.keymap.set("n", "<leader>wl", "<C-w>h")  -- move to right window',
      },
      initial_cursor = { 2, 40 },
      par = 11,
      hints = {
        'The direction letter after `<C-w>` is wrong on each line. It should match the keybinding hint.',
        'Left=h, below=j, above=k, right=l. Use `r` to replace the single character.',
        'Optimal: `rh` `j` `rj` `j` `rk` `j` `rl` (11 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- Window navigation keymaps',
          'vim.keymap.set("n", "<leader>wh", "<C-w>h")  -- move to left window',
          'vim.keymap.set("n", "<leader>wj", "<C-w>j")  -- move to window below',
          'vim.keymap.set("n", "<leader>wk", "<C-w>k")  -- move to window above',
          'vim.keymap.set("n", "<leader>wl", "<C-w>l")  -- move to right window',
        } },
      },
      expected_keystrokes = {
        {'r'}, {'h'},
        {'j'},
        {'r'}, {'j'},
        {'j'},
        {'r'}, {'k'},
        {'j'},
        {'r'}, {'l'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'This cheatsheet has two lines with wrong commands. Line 3 says `<C-w>w` '
        .. 'cycles to the "previous" window, but it actually cycles to the "next" window. '
        .. 'Line 4 says `<C-w>p` goes to the "next" window, but it goes to the "previous" window. '
        .. 'Fix both lines by swapping the words `next` and `previous`.',
      initial_content = {
        '# Window Navigation Cheatsheet',
        '<C-w>h/j/k/l  -- directional navigation',
        '<C-w>w        -- cycle to previous window',
        '<C-w>p        -- jump to next window',
      },
      initial_cursor = { 3, 0 },
      par = 23,
      hints = {
        'On line 3, find the word `previous` and change it to `next`. Then fix line 4 similarly.',
        'Use `fp` to find `previous` on line 3, then `ciw` to change the word.',
        'Optimal: `fp` `ciw` `next` `<Esc>` then `j` `ciw` `previous` `<Esc>` (23 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '# Window Navigation Cheatsheet',
          '<C-w>h/j/k/l  -- directional navigation',
          '<C-w>w        -- cycle to next window',
          '<C-w>p        -- jump to previous window',
        } },
      },
      expected_keystrokes = {
        {'f'}, {'p'},
        {'c'}, {'i'}, {'w'},
        {'n'}, {'e'}, {'x'}, {'t'},
        {'escape'},
        {'j'},
        {'c'}, {'i'}, {'w'},
        {'p'}, {'r'}, {'e'}, {'v'}, {'i'}, {'o'}, {'u'}, {'s'},
        {'escape'},
      },
      filetype = 'markdown',
    },
    {
      instruction = 'Complete this Lua configuration by replacing each `???` with the correct '
        .. 'Ctrl-w key. The comments describe the desired behavior.',
      initial_content = {
        'local nav = {',
        '  left  = "<C-w>???",  -- focus window to the left',
        '  down  = "<C-w>???",  -- focus window below',
        '  up    = "<C-w>???",  -- focus window above',
        '  right = "<C-w>???",  -- focus window to the right',
        '  cycle = "<C-w>???",  -- cycle to next window',
        '  prev  = "<C-w>???",  -- jump to previous window',
        '}',
      },
      initial_cursor = { 2, 16 },
      par = 29,
      hints = {
        'Each `???` should be a single letter: h, j, k, l, w, or p.',
        'Left=h, down=j, up=k, right=l, cycle=w, previous=p.',
        'Use `3s` to delete all three `?` marks and enter insert mode. Type the letter, `<Esc>`, then `j` to next line.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local nav = {',
          '  left  = "<C-w>h",  -- focus window to the left',
          '  down  = "<C-w>j",  -- focus window below',
          '  up    = "<C-w>k",  -- focus window above',
          '  right = "<C-w>l",  -- focus window to the right',
          '  cycle = "<C-w>w",  -- cycle to next window',
          '  prev  = "<C-w>p",  -- jump to previous window',
          '}',
        } },
      },
      expected_keystrokes = {
        {'3'}, {'s'}, {'h'}, {'escape'},
        {'j'}, {'3'}, {'s'}, {'j'}, {'escape'},
        {'j'}, {'3'}, {'s'}, {'k'}, {'escape'},
        {'j'}, {'3'}, {'s'}, {'l'}, {'escape'},
        {'j'}, {'3'}, {'s'}, {'w'}, {'escape'},
        {'j'}, {'3'}, {'s'}, {'p'}, {'escape'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Delete the two lines that contain INVALID window navigation commands. '
        .. 'The valid directional keys are h, j, k, l. The valid utility keys are w and p.',
      initial_content = {
        '-- Valid window navigation commands:',
        '<C-w>h  -- move left',
        '<C-w>j  -- move down',
        '<C-w>z  -- INVALID',
        '<C-w>k  -- move up',
        '<C-w>l  -- move right',
        '<C-w>m  -- INVALID',
        '<C-w>w  -- cycle next',
        '<C-w>p  -- previous window',
      },
      initial_cursor = { 1, 0 },
      par = 8,
      hints = {
        'Look for lines with commands that are not h, j, k, l, w, or p.',
        'Lines 4 and 7 contain `<C-w>z` and `<C-w>m` which are not directional navigation commands.',
        'Optimal: `3j` `dd` to delete line 4, then `2j` `dd` to delete the other invalid line (8 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- Valid window navigation commands:',
          '<C-w>h  -- move left',
          '<C-w>j  -- move down',
          '<C-w>k  -- move up',
          '<C-w>l  -- move right',
          '<C-w>w  -- cycle next',
          '<C-w>p  -- previous window',
        } },
      },
      expected_keystrokes = {
        {'3'}, {'j'},
        {'d'}, {'d'},
        {'2'}, {'j'},
        {'d'}, {'d'},
      },
      filetype = 'vim',
    },
    {
      instruction = 'Rearrange this workflow by moving line 4 (`Step 2`) above line 3 (`Step 3`) '
        .. 'so the steps are in the correct order: open split, navigate to it, then edit.',
      initial_content = {
        '-- Workflow: edit a file in a new split',
        'Step 1: :vsplit alternate.lua',
        'Step 3: Edit the file in the new window',
        'Step 2: <C-w>l to navigate to the new split',
      },
      initial_cursor = { 4, 0 },
      par = 4,
      hints = {
        'You need to move the current line (line 4) up by one position.',
        'Use `dd` to cut the line, `k` to move up, then `p` to paste below.',
        'Optimal: `dd` `k` `p` (4 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- Workflow: edit a file in a new split',
          'Step 1: :vsplit alternate.lua',
          'Step 2: <C-w>l to navigate to the new split',
          'Step 3: Edit the file in the new window',
        } },
      },
      expected_keystrokes = {
        {'d'}, {'d'},
        {'k'},
        {'p'},
      },
      filetype = 'vim',
    },
  },

  keys_introduced = { '<C-w>h', '<C-w>j', '<C-w>k', '<C-w>l', '<C-w>w', '<C-w>p' },
  xp_base = 120,

  summary = {
    text = 'Window navigation in Vim follows the same directional logic as cursor movement. '
      .. '`Ctrl-w h/j/k/l` moves focus in the corresponding direction, `Ctrl-w w` cycles through '
      .. 'all windows sequentially, and `Ctrl-w p` toggles back to the last window you were in. '
      .. 'These commands become second nature quickly and are essential for any multi-file workflow.',
    key_takeaways = {
      '`Ctrl-w h/j/k/l` moves to the window left/down/up/right',
      '`Ctrl-w w` cycles forward through windows',
      '`Ctrl-w p` returns to the previously active window',
    },
    next_lesson = '7.5',
  },
}
