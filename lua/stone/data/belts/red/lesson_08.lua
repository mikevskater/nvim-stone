-- stone/data/belts/red/lesson_08.lua
-- Lesson 7.8: Argument List — :args :argadd :argdo :next :prev :first :last

return {
  id = '7.8',
  belt = 7,
  lesson = 8,
  title = 'Argument List',
  belt_name = 'red',
  estimated_minutes = 6,
  concepts = { 'argument-list', 'args-command', 'argdo', 'arg-navigation', 'batch-operations' },

  intro = {
    text = 'The argument list (arglist) is one of Vim\'s most powerful batch-editing features. '
      .. 'It holds a list of files you want to work through sequentially. Use `:args` to view '
      .. 'the current list, `:argadd` to add files, and `:next`/`:prev`/`:first`/`:last` to '
      .. 'navigate between them. The real power comes from `:argdo`, which executes a command '
      .. 'across every file in the list — for example, `:argdo %s/old/new/g | update` applies '
      .. 'a substitution to all files at once. Think of the arglist as your batch-processing '
      .. 'queue: load it up, then run operations across the whole set.',
    key_takeaways = {
      '`:args` displays the current argument list',
      '`:argadd file` adds a file to the argument list',
      '`:next` and `:prev` move forward and backward through the list',
      '`:first` and `:last` jump to the beginning and end of the list',
      '`:argdo {cmd}` runs a command on every file in the argument list',
    },
    demo = {
      description = 'Watch how arglist commands are used to set up a batch editing workflow.',
      keystrokes = { 'c', 'w', ':args', '<Esc>', 'c', 'w', ':next', '<Esc>' },
      initial_content = {
        '-- Argument list workflow:',
        ':args          View the current list',
        ':argadd *.lua  Add all Lua files',
        ':argdo %s/v1/v2/g | update',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'This batch workflow script uses placeholder commands. Replace each TODO '
        .. 'with the correct arglist command: `:args`, `:argadd`, `:next`, `:argdo`.',
      initial_content = {
        '# Batch Rename Workflow',
        '1. TODO *.lua              -- Add Lua files to arglist',
        '2. TODO                    -- View the argument list',
        '3. TODO %s/Logger/Log/g   -- Apply rename across all files',
        '4. TODO                    -- Move to next file to verify',
      },
      initial_cursor = { 2, 0 },
      par = 44,
      hints = {
        'Match each description to its command: add files, view list, batch command, navigate.',
        '`:argadd` adds files, `:args` views, `:argdo` runs batch, `:next` navigates.',
        'Use `/TODO<cr>` to find the first one, then `cw` to replace. Use `n` to jump to the next TODO.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '# Batch Rename Workflow',
          '1. :argadd *.lua              -- Add Lua files to arglist',
          '2. :args                    -- View the argument list',
          '3. :argdo %s/Logger/Log/g   -- Apply rename across all files',
          '4. :next                    -- Move to next file to verify',
        } },
      },
      expected_keystrokes = {
        {'/'},
        {'shift', 't'}, {'shift', 'o'}, {'shift', 'd'}, {'shift', 'o'},
        {'enter'},
        {'c'}, {'w'}, {'shift', ';'}, {'a'}, {'r'}, {'g'}, {'a'}, {'d'}, {'d'}, {'escape'},
        {'n'},
        {'c'}, {'w'}, {'shift', ';'}, {'a'}, {'r'}, {'g'}, {'s'}, {'escape'},
        {'n'},
        {'c'}, {'w'}, {'shift', ';'}, {'a'}, {'r'}, {'g'}, {'d'}, {'o'}, {'escape'},
        {'n'},
        {'c'}, {'w'}, {'shift', ';'}, {'n'}, {'e'}, {'x'}, {'t'}, {'escape'},
      },
      filetype = 'markdown',
    },
    {
      instruction = 'Fix the navigation commands in this reference. Replace `:forward` with '
        .. '`:next`, `:back` with `:prev`, `:begin` with `:first`, and `:end` with `:last`.',
      initial_content = {
        '-- Arglist Navigation Commands',
        'go_forward  = ":forward"  -- Next file in arglist',
        'go_back     = ":back"     -- Previous file in arglist',
        'go_begin    = ":begin"    -- First file in arglist',
        'go_end      = ":end"      -- Last file in arglist',
      },
      initial_cursor = { 2, 0 },
      par = 40,
      hints = {
        'The Vim arglist navigation commands are `:next`, `:prev`, `:first`, `:last`.',
        'Use `ci"` to change the text inside quotes on each line.',
        'Optimal: `ci"` type `:next` `<Esc>` on line 2, then `j` `ci"` for each subsequent line.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- Arglist Navigation Commands',
          'go_forward  = ":next"  -- Next file in arglist',
          'go_back     = ":prev"     -- Previous file in arglist',
          'go_begin    = ":first"    -- First file in arglist',
          'go_end      = ":last"      -- Last file in arglist',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'i'}, {'shift', "'"},
        {'shift', ';'}, {'n'}, {'e'}, {'x'}, {'t'},
        {'escape'},
        {'j'},
        {'c'}, {'i'}, {'shift', "'"},
        {'shift', ';'}, {'p'}, {'r'}, {'e'}, {'v'},
        {'escape'},
        {'j'},
        {'c'}, {'i'}, {'shift', "'"},
        {'shift', ';'}, {'f'}, {'i'}, {'r'}, {'s'}, {'t'},
        {'escape'},
        {'j'},
        {'c'}, {'i'}, {'shift', "'"},
        {'shift', ';'}, {'l'}, {'a'}, {'s'}, {'t'},
        {'escape'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Complete this shell-like build script by filling in the arglist commands. '
        .. 'The comments describe what each step should do. Replace each `???` placeholder.',
      initial_content = {
        '-- Step 1: Set arglist to all config files',
        'vim.cmd("??? config/*.lua")',
        '-- Step 2: Run substitution on all files in arglist',
        'vim.cmd("??? %s/debug/release/g | update")',
        '-- Step 3: Jump to first file to review',
        'vim.cmd("???")',
      },
      initial_cursor = { 2, 0 },
      par = 30,
      hints = {
        'Step 1 needs to set the arglist, Step 2 runs a batch command, Step 3 jumps to start.',
        '`:args` sets the list, `:argdo` runs batch, `:first` jumps to the beginning.',
        'Use `/???<cr>` to find each placeholder, then `3s` to delete `???` and type the replacement.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- Step 1: Set arglist to all config files',
          'vim.cmd("args config/*.lua")',
          '-- Step 2: Run substitution on all files in arglist',
          'vim.cmd("argdo %s/debug/release/g | update")',
          '-- Step 3: Jump to first file to review',
          'vim.cmd("first")',
        } },
      },
      expected_keystrokes = {
        {'/'},
        {'shift', '/'}, {'shift', '/'}, {'shift', '/'},
        {'enter'},
        {'3'}, {'s'}, {'a'}, {'r'}, {'g'}, {'s'}, {'escape'},
        {'n'},
        {'3'}, {'s'}, {'a'}, {'r'}, {'g'}, {'d'}, {'o'}, {'escape'},
        {'n'},
        {'3'}, {'s'}, {'f'}, {'i'}, {'r'}, {'s'}, {'t'}, {'escape'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'This arglist reference has two commands that do NOT belong to the argument '
        .. 'list system. Delete the lines containing `:bnext` and `:copen` — those are buffer '
        .. 'and quickfix commands, not arglist commands.',
      initial_content = {
        '-- Argument List Commands',
        ':args      -- Show argument list',
        ':argadd    -- Add to argument list',
        ':bnext     -- Next buffer (NOT arglist)',
        ':next      -- Next file in arglist',
        ':prev      -- Previous file in arglist',
        ':copen     -- Open quickfix (NOT arglist)',
        ':argdo     -- Run command on all args',
      },
      initial_cursor = { 4, 0 },
      par = 6,
      hints = {
        '`:bnext` is a buffer command and `:copen` is a quickfix command.',
        'Go to line 4 and `dd`, then find `:copen` and `dd` again.',
        'Optimal: `dd` on line 4, then `jj` `dd` to remove `:copen` (6 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- Argument List Commands',
          ':args      -- Show argument list',
          ':argadd    -- Add to argument list',
          ':next      -- Next file in arglist',
          ':prev      -- Previous file in arglist',
          ':argdo     -- Run command on all args',
        } },
      },
      expected_keystrokes = {
        {'d'}, {'d'},
        {'j'}, {'j'},
        {'d'}, {'d'},
      },
      filetype = 'vim',
    },
    {
      instruction = 'Reorder these workflow steps so they follow the correct arglist sequence: '
        .. '1) set the arglist, 2) review the list, 3) run batch substitution, '
        .. '4) jump to first file to verify. Use `dd` and `p`/`P` to move lines.',
      initial_content = {
        '# Arglist Batch Edit Workflow',
        ':argdo %s/TODO/DONE/g | update',
        ':first',
        ':args *.lua',
        ':args',
      },
      initial_cursor = { 2, 0 },
      par = 10,
      hints = {
        'The correct order is: `:args *.lua`, `:args`, `:argdo ...`, `:first`.',
        'Move the top two lines to the bottom: `dd` `Gp` twice sends `:argdo` and `:first` to the end.',
        'Optimal: `dd` `Gp` to move `:argdo` to end, then `3k` `dd` `Gp` to move `:first` to end (10 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '# Arglist Batch Edit Workflow',
          ':args *.lua',
          ':args',
          ':argdo %s/TODO/DONE/g | update',
          ':first',
        } },
      },
      expected_keystrokes = {
        {'d'}, {'d'},
        {'shift', 'g'}, {'p'},
        {'3'}, {'k'},
        {'d'}, {'d'},
        {'shift', 'g'}, {'p'},
      },
      filetype = 'markdown',
    },
  },

  keys_introduced = { ':args', ':argadd', ':argdo', ':next', ':prev', ':first', ':last' },
  xp_base = 120,

  summary = {
    text = 'The argument list is your batch-processing tool in Vim. Load files with `:args` '
      .. 'or `:argadd`, navigate with `:next`/`:prev`/`:first`/`:last`, and apply changes '
      .. 'across all files with `:argdo`. This pattern — load a set, run a command on all '
      .. 'of them — is one of the most efficient ways to make project-wide edits without '
      .. 'leaving Vim.',
    key_takeaways = {
      '`:args` sets or views the file list, `:argadd` appends to it',
      '`:next`/`:prev`/`:first`/`:last` navigate the list sequentially',
      '`:argdo {cmd}` applies a command to every file — the batch-edit superpower',
    },
    next_lesson = '7.9',
  },
}
