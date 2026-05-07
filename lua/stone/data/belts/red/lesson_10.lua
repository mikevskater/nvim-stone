-- stone/data/belts/red/lesson_10.lua
-- Lesson 7.10: Location List — :lopen :lnext :lprev :ldo — per-window quickfix

return {
  id = '7.10',
  belt = 7,
  lesson = 10,
  title = 'Location List',
  belt_name = 'red',
  estimated_minutes = 6,
  concepts = { 'location-list', 'lopen', 'lnext-lprev', 'ldo', 'location-vs-quickfix' },

  intro = {
    text = 'The location list is a per-window variant of the quickfix list. While the quickfix list '
      .. 'is global (shared across all windows), each window can have its own location list. This is '
      .. 'invaluable when you are working in multiple splits and want each split to track its own set '
      .. 'of results. Open the location list with `:lopen`, navigate entries with `:lnext` and `:lprev`, '
      .. 'and run a command on every entry with `:ldo`. Common use cases include per-window linting results, '
      .. 'buffer-local search hits, and language server diagnostics scoped to a single file.',
    key_takeaways = {
      '`:lopen` opens the location list window for the current window',
      '`:lnext` and `:lprev` jump forward and backward through location list entries',
      '`:ldo {cmd}` runs an Ex command on every location list entry',
      'Each window has its own independent location list (unlike the shared quickfix)',
    },
    demo = {
      description = 'Watch location list commands being added to a Vim workflow script.',
      keystrokes = { 'G', 'o', ':', 'l', 'n', 'e', 'x', 't', '<Esc>' },
      initial_content = {
        '-- Location List Workflow',
        '-- Step 1: :lopen   (open list)',
        '-- Step 2: :lnext   (go to next)',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'This reference has the wrong command on line 3. It says `:copen` (quickfix) '
        .. 'but should say `:lopen` (location list). Fix it to use the correct location list command.',
      initial_content = {
        '-- Location List Commands',
        '-- Navigate per-window results:',
        '-- :copen    Open the location list',
        '-- :lnext    Jump to next location',
        '-- :lprev    Jump to previous location',
      },
      initial_cursor = { 3, 0 },
      par = 4,
      hints = {
        'You only need to change one character: the `c` in `copen` to `l`.',
        'Find the `c` with `fc` and replace it with `rl`.',
        'Optimal: `fc` `rl` (4 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- Location List Commands',
          '-- Navigate per-window results:',
          '-- :lopen    Open the location list',
          '-- :lnext    Jump to next location',
          '-- :lprev    Jump to previous location',
        } },
      },
      expected_keystrokes = {
        {'f'}, {'c'},
        {'r'}, {'l'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Complete the Lua function by replacing each `TODO` with the correct location list '
        .. 'command. The comments tell you which command each line needs.',
      initial_content = {
        'local function location_workflow()',
        '  vim.cmd("TODO")  -- open location list',
        '  vim.cmd("TODO")  -- jump to next entry',
        '  vim.cmd("TODO")  -- jump to previous entry',
        '  vim.cmd("TODO")  -- close location list',
        'end',
      },
      initial_cursor = { 2, 11 },
      par = 40,
      hints = {
        'The commands are: `lopen`, `lnext`, `lprev`, `lclose`.',
        'Use `ci"` to change inside quotes, type the command, then `<Esc>` and `j` to next line.',
        'Optimal: `ci"` `lopen` `<Esc>` `j` `ci"` `lnext` `<Esc>` and so on (40 keystrokes total)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local function location_workflow()',
          '  vim.cmd("lopen")  -- open location list',
          '  vim.cmd("lnext")  -- jump to next entry',
          '  vim.cmd("lprev")  -- jump to previous entry',
          '  vim.cmd("lclose")  -- close location list',
          'end',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'i'}, {'shift', "'"},
        {'l'}, {'o'}, {'p'}, {'e'}, {'n'},
        {'escape'},
        {'j'},
        {'c'}, {'i'}, {'shift', "'"},
        {'l'}, {'n'}, {'e'}, {'x'}, {'t'},
        {'escape'},
        {'j'},
        {'c'}, {'i'}, {'shift', "'"},
        {'l'}, {'p'}, {'r'}, {'e'}, {'v'},
        {'escape'},
        {'j'},
        {'c'}, {'i'}, {'shift', "'"},
        {'l'}, {'c'}, {'l'}, {'o'}, {'s'}, {'e'},
        {'escape'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'This config table maps quickfix commands but should use location list equivalents. '
        .. 'Replace every quickfix command with its location list counterpart: '
        .. '`cnext` -> `lnext`, `cprev` -> `lprev`, `copen` -> `lopen`, `cdo` -> `ldo`.',
      initial_content = {
        'local keymaps = {',
        '  ["]l"] = "cnext",',
        '  ["[l"] = "cprev",',
        '  ["<leader>lo"] = "copen",',
        '  ["<leader>ld"] = "cdo",',
        '}',
      },
      initial_cursor = { 2, 0 },
      par = 15,
      hints = {
        'Each command just needs its `c` changed to `l` — a single character fix.',
        'Use `fc` to find the `c` in the command, then `rl` to replace it.',
        'Optimal: `fc` `rl` on line 2, then `j` `rl` (cols align for lines 2-3), `j` `fc` `rl` (line 4), `j` `rl` (line 5)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local keymaps = {',
          '  ["]l"] = "lnext",',
          '  ["[l"] = "lprev",',
          '  ["<leader>lo"] = "lopen",',
          '  ["<leader>ld"] = "ldo",',
          '}',
        } },
      },
      expected_keystrokes = {
        {'f'}, {'c'},
        {'r'}, {'l'},
        {'j'},
        {'r'}, {'l'},
        {'j'},
        {'f'}, {'c'},
        {'r'}, {'l'},
        {'j'},
        {'r'}, {'l'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Add the missing `:ldo` documentation line. After line 4, add a new line: '
        .. '`-- :ldo {cmd}   Run command on every location entry`.',
      initial_content = {
        '-- Location List Quick Reference',
        '-- :lopen       Open location list window',
        '-- :lnext       Next location entry',
        '-- :lprev       Previous location entry',
        '-- :lclose      Close location list window',
      },
      initial_cursor = { 4, 0 },
      par = 50,
      hints = {
        'Use `o` to open a new line below line 4 and type the `:ldo` documentation.',
        'Press `o` then type `-- :ldo {cmd}   Run command on every location entry`.',
        'Optimal: `o` then type the full text, then `<Esc>`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- Location List Quick Reference',
          '-- :lopen       Open location list window',
          '-- :lnext       Next location entry',
          '-- :lprev       Previous location entry',
          '-- :ldo {cmd}   Run command on every location entry',
          '-- :lclose      Close location list window',
        } },
      },
      expected_keystrokes = {
        {'o'},
        {'-'}, {'-'}, {'space'},
        {'shift', ';'}, {'l'}, {'d'}, {'o'},
        {'space'},
        {'shift', '['}, {'c'}, {'m'}, {'d'}, {'shift', ']'},
        {'space'}, {'space'}, {'space'},
        {'shift', 'r'}, {'u'}, {'n'},
        {'space'},
        {'c'}, {'o'}, {'m'}, {'m'}, {'a'}, {'n'}, {'d'},
        {'space'},
        {'o'}, {'n'},
        {'space'},
        {'e'}, {'v'}, {'e'}, {'r'}, {'y'},
        {'space'},
        {'l'}, {'o'}, {'c'}, {'a'}, {'t'}, {'i'}, {'o'}, {'n'},
        {'space'},
        {'e'}, {'n'}, {'t'}, {'r'}, {'y'},
        {'escape'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'This comparison table has errors. Fix the "Scope" column for location list commands: '
        .. 'change `global` to `per-window` on lines 4, 5, and 6.',
      initial_content = {
        '-- Command    | Quickfix | Location | Scope',
        '-- :copen     | yes      | --       | global',
        '-- :cnext     | yes      | --       | global',
        '-- :lopen     | --       | yes      | global',
        '-- :lnext     | --       | yes      | global',
        '-- :lprev     | --       | yes      | global',
      },
      initial_cursor = { 4, 0 },
      par = 21,
      hints = {
        'Lines 4, 5, and 6 all say `global` but should say `per-window`.',
        'Use `$` to go to end of line, then `ciw` to change the last word. Use `.` to repeat.',
        'Optimal: `$` `ciw` `per-window` `<Esc>` on line 4, then `j$` `.` on lines 5-6 (21 keystrokes with `.` repeat)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- Command    | Quickfix | Location | Scope',
          '-- :copen     | yes      | --       | global',
          '-- :cnext     | yes      | --       | global',
          '-- :lopen     | --       | yes      | per-window',
          '-- :lnext     | --       | yes      | per-window',
          '-- :lprev     | --       | yes      | per-window',
        } },
      },
      expected_keystrokes = {
        {'shift', '4'},
        {'c'}, {'i'}, {'w'},
        {'p'}, {'e'}, {'r'}, {'-'}, {'w'}, {'i'}, {'n'}, {'d'}, {'o'}, {'w'},
        {'escape'},
        {'j'}, {'shift', '4'},
        {'.'},
        {'j'}, {'shift', '4'},
        {'.'},
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { ':lopen', ':lnext', ':lprev', ':ldo', ':lclose' },
  xp_base = 120,

  summary = {
    text = 'The location list gives each window its own independent list of positions — perfect for '
      .. 'per-file diagnostics, buffer-local search results, or scoped linting output. Use `:lopen` to '
      .. 'view it, `:lnext` and `:lprev` to step through entries, and `:ldo` to batch-apply a command. '
      .. 'Understanding the distinction between quickfix (global) and location list (per-window) lets you '
      .. 'manage multiple streams of results across splits without them interfering with each other.',
    key_takeaways = {
      '`:lopen` opens a per-window location list, independent of the quickfix list',
      '`:lnext`/`:lprev` navigate entries just like `:cnext`/`:cprev` for quickfix',
      '`:ldo` applies a command to every entry — great for batch fixes',
      'Location lists are window-local; quickfix is global across the session',
    },
    next_lesson = '7.11',
  },
}
