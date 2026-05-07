-- stone/data/belts/red/lesson_06.lua
-- Lesson 7.6: Window Rearranging — Ctrl-w r/R/x/H/J/K/L/T

return {
  id = '7.6',
  belt = 7,
  lesson = 6,
  title = 'Window Rearranging',
  belt_name = 'red',
  estimated_minutes = 7,
  concepts = { 'window-rotate', 'window-exchange', 'window-move-position', 'window-to-tab' },

  intro = {
    text = 'Sometimes you need to rearrange windows without closing and reopening them. '
      .. '`Ctrl-w r` rotates windows downward/rightward in the current row or column, and '
      .. '`Ctrl-w R` rotates in the opposite direction. `Ctrl-w x` exchanges the current window '
      .. 'with the next one — handy for swapping two adjacent splits. For more dramatic moves, '
      .. 'the uppercase `Ctrl-w H/J/K/L` commands move the current window to the far edge of the '
      .. 'screen and change the split orientation: `Ctrl-w H` moves it to the far left as a full-height '
      .. 'vertical split, `Ctrl-w L` to the far right, `Ctrl-w J` to the bottom as a full-width '
      .. 'horizontal split, and `Ctrl-w K` to the top. Finally, `Ctrl-w T` moves the current '
      .. 'window to a brand new tab.',
    key_takeaways = {
      '`Ctrl-w r` rotates windows down/right; `Ctrl-w R` rotates up/left',
      '`Ctrl-w x` exchanges current window with the next one',
      '`Ctrl-w H/J/K/L` moves window to far left/bottom/top/right edge',
      '`Ctrl-w T` breaks the current window out into a new tab',
    },
    demo = {
      description = 'Demonstrate rotating windows and moving a window to the far left edge.',
      keystrokes = { '<C-w>', 'r', '<C-w>', 'x', '<C-w>', 'H' },
      initial_content = {
        '-- Window A: routes.lua',
        'app.get("/", handler)',
        'app.post("/users", create)',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'Each keymap has the wrong Ctrl-w character. The `<leader>wr` binding should use '
        .. '`<C-w>r` but has `<C-w>x`. Fix the command character on each line to match the keybinding hint.',
      initial_content = {
        '-- Window rearranging keymaps',
        'vim.keymap.set("n", "<leader>wr", "<C-w>x")  -- rotate windows forward',
        'vim.keymap.set("n", "<leader>wR", "<C-w>T")  -- rotate windows backward',
        'vim.keymap.set("n", "<leader>wx", "<C-w>R")  -- exchange with next window',
        'vim.keymap.set("n", "<leader>wT", "<C-w>r")  -- move window to new tab',
      },
      initial_cursor = { 2, 40 },
      par = 11,
      hints = {
        'Rotate forward is `r`, backward is `R`, exchange is `x`, move to tab is `T`.',
        'The cursor is on the wrong character. Use `r` to replace it with the correct one.',
        'Optimal: `rr` `j` `rR` `j` `rx` `j` `rT` (11 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- Window rearranging keymaps',
          'vim.keymap.set("n", "<leader>wr", "<C-w>r")  -- rotate windows forward',
          'vim.keymap.set("n", "<leader>wR", "<C-w>R")  -- rotate windows backward',
          'vim.keymap.set("n", "<leader>wx", "<C-w>x")  -- exchange with next window',
          'vim.keymap.set("n", "<leader>wT", "<C-w>T")  -- move window to new tab',
        } },
      },
      expected_keystrokes = {
        {'r'}, {'r'},
        {'j'},
        {'r'}, {'shift', 'r'},
        {'j'},
        {'r'}, {'x'},
        {'j'},
        {'r'}, {'shift', 't'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'The move-to-edge commands use uppercase H/J/K/L, but this table has them in '
        .. 'lowercase. Fix all four entries by replacing the lowercase letter with its uppercase '
        .. 'version (lines 2-5).',
      initial_content = {
        'local move_edge = {',
        '  far_left   = "<C-w>h",  -- should be H (uppercase)',
        '  far_bottom = "<C-w>j",  -- should be J (uppercase)',
        '  far_top    = "<C-w>k",  -- should be K (uppercase)',
        '  far_right  = "<C-w>l",  -- should be L (uppercase)',
        '}',
      },
      initial_cursor = { 2, 21 },
      par = 11,
      hints = {
        'The directional navigation keys are lowercase h/j/k/l, but move-to-edge uses uppercase H/J/K/L.',
        'The cursor is on the letter to fix. Use `rX` to replace with uppercase.',
        'Optimal: `rH` `j` `rJ` `j` `rK` `j` `rL` (11 keystrokes — columns align)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local move_edge = {',
          '  far_left   = "<C-w>H",  -- should be H (uppercase)',
          '  far_bottom = "<C-w>J",  -- should be J (uppercase)',
          '  far_top    = "<C-w>K",  -- should be K (uppercase)',
          '  far_right  = "<C-w>L",  -- should be L (uppercase)',
          '}',
        } },
      },
      expected_keystrokes = {
        {'r'}, {'shift', 'h'},
        {'j'},
        {'r'}, {'shift', 'j'},
        {'j'},
        {'r'}, {'shift', 'k'},
        {'j'},
        {'r'}, {'shift', 'l'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'This reference table confuses rotation with exchange. Fix line 3: change '
        .. '`exchanges` to `rotates`. Fix line 5: change `rotates` to `exchanges`.',
      initial_content = {
        '# Window Rearranging Reference',
        '',
        '<C-w>r  exchanges windows forward in current row/column',
        '<C-w>R  rotates windows backward in current row/column',
        '<C-w>x  rotates the current window with the next one',
        '<C-w>T  moves the current window to a new tab',
      },
      initial_cursor = { 3, 0 },
      par = 28,
      hints = {
        '`<C-w>r` rotates (not exchanges), and `<C-w>x` exchanges (not rotates).',
        'On line 3, jump to `exchanges` and change the word. On line 5, change `rotates` similarly.',
        'Optimal: `W` `ciw` `rotates` `<Esc>` on line 3, then `jj` `W` `ciw` `exchanges` `<Esc>` on line 5 (28 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '# Window Rearranging Reference',
          '',
          '<C-w>r  rotates windows forward in current row/column',
          '<C-w>R  rotates windows backward in current row/column',
          '<C-w>x  exchanges the current window with the next one',
          '<C-w>T  moves the current window to a new tab',
        } },
      },
      expected_keystrokes = {
        {'shift', 'w'},
        {'c'}, {'i'}, {'w'},
        {'r'}, {'o'}, {'t'}, {'a'}, {'t'}, {'e'}, {'s'},
        {'escape'},
        {'j'}, {'j'},
        {'shift', 'w'},
        {'c'}, {'i'}, {'w'},
        {'e'}, {'x'}, {'c'}, {'h'}, {'a'}, {'n'}, {'g'}, {'e'}, {'s'},
        {'escape'},
      },
      filetype = 'markdown',
    },
    {
      instruction = 'Delete the two lines that contain commands which do NOT rearrange windows. '
        .. 'Rearranging commands are: r, R, x, H, J, K, L, T. Navigation and sizing commands '
        .. 'do not belong here.',
      initial_content = {
        '-- Window rearranging commands only:',
        '<C-w>r  -- rotate forward',
        '<C-w>=  -- equalize size (NOT rearranging)',
        '<C-w>x  -- exchange windows',
        '<C-w>H  -- move to far left',
        '<C-w>w  -- cycle next (NOT rearranging)',
        '<C-w>T  -- move to new tab',
      },
      initial_cursor = { 1, 0 },
      par = 8,
      hints = {
        'Look for commands that are about sizing (`=`) or navigation (`w`) rather than rearranging.',
        'Line 3 (`<C-w>=`) and line 6 (`<C-w>w`) are not rearranging commands.',
        'Optimal: `2j` `dd` to delete line 3, then `2j` `dd` to delete the other (8 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- Window rearranging commands only:',
          '<C-w>r  -- rotate forward',
          '<C-w>x  -- exchange windows',
          '<C-w>H  -- move to far left',
          '<C-w>T  -- move to new tab',
        } },
      },
      expected_keystrokes = {
        {'2'}, {'j'},
        {'d'}, {'d'},
        {'2'}, {'j'},
        {'d'}, {'d'},
      },
      filetype = 'vim',
    },
    {
      instruction = 'Rearrange these workflow steps into the correct order. Move line 4 (the rotate '
        .. 'step) up to become line 3, so the workflow is: open splits, rotate to reorder, then '
        .. 'move a window to its own tab.',
      initial_content = {
        '-- Workflow: organize a 3-file layout',
        'Step 1: Open three vertical splits with :vsplit',
        'Step 3: Use <C-w>T to send the test file to its own tab',
        'Step 2: Use <C-w>r to rotate the splits into the right order',
      },
      initial_cursor = { 4, 0 },
      par = 4,
      hints = {
        'Line 4 (Step 2) should come before line 3 (Step 3).',
        'With cursor on line 4, cut the line and paste it one position higher.',
        'Optimal: `dd` `k` `p` (4 keystrokes — paste below Step 1)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- Workflow: organize a 3-file layout',
          'Step 1: Open three vertical splits with :vsplit',
          'Step 2: Use <C-w>r to rotate the splits into the right order',
          'Step 3: Use <C-w>T to send the test file to its own tab',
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

  keys_introduced = { '<C-w>r', '<C-w>R', '<C-w>x', '<C-w>H', '<C-w>J', '<C-w>K', '<C-w>L', '<C-w>T' },
  xp_base = 130,

  summary = {
    text = 'Window rearranging lets you reorganize your layout without closing and reopening splits. '
      .. '`Ctrl-w r` and `Ctrl-w R` rotate windows in their row or column, `Ctrl-w x` swaps two '
      .. 'adjacent windows, and the uppercase `Ctrl-w H/J/K/L` commands move a window to the screen '
      .. 'edge while changing split orientation. When a window deserves its own workspace, `Ctrl-w T` '
      .. 'sends it to a new tab. Combined with navigation and sizing, you now have complete control '
      .. 'over your Vim window layout.',
    key_takeaways = {
      '`Ctrl-w r/R` rotates windows forward/backward in the current row or column',
      '`Ctrl-w x` exchanges the current window with its neighbor',
      '`Ctrl-w H/J/K/L` moves the window to the far edge and changes split orientation',
      '`Ctrl-w T` moves the current window to a new tab',
    },
    next_lesson = '7.7',
  },
}
