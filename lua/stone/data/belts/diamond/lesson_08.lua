-- stone/data/belts/diamond/lesson_08.lua
-- Lesson 11.8: Built-in Terminal

return {
  id = '11.8',
  belt = 11,
  lesson = 8,
  title = 'Built-in Terminal',
  belt_name = 'diamond',
  estimated_minutes = 8,
  concepts = { 'terminal-command', 'terminal-normal-mode', 'terminal-mappings', 'termopen' },

  intro = {
    text = 'Neovim embeds a full terminal emulator via `:terminal`. When you open a terminal buffer, '
      .. 'you are in Terminal mode where keystrokes go directly to the shell. Press `<C-\\><C-n>` to '
      .. 'escape back to Normal mode — this is the most important terminal keybinding to memorize. '
      .. 'You can create custom mappings for terminal buffers using `TermOpen` autocommands, and '
      .. '`vim.fn.termopen()` lets you spawn processes programmatically. Terminals integrate with '
      .. 'Neovim splits, tabs, and the full window management system.',
    key_takeaways = {
      '`:terminal` opens a terminal buffer in the current window',
      '`<C-\\><C-n>` exits Terminal mode and returns to Normal mode',
      '`TermOpen` autocommand fires when a terminal buffer is created',
      '`vim.fn.termopen()` spawns a process in a buffer programmatically',
      'Terminal buffers work with splits, tabs, and all window commands',
    },
    demo = {
      description = 'Watch a terminal keymap configuration being set up.',
      keystrokes = { 'o', ' ', ' ', 'v', 'i', 'm', '.', 'k', 'e', 'y', 'm', 'a', 'p' },
      initial_content = {
        'vim.api.nvim_create_autocmd("TermOpen", {',
        '  callback = function()',
        '  end,',
        '})',
      },
      initial_cursor = { 2, 0 },
    },
  },

  exercises = {
    {
      instruction = 'Create a `TermOpen` autocommand that sets two keymaps for terminal buffers: '
        .. '`<Esc>` mapped to `<C-\\><C-n>` in terminal mode, and `<C-w>` mapped to `<C-\\><C-n><C-w>` '
        .. 'for window navigation. Fill in the callback body.',
      initial_content = {
        'vim.api.nvim_create_autocmd("TermOpen", {',
        '  pattern = "*",',
        '  callback = function()',
        '    -- TODO: map <Esc> to exit terminal mode',
        '    -- TODO: map <C-w> to allow window commands from terminal',
        '  end,',
        '})',
      },
      initial_cursor = { 4, 0 },
      par = 145,
      hints = {
        'Replace the two TODO comments with `vim.keymap.set` calls using `cc` on each line.',
        'Line 4: `    vim.keymap.set("t", "<Esc>", "<C-\\\\><C-n>", { buffer = true })`',
        'Line 5: `    vim.keymap.set("t", "<C-w>", "<C-\\\\><C-n><C-w>", { buffer = true })`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'vim.api.nvim_create_autocmd("TermOpen", {',
          '  pattern = "*",',
          '  callback = function()',
          '    vim.keymap.set("t", "<Esc>", "<C-\\\\><C-n>", { buffer = true })',
          '    vim.keymap.set("t", "<C-w>", "<C-\\\\><C-n><C-w>", { buffer = true })',
          '  end,',
          '})',
        } },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Write a function that opens a terminal in a horizontal split at the bottom '
        .. 'of the screen. Use `vim.cmd.split()` and `vim.fn.termopen()` to run a shell command '
        .. 'passed as an argument.',
      initial_content = {
        'local function open_term(cmd)',
        '  -- TODO: create a bottom split',
        '  -- TODO: open terminal with the command',
        '  -- TODO: enter insert mode',
        'end',
        '',
        'open_term("python3 main.py")',
      },
      initial_cursor = { 2, 0 },
      par = 82,
      hints = {
        'Select all three TODO lines with `V2j` then `c` to change them.',
        'Type `  vim.cmd("botright split")` then `<CR>` for each subsequent line.',
        'Next: `  vim.fn.termopen(cmd)`, then: `  vim.cmd("startinsert")`, then `<Esc>`.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local function open_term(cmd)',
          '  vim.cmd("botright split")',
          '  vim.fn.termopen(cmd)',
          '  vim.cmd("startinsert")',
          'end',
          '',
          'open_term("python3 main.py")',
        } },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Configure terminal options in a `TermOpen` autocommand. Set `number` and '
        .. '`relativenumber` to false, and `signcolumn` to "no" for terminal buffers.',
      initial_content = {
        'vim.api.nvim_create_autocmd("TermOpen", {',
        '  callback = function()',
        '    vim.opt_local.number = true',
        '    vim.opt_local.relativenumber = true',
        '    vim.opt_local.signcolumn = "yes"',
        '  end,',
        '})',
      },
      initial_cursor = { 3, 27 },
      par = 28,
      hints = {
        'With cursor on `true` in line 3, use `cwfalse<Esc>` to change it.',
        'Move to line 4 with `j`, navigate to `true`, and repeat `cwfalse<Esc>`.',
        'On line 5, use `f"ci"no<Esc>` to change the contents of `"yes"` to `"no"`.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'vim.api.nvim_create_autocmd("TermOpen", {',
          '  callback = function()',
          '    vim.opt_local.number = false',
          '    vim.opt_local.relativenumber = false',
          '    vim.opt_local.signcolumn = "no"',
          '  end,',
          '})',
        } },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Create a user command `:Term` that opens a terminal in a new vertical split. '
        .. 'The command should accept an optional argument for the shell command to run.',
      initial_content = {
        'vim.api.nvim_create_user_command("Term", function(opts)',
        '  -- TODO: open vertical split',
        '  -- TODO: open terminal with args or default shell',
        'end, { nargs = "?" })',
      },
      initial_cursor = { 2, 0 },
      par = 85,
      hints = {
        'Select both TODO lines with `Vj` then `c` to change them.',
        'Line 1: `  vim.cmd("vsplit")` then `<CR>` for the next line.',
        'Line 2: `  vim.fn.termopen(opts.args ~= "" and opts.args or vim.o.shell)` then `<Esc>`.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'vim.api.nvim_create_user_command("Term", function(opts)',
          '  vim.cmd("vsplit")',
          '  vim.fn.termopen(opts.args ~= "" and opts.args or vim.o.shell)',
          'end, { nargs = "?" })',
        } },
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { '<C-\\><C-n>', ':terminal', ':Term' },
  xp_base = 120,

  summary = {
    text = 'Neovim\'s built-in terminal emulator turns any buffer into a full shell. `:terminal` '
      .. 'opens a terminal, and `<C-\\><C-n>` is the essential escape back to Normal mode. '
      .. '`TermOpen` autocommands let you configure terminal-specific settings like disabling line '
      .. 'numbers and adding custom keymaps. `vim.fn.termopen()` gives you programmatic control to '
      .. 'spawn processes in splits. Combined with user commands, you can build lightweight task '
      .. 'runners without any external plugins.',
    key_takeaways = {
      '`<C-\\><C-n>` exits terminal mode — the single most important terminal keybinding',
      '`TermOpen` autocommand configures terminal-specific buffer settings',
      '`vim.fn.termopen(cmd)` spawns a process in the current buffer',
      'User commands like `:Term` can wrap terminal creation for convenience',
    },
    next_lesson = '11.9',
  },
}
