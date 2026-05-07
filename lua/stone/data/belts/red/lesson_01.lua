-- stone/data/belts/red/lesson_01.lua
-- Lesson 7.1: Buffers Explained — :e :ls :b :bn :bp :bd :buffers

return {
  id = '7.1',
  belt = 7,
  lesson = 1,
  title = 'Buffers Explained',
  belt_name = 'red',
  estimated_minutes = 7,
  concepts = { 'buffer-list', 'buffer-open', 'buffer-navigate', 'buffer-delete', 'buffer-switch' },

  intro = {
    text = 'In Vim, a buffer is an in-memory copy of a file. When you open a file with `:e filename`, '
      .. 'Vim creates a buffer for it. You can have many buffers open at once — they exist even when '
      .. 'not visible on screen. Use `:ls` or `:buffers` to see all open buffers. Navigate between them '
      .. 'with `:bn` (next), `:bp` (previous), or `:b name` to jump to a specific buffer by partial name. '
      .. 'Close a buffer with `:bd` (buffer delete). Mastering buffers lets you work with many files '
      .. 'efficiently without cluttering your screen with windows.',
    key_takeaways = {
      '`:e filename` opens a file into a new buffer',
      '`:ls` or `:buffers` lists all open buffers with their numbers',
      '`:bn` and `:bp` cycle forward and backward through the buffer list',
      '`:b name` jumps to a buffer matching `name` (partial match works)',
      '`:bd` closes the current buffer without quitting Vim',
    },
    demo = {
      description = 'Watch buffer commands being typed into a Vim configuration reference.',
      keystrokes = { 'G', 'o', ':', 'b', 'n', '<Esc>' },
      initial_content = {
        '-- Buffer Commands Quick Reference',
        '-- :e file    Open file in new buffer',
        '-- :ls        List all buffers',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'This reference file has an incorrect command on line 3. The comment says '
        .. '"List all buffers" but shows `:files` instead of `:ls`. Fix it by changing `files` to `ls`.',
      initial_content = {
        '-- Vim Buffer Commands',
        '-- :e filename  Open a file into a buffer',
        '-- :files       List all buffers',
        '-- :bn          Next buffer',
        '-- :bp          Previous buffer',
      },
      initial_cursor = { 3, 4 },
      par = 6,
      hints = {
        'You need to change the word `files` to `ls` on line 3.',
        'Use `ciw` to change the word under the cursor, then type `ls`.',
        'Optimal: `ciw` `ls` `<Esc>` (6 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- Vim Buffer Commands',
          '-- :e filename  Open a file into a buffer',
          '-- :ls       List all buffers',
          '-- :bn          Next buffer',
          '-- :bp          Previous buffer',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'i'}, {'w'},
        {'l'}, {'s'},
        {'escape'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'This Lua table has typos on lines 4 and 5: `:bnn` should be `:bn` and '
        .. '`:bpp` should be `:bp`. Remove the extra letter from each line.',
      initial_content = {
        'local cmds = {',
        '  open = ":e",',
        '  list = ":ls",',
        '  next = ":bnn",',
        '  prev = ":bpp",',
        '  close = ":bd",',
        '}',
      },
      initial_cursor = { 4, 13 },
      par = 3,
      hints = {
        'Each line has one extra character at the end of the command string.',
        'Use `x` to delete the character under the cursor, then move to line 5 and repeat.',
        'Optimal: `x` `j` `x` (3 keystrokes — the columns align perfectly)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local cmds = {',
          '  open = ":e",',
          '  list = ":ls",',
          '  next = ":bn",',
          '  prev = ":bp",',
          '  close = ":bd",',
          '}',
        } },
      },
      expected_keystrokes = {
        {'x'},
        {'j'},
        {'x'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Lines 3 and 4 have their descriptions swapped. `:bn` should say "Next buffer" and '
        .. '`:bp` should say "Previous buffer". Swap the two lines to fix the ordering.',
      initial_content = {
        'local buffer_commands = {',
        '  e  = "Open file",',
        '  bp = "Previous buffer",',
        '  bn = "Next buffer",',
        '  bd = "Delete buffer",',
        '}',
      },
      initial_cursor = { 3, 0 },
      par = 3,
      hints = {
        'The lines are in the wrong order — `:bn` (next) should come before `:bp` (previous).',
        'Use `dd` to cut the current line, then `p` to paste it below.',
        'Optimal: `dd` `p` (3 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local buffer_commands = {',
          '  e  = "Open file",',
          '  bn = "Next buffer",',
          '  bp = "Previous buffer",',
          '  bd = "Delete buffer",',
          '}',
        } },
      },
      expected_keystrokes = {
        {'d'}, {'d'},
        {'p'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Delete the two lines that are NOT valid Vim buffer commands. The valid commands '
        .. 'are `:e`, `:ls`, `:bn`, `:bp`, `:bd`, and `:buffers`. Remove the invalid ones.',
      initial_content = {
        ':e app.lua',
        ':ls',
        ':open server.py',
        ':bn',
        ':bp',
        ':remove',
        ':bd 3',
      },
      initial_cursor = { 3, 0 },
      par = 6,
      hints = {
        'Look for commands that are not real Vim buffer commands. `:open` and `:remove` are not valid.',
        'Line 3 (`:open server.py`) and line 6 (`:remove`) should be deleted.',
        'Optimal: `dd` on line 3, then `2j` to reach `:remove` (now line 5), then `dd` (6 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          ':e app.lua',
          ':ls',
          ':bn',
          ':bp',
          ':bd 3',
        } },
      },
      expected_keystrokes = {
        {'d'}, {'d'},
        {'2'}, {'j'},
        {'d'}, {'d'},
      },
      filetype = 'vim',
    },
    {
      instruction = 'Complete the Lua function below by replacing each `TODO` with the correct '
        .. 'Ex command string. Use the buffer commands you have learned: `:e`, `:ls`, `:bd`.',
      initial_content = {
        'local function buffer_workflow()',
        '  vim.cmd("TODO")  -- open config.lua',
        '  vim.cmd("TODO")  -- list all buffers',
        '  vim.cmd("TODO")  -- close current buffer',
        'end',
      },
      initial_cursor = { 2, 11 },
      par = 30,
      hints = {
        'Replace each `TODO` with the correct command: `e config.lua`, `ls`, `bd`.',
        'Use `ci"` to change inside quotes, type the command, then move to the next line.',
        'Line 2: `ci"` type `e config.lua` `<Esc>`, line 3: `ci"` type `ls` `<Esc>`, line 4: `ci"` type `bd` `<Esc>`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local function buffer_workflow()',
          '  vim.cmd("e config.lua")  -- open config.lua',
          '  vim.cmd("ls")  -- list all buffers',
          '  vim.cmd("bd")  -- close current buffer',
          'end',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'i'}, {'shift', "'"},
        {'e'}, {'space'},
        {'c'}, {'o'}, {'n'}, {'f'}, {'i'}, {'g'},
        {'.'},
        {'l'}, {'u'}, {'a'},
        {'escape'},
        {'j'},
        {'c'}, {'i'}, {'shift', "'"},
        {'l'}, {'s'},
        {'escape'},
        {'j'},
        {'c'}, {'i'}, {'shift', "'"},
        {'b'}, {'d'},
        {'escape'},
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { ':e', ':ls', ':b', ':bn', ':bp', ':bd', ':buffers' },
  xp_base = 120,

  summary = {
    text = 'Buffers are the core unit of file editing in Vim. Every open file lives in a buffer, and you '
      .. 'can have dozens open without any visible windows for them. Use `:ls` to see what is open, `:bn` '
      .. 'and `:bp` to cycle through them, `:b name` to jump by name, and `:bd` to close one. Thinking '
      .. 'in buffers rather than windows is a key step toward efficient Vim usage.',
    key_takeaways = {
      '`:e filename` opens a file — the buffer exists even when not displayed',
      '`:ls` shows all buffers with numbers, flags, and filenames',
      '`:bn`/`:bp` cycle through buffers; `:b partial_name` jumps directly',
      '`:bd` removes a buffer from the list without quitting Vim',
    },
    next_lesson = '7.2',
  },
}
