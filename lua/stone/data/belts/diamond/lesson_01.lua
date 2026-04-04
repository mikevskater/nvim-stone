-- stone/data/belts/diamond/lesson_01.lua
-- Lesson 11.1: Lua Basics for Neovim

return {
  id = '11.1',
  belt = 11,
  lesson = 1,
  title = 'Lua Basics for Neovim',
  belt_name = 'diamond',
  estimated_minutes = 10,
  concepts = { 'vim-api', 'vim-fn', 'vim-opt', 'vim-g', 'vim-cmd' },

  intro = {
    text = 'Neovim embeds LuaJIT as a first-class scripting language. Instead of VimScript, you can '
      .. 'configure everything in Lua using a set of powerful namespaces: `vim.opt` for options, '
      .. '`vim.g` for global variables, `vim.fn` to call any VimScript function, `vim.api` for the '
      .. 'full Neovim API, and `vim.cmd` to execute Ex commands. Understanding these namespaces is '
      .. 'the foundation of a modern Neovim configuration.',
    key_takeaways = {
      '`vim.opt` sets editor options (replaces `:set`)',
      '`vim.g` reads and writes global variables (replaces `:let g:`)',
      '`vim.fn` calls any VimScript built-in or user function',
      '`vim.api` provides the full Neovim API (buffers, windows, extmarks)',
      '`vim.cmd` executes Ex commands as strings',
    },
    demo = {
      description = 'Watch how Lua configuration code is written using vim.opt and vim.g.',
      keystrokes = { 'o', 'v', 'i', 'm', '.', 'o', 'p', 't', '.', 'n', 'u', 'm', 'b', 'e', 'r', ' ', '=', ' ', 't', 'r', 'u', 'e', '<Esc>' },
      initial_content = {
        '-- init.lua',
        'vim.opt.expandtab = true',
        'vim.opt.shiftwidth = 2',
      },
      initial_cursor = { 3, 0 },
    },
  },

  exercises = {
    {
      instruction = 'Complete this Neovim configuration by setting `relativenumber` to `true` using '
        .. '`vim.opt`. Replace the placeholder comment on line 4 with the correct Lua statement.',
      initial_content = {
        '-- Neovim options configuration',
        'vim.opt.number = true',
        'vim.opt.cursorline = true',
        '-- TODO: enable relative numbers',
        'vim.opt.signcolumn = "yes"',
      },
      initial_cursor = { 4, 0 },
      par = 35,
      hints = {
        'Use `vim.opt.relativenumber = true` to enable relative line numbers.',
        'Replace the entire comment line with the new statement.',
        'Use `cc` to change the whole line, then type `vim.opt.relativenumber = true` and press `<Esc>`.',
      },
      validation = {
        {
          type = 'buffer_match',
          expected = {
            '-- Neovim options configuration',
            'vim.opt.number = true',
            'vim.opt.cursorline = true',
            'vim.opt.relativenumber = true',
            'vim.opt.signcolumn = "yes"',
          },
        },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Set the global variable `mapleader` to a space character using `vim.g`. '
        .. 'Replace the comment on line 1 with the correct statement.',
      initial_content = {
        '-- TODO: set mapleader to space',
        '',
        'vim.opt.termguicolors = true',
        'vim.opt.splitbelow = true',
        'vim.opt.splitright = true',
      },
      initial_cursor = { 1, 0 },
      par = 26,
      hints = {
        'Global variables are set with `vim.g.variablename = value`.',
        'The leader key is stored in `vim.g.mapleader`.',
        'Use `cc` to change the line, type `vim.g.mapleader = " "`, then press `<Esc>`.',
      },
      validation = {
        {
          type = 'buffer_match',
          expected = {
            'vim.g.mapleader = " "',
            '',
            'vim.opt.termguicolors = true',
            'vim.opt.splitbelow = true',
            'vim.opt.splitright = true',
          },
        },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Use `vim.fn` to call the `expand` function and `vim.cmd` to source a file. '
        .. 'Fill in lines 2 and 3 to replace the TODO comments.',
      initial_content = {
        '-- Load user configuration from a secondary file',
        '-- TODO: local config_path = vim.fn.expand("~/.config/nvim/custom.lua")',
        '-- TODO: vim.cmd("source " .. config_path)',
      },
      initial_cursor = { 2, 0 },
      par = 7,
      hints = {
        'Remove the `-- TODO: ` prefix from line 2 to uncomment the `vim.fn.expand` call.',
        'Remove the `-- TODO: ` prefix from line 3 to uncomment the `vim.cmd` call.',
        'Use `9x` to delete the 9-character prefix `-- TODO: `, then `j9x` to do the same on the next line.',
      },
      validation = {
        {
          type = 'buffer_match',
          expected = {
            '-- Load user configuration from a secondary file',
            'local config_path = vim.fn.expand("~/.config/nvim/custom.lua")',
            'vim.cmd("source " .. config_path)',
          },
        },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Write a complete option block. Replace all three TODO lines with the correct '
        .. '`vim.opt` statements: `tabstop = 4`, `softtabstop = 4`, and `shiftwidth = 4`.',
      initial_content = {
        '-- Indentation settings for Python projects',
        'vim.opt.expandtab = true',
        '-- TODO: set tabstop to 4',
        '-- TODO: set softtabstop to 4',
        '-- TODO: set shiftwidth to 4',
        'vim.opt.smartindent = true',
      },
      initial_cursor = { 3, 0 },
      par = 75,
      hints = {
        'Each line follows the pattern `vim.opt.option_name = value`.',
        'Replace line 3 with `vim.opt.tabstop = 4`, line 4 with `vim.opt.softtabstop = 4`, line 5 with `vim.opt.shiftwidth = 4`.',
        'Use `cc` on each line to change it, type the new statement, press `<Esc>`, then `j` to move to the next line.',
      },
      validation = {
        {
          type = 'buffer_match',
          expected = {
            '-- Indentation settings for Python projects',
            'vim.opt.expandtab = true',
            'vim.opt.tabstop = 4',
            'vim.opt.softtabstop = 4',
            'vim.opt.shiftwidth = 4',
            'vim.opt.smartindent = true',
          },
        },
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { 'vim.opt', 'vim.g', 'vim.fn', 'vim.api', 'vim.cmd' },
  xp_base = 130,

  summary = {
    text = 'The five core Lua namespaces — `vim.opt`, `vim.g`, `vim.fn`, `vim.api`, and `vim.cmd` '
      .. '— give you complete control over Neovim from Lua. `vim.opt` replaces `:set`, `vim.g` '
      .. 'replaces `:let g:`, `vim.fn` bridges any VimScript function, `vim.api` exposes the full '
      .. 'C API, and `vim.cmd` runs Ex commands. Mastering these is the first step to a pure-Lua '
      .. 'Neovim configuration.',
    key_takeaways = {
      '`vim.opt.option = value` replaces `:set option=value`',
      '`vim.g.variable = value` replaces `:let g:variable = value`',
      '`vim.fn.funcname(args)` calls any VimScript function from Lua',
      '`vim.cmd("command")` executes Ex commands as strings',
    },
    next_lesson = '11.2',
  },
}
