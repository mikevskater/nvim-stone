-- stone/data/belts/red/lesson_09.lua
-- Lesson 7.9: Quickfix List — :copen :cclose :cnext :cprev :cc {n} :cdo

return {
  id = '7.9',
  belt = 7,
  lesson = 9,
  title = 'Quickfix List',
  belt_name = 'red',
  estimated_minutes = 6,
  concepts = { 'quickfix-list', 'quickfix-navigation', 'copen-cclose', 'cdo-batch', 'cc-jump' },

  intro = {
    text = 'The quickfix list is Vim\'s built-in mechanism for working with lists of locations '
      .. '— compiler errors, grep results, lint warnings, and more. Use `:copen` to open the '
      .. 'quickfix window and `:cclose` to dismiss it. Navigate entries with `:cnext` and '
      .. '`:cprev`, or jump directly to entry N with `:cc N`. The real power is `:cdo`, which '
      .. 'runs a command on every entry in the quickfix list — perfect for fixing all matches '
      .. 'from a `:vimgrep` search. Many plugins (LSP, linters, test runners) populate the '
      .. 'quickfix list, making it a universal interface for jumping to problems in your code.',
    key_takeaways = {
      '`:copen` opens the quickfix window, `:cclose` closes it',
      '`:cnext` and `:cprev` step through entries one at a time',
      '`:cc N` jumps directly to quickfix entry number N',
      '`:cdo {cmd}` runs a command on every entry in the quickfix list',
      'Many tools (`:vimgrep`, LSP, linters) populate the quickfix list automatically',
    },
    demo = {
      description = 'Watch how quickfix commands navigate through a list of search results.',
      keystrokes = { 'c', 'w', ':copen', '<Esc>', 'c', 'w', ':cnext', '<Esc>' },
      initial_content = {
        '-- Quickfix workflow:',
        ':vimgrep /TODO/ **/*.lua',
        ':copen',
        ':cnext',
        ':cprev',
        ':cc 3',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'Complete this quickfix workflow by replacing each TODO with the correct '
        .. 'command: `:copen`, `:cnext`, `:cprev`, `:cclose`.',
      initial_content = {
        '# Quickfix Error Review Workflow',
        '1. :make                -- Run compiler, populates quickfix',
        '2. TODO                 -- Open quickfix window to see errors',
        '3. TODO                 -- Jump to next error',
        '4. TODO                 -- Go back to previous error',
        '5. Fix the code         -- Edit the problematic line',
        '6. TODO                 -- Close quickfix when done',
      },
      initial_cursor = { 3, 0 },
      par = 46,
      hints = {
        'Match each description: open window, next error, previous error, close window.',
        '`:copen` opens, `:cnext` goes forward, `:cprev` goes back, `:cclose` closes.',
        'Use `/TODO<cr>` to find each placeholder, then `cw` to replace. `n` jumps to the next TODO.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '# Quickfix Error Review Workflow',
          '1. :make                -- Run compiler, populates quickfix',
          '2. :copen                 -- Open quickfix window to see errors',
          '3. :cnext                 -- Jump to next error',
          '4. :cprev                 -- Go back to previous error',
          '5. Fix the code         -- Edit the problematic line',
          '6. :cclose                 -- Close quickfix when done',
        } },
      },
      expected_keystrokes = {
        {'/'},
        {'shift', 't'}, {'shift', 'o'}, {'shift', 'd'}, {'shift', 'o'},
        {'enter'},
        {'c'}, {'w'}, {'shift', ';'}, {'c'}, {'o'}, {'p'}, {'e'}, {'n'}, {'escape'},
        {'n'},
        {'c'}, {'w'}, {'shift', ';'}, {'c'}, {'n'}, {'e'}, {'x'}, {'t'}, {'escape'},
        {'n'},
        {'c'}, {'w'}, {'shift', ';'}, {'c'}, {'p'}, {'r'}, {'e'}, {'v'}, {'escape'},
        {'n'},
        {'c'}, {'w'}, {'shift', ';'}, {'c'}, {'c'}, {'l'}, {'o'}, {'s'}, {'e'}, {'escape'},
      },
      filetype = 'markdown',
    },
    {
      instruction = 'Fix the keymap bindings: replace each wrong command with the correct '
        .. 'quickfix command. `:qopen` should be `:copen`, `:qclose` should be `:cclose`, '
        .. '`:qnext` should be `:cnext`, `:qprev` should be `:cprev`.',
      initial_content = {
        'vim.keymap.set("n", "<leader>qo", "<cmd>qopen<CR>",  { desc = "Open quickfix" })',
        'vim.keymap.set("n", "<leader>qc", "<cmd>qclose<CR>", { desc = "Close quickfix" })',
        'vim.keymap.set("n", "]q",         "<cmd>qnext<CR>",  { desc = "Next quickfix" })',
        'vim.keymap.set("n", "[q",         "<cmd>qprev<CR>",  { desc = "Prev quickfix" })',
      },
      initial_cursor = { 1, 40 },
      par = 11,
      hints = {
        'All quickfix commands start with `c`, not `q`: `:copen`, `:cclose`, `:cnext`, `:cprev`.',
        'The cursor is on the `q` that needs to be `c`. Use `rc` to replace it.',
        'Optimal: `rc` `j` `rc` `j` `rc` `j` `rc` (11 keystrokes — columns align on all lines)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'vim.keymap.set("n", "<leader>qo", "<cmd>copen<CR>",  { desc = "Open quickfix" })',
          'vim.keymap.set("n", "<leader>qc", "<cmd>cclose<CR>", { desc = "Close quickfix" })',
          'vim.keymap.set("n", "]q",         "<cmd>cnext<CR>",  { desc = "Next quickfix" })',
          'vim.keymap.set("n", "[q",         "<cmd>cprev<CR>",  { desc = "Prev quickfix" })',
        } },
      },
      expected_keystrokes = {
        {'r'}, {'c'},
        {'j'},
        {'r'}, {'c'},
        {'j'},
        {'r'}, {'c'},
        {'j'},
        {'r'}, {'c'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Complete the jump commands. Replace each `?` with the correct entry '
        .. 'number for `:cc`. Number them sequentially: 1, 2, 3, 4.',
      initial_content = {
        '-- Direct quickfix jumps with :cc {n}',
        'vim.cmd("cc ?")',
        'vim.cmd("cc ?")',
        'vim.cmd("cc ?")',
        'vim.cmd("cc ?")',
      },
      initial_cursor = { 2, 0 },
      par = 13,
      hints = {
        '`:cc N` jumps to quickfix entry number N.',
        'Replace `?` with `1` on line 2, `2` on line 3, `3` on line 4, `4` on line 5.',
        'Optimal: `f?` `r1` on line 2, then `j` `r2`, `j` `r3`, `j` `r4` — columns align (13 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- Direct quickfix jumps with :cc {n}',
          'vim.cmd("cc 1")',
          'vim.cmd("cc 2")',
          'vim.cmd("cc 3")',
          'vim.cmd("cc 4")',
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
      instruction = 'This grep-and-fix workflow uses `:cdo` to apply a substitution to all '
        .. 'quickfix matches. Complete the script by replacing each `???` with the correct '
        .. 'command: `vimgrep`, `copen`, `cdo`.',
      initial_content = {
        '-- Project-wide search and replace workflow',
        '-- Step 1: Search for all occurrences',
        'vim.cmd("??? /deprecated_fn/ **/*.lua")',
        '-- Step 2: Open quickfix to review matches',
        'vim.cmd("???")',
        '-- Step 3: Apply fix to every match',
        'vim.cmd("??? s/deprecated_fn/new_fn/g")',
      },
      initial_cursor = { 3, 0 },
      par = 31,
      hints = {
        'Step 1 searches the project, Step 2 shows the results, Step 3 applies the fix.',
        '`:vimgrep` searches, `:copen` opens the list, `:cdo` runs on each entry.',
        'Use `/???<cr>` to find placeholders, then `3s` to delete `???` and type the replacement.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- Project-wide search and replace workflow',
          '-- Step 1: Search for all occurrences',
          'vim.cmd("vimgrep /deprecated_fn/ **/*.lua")',
          '-- Step 2: Open quickfix to review matches',
          'vim.cmd("copen")',
          '-- Step 3: Apply fix to every match',
          'vim.cmd("cdo s/deprecated_fn/new_fn/g")',
        } },
      },
      expected_keystrokes = {
        {'/'},
        {'shift', '/'}, {'shift', '/'}, {'shift', '/'},
        {'enter'},
        {'3'}, {'s'}, {'v'}, {'i'}, {'m'}, {'g'}, {'r'}, {'e'}, {'p'}, {'escape'},
        {'n'},
        {'3'}, {'s'}, {'c'}, {'o'}, {'p'}, {'e'}, {'n'}, {'escape'},
        {'n'},
        {'3'}, {'s'}, {'c'}, {'d'}, {'o'}, {'escape'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Delete the two lines that contain commands NOT related to the quickfix '
        .. 'list. The location list command `:lopen` and the arglist command `:argdo` do not '
        .. 'belong in this quickfix reference.',
      initial_content = {
        '-- Quickfix Commands Reference',
        ':copen    -- Open quickfix window',
        ':cclose   -- Close quickfix window',
        ':lopen    -- Open location list (NOT quickfix)',
        ':cnext    -- Next quickfix entry',
        ':cprev    -- Previous quickfix entry',
        ':argdo    -- Run on arglist (NOT quickfix)',
        ':cc 5     -- Jump to entry 5',
        ':cdo      -- Run command on each entry',
      },
      initial_cursor = { 4, 0 },
      par = 6,
      hints = {
        '`:lopen` is a location list command and `:argdo` is an arglist command.',
        'Position on line 4 (`:lopen`) and `dd`, then find `:argdo` and `dd`.',
        'Optimal: `dd` on line 4, then `jj` `dd` removes `:argdo` (6 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- Quickfix Commands Reference',
          ':copen    -- Open quickfix window',
          ':cclose   -- Close quickfix window',
          ':cnext    -- Next quickfix entry',
          ':cprev    -- Previous quickfix entry',
          ':cc 5     -- Jump to entry 5',
          ':cdo      -- Run command on each entry',
        } },
      },
      expected_keystrokes = {
        {'d'}, {'d'},
        {'j'}, {'j'},
        {'d'}, {'d'},
      },
      filetype = 'vim',
    },
  },

  keys_introduced = { ':copen', ':cclose', ':cnext', ':cprev', ':cc', ':cdo' },
  xp_base = 120,

  summary = {
    text = 'The quickfix list is your universal error and search results navigator. Open it '
      .. 'with `:copen`, step through entries with `:cnext`/`:cprev`, jump to a specific entry '
      .. 'with `:cc N`, and apply batch fixes with `:cdo`. Whether you are working through '
      .. 'compiler errors, grep results, or LSP diagnostics, the quickfix list provides a '
      .. 'consistent workflow for visiting and fixing every location.',
    key_takeaways = {
      '`:copen`/`:cclose` controls the quickfix window visibility',
      '`:cnext`/`:cprev`/`:cc N` navigates between entries',
      '`:cdo {cmd}` applies a fix to every quickfix entry — powerful for project-wide changes',
    },
    next_lesson = '7.10',
  },
}
