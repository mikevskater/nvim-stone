-- stone/data/belts/red/lesson_07.lua
-- Lesson 7.7: Tab Pages — :tabnew :tabnext :tabprev :tabclose gt gT {n}gt

return {
  id = '7.7',
  belt = 7,
  lesson = 7,
  title = 'Tab Pages',
  belt_name = 'red',
  estimated_minutes = 6,
  concepts = { 'tab-pages', 'tabnew', 'tab-navigation', 'tab-close', 'gt-gT' },

  intro = {
    text = 'Tab pages in Vim are like workspaces — each tab can hold its own arrangement of '
      .. 'split windows. Use `:tabnew` to open a new tab, `:tabnext` (or `gt`) and `:tabprev` '
      .. '(or `gT`) to move between them, and `:tabclose` to dismiss one. You can also jump '
      .. 'directly to tab number N with `{n}gt` — for example, `2gt` goes to the second tab. '
      .. 'Tabs are ideal for separating unrelated tasks: one tab for source code, another for '
      .. 'tests, a third for documentation. Unlike buffers, tabs give you a visual indicator '
      .. 'in the tabline so you always know which workspace you are in.',
    key_takeaways = {
      '`:tabnew` opens a new tab page',
      '`gt` moves to the next tab, `gT` moves to the previous tab',
      '`{n}gt` jumps directly to tab number N (e.g., `2gt` for tab 2)',
      '`:tabclose` closes the current tab without quitting Vim',
      '`:tabnext` and `:tabprev` are the Ex-command equivalents of `gt` and `gT`',
    },
    demo = {
      description = 'Watch how tab commands are used in a typical workflow configuration.',
      keystrokes = { 'c', 'w', ':tabnew', '<Esc>', 'c', 'w', ':tabnext', '<Esc>' },
      initial_content = {
        '-- Tab workflow cheatsheet:',
        ':tabnew       Open new tab',
        ':tabnext      Go to next tab',
        ':tabprev      Go to previous tab',
        ':tabclose     Close current tab',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'The `:tabclose` line is in the wrong position — it should be the last command '
        .. 'in the list (after `:tabprev`). Move line 3 down to become line 5.',
      initial_content = {
        'local tab_workflow = {',
        '  ":tabnew",      -- Create new tab',
        '  ":tabclose",    -- Close tab (should be last!)',
        '  ":tabnext",     -- Next tab',
        '  ":tabprev",     -- Previous tab',
        '}',
      },
      initial_cursor = { 3, 0 },
      par = 4,
      hints = {
        'Cut the `:tabclose` line and paste it after the `:tabprev` line.',
        'Use `dd` to cut line 3, then navigate to `:tabprev` and paste below.',
        'Optimal: `dd` `j` `p` (4 keystrokes — after dd, cursor is on `:tabnext`, j to `:tabprev`, p pastes below)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local tab_workflow = {',
          '  ":tabnew",      -- Create new tab',
          '  ":tabnext",     -- Next tab',
          '  ":tabprev",     -- Previous tab',
          '  ":tabclose",    -- Close tab (should be last!)',
          '}',
        } },
      },
      expected_keystrokes = {
        {'d'}, {'d'},
        {'j'},
        {'p'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Complete this keymap configuration by replacing each TODO with the '
        .. 'correct tab navigation command. Tab 1: `gt`, Tab 2: `gT`, Tab 3: `tabnew`, '
        .. 'Tab 4: `tabclose`.',
      initial_content = {
        'vim.keymap.set("n", "<leader>tn", "<cmd>TODO<CR>",  { desc = "New tab" })',
        'vim.keymap.set("n", "<leader>tc", "<cmd>TODO<CR>",  { desc = "Close tab" })',
        'vim.keymap.set("n", "<leader>tl", "TODO",           { desc = "Next tab" })',
        'vim.keymap.set("n", "<leader>th", "TODO",           { desc = "Prev tab" })',
      },
      initial_cursor = { 1, 0 },
      par = 40,
      hints = {
        'The Ex commands go inside `<cmd>...<CR>` and the normal-mode keys go bare.',
        '`:tabnew` and `:tabclose` are Ex commands; `gt` and `gT` are normal-mode mappings.',
        'Use `fT` to find TODO, then `cw` to change it. Line 1: `tabnew`, Line 2: `tabclose`, Line 3: `gt`, Line 4: `gT`.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'vim.keymap.set("n", "<leader>tn", "<cmd>tabnew<CR>",  { desc = "New tab" })',
          'vim.keymap.set("n", "<leader>tc", "<cmd>tabclose<CR>",  { desc = "Close tab" })',
          'vim.keymap.set("n", "<leader>tl", "gt",           { desc = "Next tab" })',
          'vim.keymap.set("n", "<leader>th", "gT",           { desc = "Prev tab" })',
        } },
      },
      expected_keystrokes = {
        {'f'}, {'shift', 't'},
        {'c'}, {'w'},
        {'t'}, {'a'}, {'b'}, {'n'}, {'e'}, {'w'},
        {'escape'},
        {'j'},
        {'f'}, {'shift', 't'},
        {'c'}, {'w'},
        {'t'}, {'a'}, {'b'}, {'c'}, {'l'}, {'o'}, {'s'}, {'e'},
        {'escape'},
        {'j'},
        {'f'}, {'shift', 't'},
        {'c'}, {'w'},
        {'g'}, {'t'},
        {'escape'},
        {'j'},
        {'f'}, {'shift', 't'},
        {'c'}, {'w'},
        {'g'}, {'shift', 't'},
        {'escape'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'This workflow document has the tab navigation steps in the wrong order. '
        .. 'Rearrange them so the sequence is: 1) open new tab, 2) edit the file, '
        .. '3) go back to previous tab, 4) close the extra tab. '
        .. 'Use `ddp` and `ddkP` to move lines.',
      initial_content = {
        '# Tab Workflow',
        'Step 3: :tabprev       -- Return to original tab',
        'Step 1: :tabnew        -- Open a fresh tab',
        'Step 4: :tabclose      -- Close the temporary tab',
        'Step 2: Edit the file  -- Make your changes',
      },
      initial_cursor = { 2, 0 },
      par = 12,
      hints = {
        'You need to reorder lines 2-5 so Steps 1-4 appear in numeric order.',
        'Move "Step 1" from line 3 up: `j` `dd` `k` `P`. Then sort remaining steps similarly.',
        'Target order: Step 1 (:tabnew), Step 2 (Edit), Step 3 (:tabprev), Step 4 (:tabclose).',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '# Tab Workflow',
          'Step 1: :tabnew        -- Open a fresh tab',
          'Step 2: Edit the file  -- Make your changes',
          'Step 3: :tabprev       -- Return to original tab',
          'Step 4: :tabclose      -- Close the temporary tab',
        } },
      },
      expected_keystrokes = {
        {'j'},
        {'d'}, {'d'},
        {'k'},
        {'shift', 'p'},
        {'shift', 'g'},
        {'d'}, {'d'},
        {'2'}, {'k'},
        {'p'},
      },
      filetype = 'markdown',
    },
    {
      instruction = 'Fill in the comment annotations with the correct `{n}gt` jump targets. '
        .. 'Replace each `?` with the tab number you would press before `gt` to reach that tab.',
      initial_content = {
        '-- Jump to specific tabs with {n}gt:',
        'jump_to_source = "?gt"  -- Tab 1: source code',
        'jump_to_tests  = "?gt"  -- Tab 2: test files',
        'jump_to_docs   = "?gt"  -- Tab 3: documentation',
        'jump_to_repl   = "?gt"  -- Tab 4: REPL session',
      },
      initial_cursor = { 2, 0 },
      par = 13,
      hints = {
        '`{n}gt` means type the number then `gt` — e.g., `1gt` for tab 1.',
        'Replace each `?` with the corresponding tab number: 1, 2, 3, 4.',
        'Optimal: `f?` `r1` on line 2, then `j` `r2`, `j` `r3`, `j` `r4` — columns align (13 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- Jump to specific tabs with {n}gt:',
          'jump_to_source = "1gt"  -- Tab 1: source code',
          'jump_to_tests  = "2gt"  -- Tab 2: test files',
          'jump_to_docs   = "3gt"  -- Tab 3: documentation',
          'jump_to_repl   = "4gt"  -- Tab 4: REPL session',
        } },
      },
      expected_keystrokes = {
        {'f'}, {'shift', '/'},
        {'r'}, {'1'},
        {'j'},
        {'r'}, {'2'},
        {'j'},
        {'r'}, {'3'},
        {'j'},
        {'r'}, {'4'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Delete the two lines that contain commands which are NOT related to tab '
        .. 'pages. The buffer and window commands do not belong in this tab reference.',
      initial_content = {
        '-- Tab Page Reference',
        ':tabnew     -- New tab',
        ':bnext      -- Next buffer (NOT a tab command)',
        ':tabnext    -- Next tab',
        ':split      -- Split window (NOT a tab command)',
        ':tabprev    -- Previous tab',
        ':tabclose   -- Close tab',
      },
      initial_cursor = { 3, 0 },
      par = 5,
      hints = {
        'Lines with `:bnext` and `:split` are buffer/window commands, not tab commands.',
        'Position on line 3 and `dd`, then position on the `:split` line and `dd`.',
        'With cursor on line 3: `dd` removes `:bnext`, then `jdd` removes `:split`.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- Tab Page Reference',
          ':tabnew     -- New tab',
          ':tabnext    -- Next tab',
          ':tabprev    -- Previous tab',
          ':tabclose   -- Close tab',
        } },
      },
      expected_keystrokes = {
        {'d'}, {'d'},
        {'j'},
        {'d'}, {'d'},
      },
      filetype = 'vim',
    },
  },

  keys_introduced = { ':tabnew', ':tabnext', ':tabprev', ':tabclose', 'gt', 'gT', '{n}gt' },
  xp_base = 120,

  summary = {
    text = 'Tab pages let you organize your Vim session into separate workspaces. Use `:tabnew` '
      .. 'to create a new tab, `gt`/`gT` to cycle between them, and `{n}gt` to jump directly '
      .. 'to a numbered tab. Close tabs with `:tabclose` when you are done with a workspace. '
      .. 'Tabs shine when you are working on multiple unrelated tasks and want to keep each '
      .. 'context separate without losing your window layout.',
    key_takeaways = {
      '`:tabnew` creates, `:tabclose` destroys, `gt`/`gT` navigates',
      '`{n}gt` jumps directly to tab N for fast switching',
      'Tabs are workspaces — each holds its own window arrangement',
    },
    next_lesson = '7.8',
  },
}
