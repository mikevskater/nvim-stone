-- stone/data/belts/red/lesson_03.lua
-- Lesson 7.3: Splits: Horizontal & Vertical — :sp :vs Ctrl-w s Ctrl-w v

return {
  id = '7.3',
  belt = 7,
  lesson = 3,
  title = 'Splits: Horizontal & Vertical',
  belt_name = 'red',
  estimated_minutes = 7,
  concepts = { 'horizontal-split', 'vertical-split', 'split-commands', 'ctrl-w-prefix' },

  intro = {
    text = 'Splits let you view multiple buffers (or the same buffer twice) side by side. A horizontal '
      .. 'split divides the screen top/bottom with `:sp` (or `Ctrl-w s`). A vertical split divides '
      .. 'left/right with `:vs` (or `Ctrl-w v`). You can also specify a file: `:sp config.lua` opens '
      .. 'that file in a new horizontal split. The `Ctrl-w` prefix is Vim\'s "window command" key — '
      .. 'almost all window operations start with it. Splits are essential for comparing files, '
      .. 'referencing one file while editing another, or keeping a test visible while coding.',
    key_takeaways = {
      '`:sp` or `Ctrl-w s` creates a horizontal split (top/bottom)',
      '`:vs` or `Ctrl-w v` creates a vertical split (left/right)',
      '`:sp filename` and `:vs filename` open a file in the new split',
      '`Ctrl-w` is the universal prefix for all window commands',
    },
    demo = {
      description = 'Watch split commands being added to a configuration table.',
      keystrokes = { 'G', 'O', ' ', ' ', 'v', 's', ' ', '=', ' ', '"', 'V', 'e', 'r', 't', 'i', 'c', 'a', 'l', '"', ',', '<Esc>' },
      initial_content = {
        'local splits = {',
        '  sp = "Horizontal",',
        '}',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'This reference table has the split types swapped. `:sp` should be "Horizontal" '
        .. 'and `:vs` should be "Vertical". Swap the description strings to fix them.',
      initial_content = {
        'local split_types = {',
        '  [":sp"] = "Vertical",',
        '  [":vs"] = "Horizontal",',
        '}',
      },
      initial_cursor = { 2, 11 },
      par = 27,
      hints = {
        'You need to change "Vertical" to "Horizontal" on line 2, and vice versa on line 3.',
        'Use `ci"` to change inside quotes: on line 2 type `Horizontal`, then move to line 3 and change to `Vertical`.',
        'Optimal: `ci"` `Horizontal` `<Esc>` `j` `ci"` `Vertical` `<Esc>` (27 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local split_types = {',
          '  [":sp"] = "Horizontal",',
          '  [":vs"] = "Vertical",',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'i'}, {'shift', "'"},
        {'shift', 'h'}, {'o'}, {'r'}, {'i'}, {'z'}, {'o'}, {'n'}, {'t'}, {'a'}, {'l'},
        {'escape'},
        {'j'},
        {'c'}, {'i'}, {'shift', "'"},
        {'shift', 'v'}, {'e'}, {'r'}, {'t'}, {'i'}, {'c'}, {'a'}, {'l'},
        {'escape'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'This reference has the `Ctrl-w` shortcut letters wrong. Line 4 says `Ctrl-w v` '
        .. 'for horizontal split (should be `s`) and line 5 says `Ctrl-w s` for vertical split '
        .. '(should be `v`). Fix the single letter on each line.',
      initial_content = {
        '# Window Split Reference',
        ':sp         Horizontal split',
        ':vs         Vertical split',
        'Ctrl-w v   Horizontal split',
        'Ctrl-w s   Vertical split',
      },
      initial_cursor = { 4, 7 },
      par = 5,
      hints = {
        '`Ctrl-w s` is for horizontal split and `Ctrl-w v` is for vertical split.',
        'The letters on lines 4 and 5 are swapped. Replace each with `r`.',
        'Optimal: `rs` `j` `rv` (5 keystrokes: r,s,j,r,v)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '# Window Split Reference',
          ':sp         Horizontal split',
          ':vs         Vertical split',
          'Ctrl-w s   Horizontal split',
          'Ctrl-w v   Vertical split',
        } },
      },
      expected_keystrokes = {
        {'r'}, {'s'},
        {'j'},
        {'r'}, {'v'},
      },
      filetype = 'markdown',
    },
    {
      instruction = 'Complete this Neovim Lua config by replacing each `TODO` with the correct '
        .. 'split command. Read the comments for what each keymap should do.',
      initial_content = {
        'local map = vim.keymap.set',
        '',
        '-- Split window horizontally',
        'map("n", "<leader>sh", "<cmd>TODO<cr>")',
        '',
        '-- Split window vertically',
        'map("n", "<leader>sv", "<cmd>TODO<cr>")',
      },
      initial_cursor = { 4, 0 },
      par = 16,
      hints = {
        'The horizontal split command is `sp` and the vertical split command is `vs`.',
        'On line 4, change `TODO` to `sp`. On line 7, change `TODO` to `vs`.',
        'Optimal: `fT` `cw` `sp` `<Esc>` on line 4, then `3j` `fT` `cw` `vs` `<Esc>` on line 7 (16 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local map = vim.keymap.set',
          '',
          '-- Split window horizontally',
          'map("n", "<leader>sh", "<cmd>sp<cr>")',
          '',
          '-- Split window vertically',
          'map("n", "<leader>sv", "<cmd>vs<cr>")',
        } },
      },
      expected_keystrokes = {
        {'f'}, {'shift', 't'},
        {'c'}, {'w'},
        {'s'}, {'p'},
        {'escape'},
        {'3'}, {'j'},
        {'f'}, {'shift', 't'},
        {'c'}, {'w'},
        {'v'}, {'s'},
        {'escape'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Delete the lines that show INVALID split commands. Keep only lines with real '
        .. 'Vim split commands.',
      initial_content = {
        ':sp',
        ':vs',
        ':hz',
        ':vt',
        ':sp utils.lua',
        ':vs config.lua',
        ':split-horizontal',
      },
      initial_cursor = { 3, 0 },
      par = 8,
      hints = {
        'The valid split commands are `:sp`, `:vs`, `:sp file`, and `:vs file`. The others are made up.',
        'Lines 3 (`:hz`), 4 (`:vt`), and 7 (`:split-horizontal`) are invalid.',
        'Optimal: `dd` `dd` on lines 3-4, then `2j` `dd` on the last invalid line (8 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          ':sp',
          ':vs',
          ':sp utils.lua',
          ':vs config.lua',
        } },
      },
      expected_keystrokes = {
        {'d'}, {'d'},
        {'d'}, {'d'},
        {'2'}, {'j'},
        {'d'}, {'d'},
      },
      filetype = 'vim',
    },
    {
      instruction = 'Rearrange this workflow into the correct order: first open a file, then create '
        .. 'a vertical split with a test file, then create a horizontal split with a config file. '
        .. 'Move the lines so they appear in that logical order.',
      initial_content = {
        ':vs test/server_spec.lua',
        ':sp config/database.yml',
        ':e app/server.rb',
      },
      initial_cursor = { 3, 0 },
      par = 5,
      hints = {
        'Line 3 (`:e app/server.rb`) should be first, then line 1 (`:vs ...`), then line 2 (`:sp ...`).',
        'Cut line 3 with `dd` and paste it above line 1 with `gg` `P`.',
        'Optimal: `dd` `gg` `P` (5 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          ':e app/server.rb',
          ':vs test/server_spec.lua',
          ':sp config/database.yml',
        } },
      },
      expected_keystrokes = {
        {'d'}, {'d'},
        {'g'}, {'g'},
        {'shift', 'p'},
      },
      filetype = 'vim',
    },
  },

  keys_introduced = { ':sp', ':vs', 'Ctrl-w s', 'Ctrl-w v' },
  xp_base = 120,

  summary = {
    text = 'Splits are the gateway to Vim\'s powerful window management. Horizontal splits (`:sp` or '
      .. '`Ctrl-w s`) stack windows top-to-bottom, while vertical splits (`:vs` or `Ctrl-w v`) place '
      .. 'them side by side. Both accept an optional filename to open in the new split. Remember that '
      .. '`Ctrl-w` is the universal window prefix — you will use it constantly for navigating between '
      .. 'splits, resizing them, and rearranging layouts.',
    key_takeaways = {
      '`:sp` / `Ctrl-w s` = horizontal split (top/bottom)',
      '`:vs` / `Ctrl-w v` = vertical split (left/right)',
      'Add a filename to open it directly: `:sp file` or `:vs file`',
      '`Ctrl-w` is the prefix for all window commands — more in upcoming lessons',
    },
    next_lesson = '7.4',
  },
}
