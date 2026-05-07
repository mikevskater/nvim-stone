-- stone/data/belts/red/lesson_05.lua
-- Lesson 7.5: Window Sizing & Layout — Ctrl-w =/_/|/+/-/</>, :resize

return {
  id = '7.5',
  belt = 7,
  lesson = 5,
  title = 'Window Sizing & Layout',
  belt_name = 'red',
  estimated_minutes = 7,
  concepts = { 'window-equalize', 'window-maximize', 'window-resize-relative', 'window-resize-command' },

  intro = {
    text = 'Once you have multiple windows open, controlling their sizes is crucial for '
      .. 'productivity. `Ctrl-w =` equalizes all windows to the same size — great for resetting '
      .. 'after resizing. `Ctrl-w _` maximizes the current window vertically (height), while '
      .. '`Ctrl-w |` maximizes it horizontally (width). For incremental adjustments, `Ctrl-w +` '
      .. 'and `Ctrl-w -` increase or decrease height by one line, and `Ctrl-w >` and `Ctrl-w <` '
      .. 'adjust width by one column. You can also use `:resize N` and `:vertical resize N` for '
      .. 'precise sizing. Prefix any of the incremental commands with a count for larger changes, '
      .. 'e.g., `5 Ctrl-w +` increases height by 5 lines.',
    key_takeaways = {
      '`Ctrl-w =` makes all windows equal size',
      '`Ctrl-w _` maximizes height; `Ctrl-w |` maximizes width',
      '`Ctrl-w +/-` adjusts height; `Ctrl-w </> ` adjusts width',
      '`:resize N` and `:vertical resize N` set exact dimensions',
    },
    demo = {
      description = 'Demonstrate equalizing windows, then maximizing height, then adjusting size.',
      keystrokes = { '<C-w>', '=', '<C-w>', '_', '<C-w>', '+', '<C-w>', '+', '<C-w>', '>' },
      initial_content = {
        '-- top window: main.lua',
        'local config = require("config")',
        'local server = require("server")',
        'config.load()',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'This keymap config has incorrect resize commands. Fix each mapping so it '
        .. 'matches the comment. Replace `<C-w>_` on line 2 with `<C-w>=` (equalize, not maximize).',
      initial_content = {
        '-- Window sizing keymaps',
        'vim.keymap.set("n", "<leader>=", "<C-w>_")  -- equalize all windows',
        'vim.keymap.set("n", "<leader>m", "<C-w>=")  -- maximize current height',
        'vim.keymap.set("n", "<leader>|", "<C-w>+")  -- maximize current width',
      },
      initial_cursor = { 2, 38 },
      par = 10,
      hints = {
        'Line 2 says "equalize" but has `_`. Line 3 says "maximize height" but has `=`. Line 4 says "maximize width" but has `+`.',
        'The cursor is on the wrong character. Use `r` to replace it with the correct one.',
        'Optimal: `r=` on line 2, then `j` `r_` on line 3, then `j` `r|` on line 4 (10 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- Window sizing keymaps',
          'vim.keymap.set("n", "<leader>=", "<C-w>=")  -- equalize all windows',
          'vim.keymap.set("n", "<leader>m", "<C-w>_")  -- maximize current height',
          'vim.keymap.set("n", "<leader>|", "<C-w>|")  -- maximize current width',
        } },
      },
      expected_keystrokes = {
        {'r'}, {'='},
        {'j'},
        {'r'}, {'shift', '-'},
        {'j'},
        {'r'}, {'shift', '\\'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Complete the missing commands in this cheatsheet. Replace each `???` with '
        .. 'the correct single character for the Ctrl-w sizing command described.',
      initial_content = {
        '# Window Sizing Quick Reference',
        '',
        '<C-w>???  equalize all window sizes',
        '<C-w>???  maximize current window height',
        '<C-w>???  maximize current window width',
        '<C-w>???  increase height by 1 line',
        '<C-w>???  decrease height by 1 line',
      },
      initial_cursor = { 3, 5 },
      par = 25,
      hints = {
        'The five sizing characters are: = (equalize), _ (max height), | (max width), + (taller), - (shorter).',
        'Position on each `???` and use `3s` to delete all three and enter insert mode.',
        'Optimal: `3s` + char + `<Esc>` on each line, `j` between lines (25 keystrokes total)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '# Window Sizing Quick Reference',
          '',
          '<C-w>=  equalize all window sizes',
          '<C-w>_  maximize current window height',
          '<C-w>|  maximize current window width',
          '<C-w>+  increase height by 1 line',
          '<C-w>-  decrease height by 1 line',
        } },
      },
      expected_keystrokes = {
        {'3'}, {'s'}, {'='}, {'escape'},
        {'j'}, {'3'}, {'s'}, {'shift', '-'}, {'escape'},
        {'j'}, {'3'}, {'s'}, {'shift', '\\'}, {'escape'},
        {'j'}, {'3'}, {'s'}, {'shift', '='}, {'escape'},
        {'j'}, {'3'}, {'s'}, {'-'}, {'escape'},
      },
      filetype = 'markdown',
    },
    {
      instruction = 'This Lua table maps actions to commands, but height and width commands are '
        .. 'swapped. The `taller` entry has `<C-w>>` (which adjusts width), and `wider` has '
        .. '`<C-w>+` (which adjusts height). Fix them by swapping the command characters.',
      initial_content = {
        'local sizing = {',
        '  taller  = "<C-w>>",  -- should increase height',
        '  shorter = "<C-w>-",  -- decrease height (correct)',
        '  wider   = "<C-w>+",  -- should increase width',
        '  thinner = "<C-w><",  -- decrease width (correct)',
        '}',
      },
      initial_cursor = { 2, 18 },
      par = 6,
      hints = {
        'Line 2 needs `+` instead of `>`. Line 4 needs `>` instead of `+`.',
        'The cursor is on the command character. Use `r` to replace it.',
        'Optimal: `r+` on line 2, `jj` to line 4, `r>` (6 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local sizing = {',
          '  taller  = "<C-w>+",  -- should increase height',
          '  shorter = "<C-w>-",  -- decrease height (correct)',
          '  wider   = "<C-w>>",  -- should increase width',
          '  thinner = "<C-w><",  -- decrease width (correct)',
          '}',
        } },
      },
      expected_keystrokes = {
        {'r'}, {'shift', '='},
        {'j'}, {'j'},
        {'r'}, {'shift', '.'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Delete the two lines that contain INVALID window sizing commands. '
        .. 'Valid sizing characters after `<C-w>` are: `=`, `_`, `|`, `+`, `-`, `<`, `>`.',
      initial_content = {
        '-- Window sizing commands',
        '<C-w>=  -- equalize',
        '<C-w>_  -- max height',
        '<C-w>*  -- INVALID',
        '<C-w>|  -- max width',
        '<C-w>+  -- taller',
        '<C-w>^  -- INVALID',
        '<C-w>-  -- shorter',
      },
      initial_cursor = { 1, 0 },
      par = 8,
      hints = {
        'Scan for characters that are not in the valid set: =, _, |, +, -, <, >.',
        'Line 4 has `*` and line 7 has `^` — both are invalid.',
        'Optimal: `3j` `dd` to delete line 4, then `2j` `dd` to delete `^` line (8 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- Window sizing commands',
          '<C-w>=  -- equalize',
          '<C-w>_  -- max height',
          '<C-w>|  -- max width',
          '<C-w>+  -- taller',
          '<C-w>-  -- shorter',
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
      instruction = 'Add the missing `:resize` and `:vertical resize` commands to this config. '
        .. 'Replace `FIXME1` with `:resize 30` and `FIXME2` with `:vertical resize 80`.',
      initial_content = {
        '-- Precise window sizing with ex commands',
        'local commands = {',
        '  set_height = "FIXME1",     -- set height to exactly 30 lines',
        '  set_width  = "FIXME2",  -- set width to exactly 80 columns',
        '}',
      },
      initial_cursor = { 3, 17 },
      par = 38,
      hints = {
        '`:resize N` sets the window height. `:vertical resize N` sets the width.',
        'Position on `FIXME1` and change it to `:resize 30`. Then change `FIXME2` to `:vertical resize 80`.',
        'Optimal: `ci"` type `:resize 30` `<Esc>`, then `j` `ci"` type `:vertical resize 80` `<Esc>` (38 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- Precise window sizing with ex commands',
          'local commands = {',
          '  set_height = ":resize 30",     -- set height to exactly 30 lines',
          '  set_width  = ":vertical resize 80",  -- set width to exactly 80 columns',
          '}',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'i'}, {'shift', "'"},
        {'shift', ';'}, {'r'}, {'e'}, {'s'}, {'i'}, {'z'}, {'e'}, {'space'}, {'3'}, {'0'},
        {'escape'},
        {'j'},
        {'c'}, {'i'}, {'shift', "'"},
        {'shift', ';'}, {'v'}, {'e'}, {'r'}, {'t'}, {'i'}, {'c'}, {'a'}, {'l'},
        {'space'}, {'r'}, {'e'}, {'s'}, {'i'}, {'z'}, {'e'}, {'space'}, {'8'}, {'0'},
        {'escape'},
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { '<C-w>=', '<C-w>_', '<C-w>|', '<C-w>+', '<C-w>-', '<C-w><', '<C-w>>', ':resize' },
  xp_base = 130,

  summary = {
    text = 'Window sizing gives you full control over your workspace layout. Use `Ctrl-w =` to '
      .. 'quickly reset all windows to equal size, `Ctrl-w _` and `Ctrl-w |` to maximize a window '
      .. 'in one dimension, and the incremental `+/-/</>` commands for fine adjustments. For precise '
      .. 'control, `:resize N` and `:vertical resize N` set exact dimensions. Prefix incremental '
      .. 'commands with a count (e.g., `10 Ctrl-w +`) for faster resizing.',
    key_takeaways = {
      '`Ctrl-w =` equalizes all windows; `Ctrl-w _` and `Ctrl-w |` maximize height/width',
      '`Ctrl-w +/-` adjusts height; `Ctrl-w </>` adjusts width (prefix with count for bigger changes)',
      '`:resize N` and `:vertical resize N` set exact dimensions',
    },
    next_lesson = '7.6',
  },
}
