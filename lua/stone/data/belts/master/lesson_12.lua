-- stone/data/belts/master/lesson_12.lua
-- Lesson 12.12: Building Your Config

return {
  id = '12.12',
  belt = 12,
  lesson = 12,
  title = 'Building Your Config',
  belt_name = 'master',
  estimated_minutes = 14,
  concepts = { 'init-lua-structure', 'modular-config', 'lazy-nvim', 'require-pattern', 'plugin-specs', 'options-organization' },

  intro = {
    text = 'A personal Neovim configuration is a living codebase. The difference between a fragile '
      .. 'single-file config and a maintainable one comes down to structure: separating options, '
      .. 'keymaps, autocommands, and plugin specs into focused modules connected by a clean `init.lua` '
      .. 'entry point. Modern configs use lazy.nvim as the plugin manager, which expects each plugin '
      .. 'to be declared as a spec table with its dependencies, configuration, and lazy-loading '
      .. 'triggers. This lesson covers designing your `init.lua` from scratch — the require tree, '
      .. 'the plugin spec format, and the organizational patterns that keep a 50-plugin config '
      .. 'readable and fast.',
    key_takeaways = {
      '`init.lua` should be a thin entry point that requires organized submodules',
      'Separate concerns: `options.lua`, `keymaps.lua`, `autocmds.lua`, and `plugins/` directory',
      'lazy.nvim plugin specs use `{ "author/repo", opts = {}, config = fn, event = ... }` format',
      'Lazy-loading via `event`, `cmd`, `ft`, or `keys` keeps startup under 50ms',
      '`require` order matters: set options and leader key before loading plugins',
    },
    demo = {
      description = 'Watch a modular init.lua being structured with require calls for each concern.',
      keystrokes = { 'o', 'r', 'e', 'q', 'u', 'i', 'r', 'e', '(', '"', 'c', 'o', 'n', 'f',
        'i', 'g', '.', 'o', 'p', 't', 'i', 'o', 'n', 's', '"', ')', '<CR>',
        'r', 'e', 'q', 'u', 'i', 'r', 'e', '(', '"', 'c', 'o', 'n', 'f',
        'i', 'g', '.', 'k', 'e', 'y', 'm', 'a', 'p', 's', '"', ')', '<CR>',
        'r', 'e', 'q', 'u', 'i', 'r', 'e', '(', '"', 'c', 'o', 'n', 'f',
        'i', 'g', '.', 'l', 'a', 'z', 'y', '"', ')', '<Esc>' },
      initial_content = {
        '-- init.lua: Entry point for Neovim configuration',
        'vim.g.mapleader = " "',
        'vim.g.maplocalleader = ","',
      },
      initial_cursor = { 3, 0 },
    },
  },

  exercises = {
    {
      instruction = 'Write a complete `options.lua` module that sets essential Neovim options: '
        .. '`number` and `relativenumber` on, `tabstop` and `shiftwidth` to 2, `expandtab` on, '
        .. '`smartindent` on, `ignorecase` and `smartcase` on, and `termguicolors` on. '
        .. 'Use `vim.opt` for all settings.',
      initial_content = {
        '-- config/options.lua',
        '-- Core editor options',
        '',
        '-- Line numbers',
        '',
        '',
        '',
        '-- Indentation',
        '',
        '',
        '',
        '',
        '-- Search',
        '',
        '',
        '',
        '-- Appearance',
        '',
      },
      initial_cursor = { 5, 0 },
      par = 130,
      hints = {
        'Use `vim.opt.number = true` and `vim.opt.relativenumber = true` for line numbers.',
        'Use `vim.opt.tabstop = 2`, `vim.opt.shiftwidth = 2`, `vim.opt.expandtab = true`.',
        'Use `vim.opt.ignorecase = true` and `vim.opt.smartcase = true` for smart search.',
      },
      validation = {
        { type = 'regex_match', pattern = 'vim%.opt%.number%s*=%s*true' },
        { type = 'regex_match', pattern = 'vim%.opt%.relativenumber%s*=%s*true' },
        { type = 'regex_match', pattern = 'vim%.opt%.tabstop%s*=%s*2' },
        { type = 'regex_match', pattern = 'vim%.opt%.shiftwidth%s*=%s*2' },
        { type = 'regex_match', pattern = 'vim%.opt%.expandtab%s*=%s*true' },
        { type = 'regex_match', pattern = 'vim%.opt%.smartindent%s*=%s*true' },
        { type = 'regex_match', pattern = 'vim%.opt%.ignorecase%s*=%s*true' },
        { type = 'regex_match', pattern = 'vim%.opt%.smartcase%s*=%s*true' },
        { type = 'regex_match', pattern = 'vim%.opt%.termguicolors%s*=%s*true' },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Write the lazy.nvim bootstrap snippet that clones lazy.nvim into the data directory '
        .. 'if it is not already installed, adds it to `runtimepath`, and calls `require("lazy").setup()` '
        .. 'pointing to a `plugins` directory for specs.',
      initial_content = {
        '-- config/lazy.lua',
        '-- Bootstrap and configure lazy.nvim plugin manager',
        '',
        '',
      },
      initial_cursor = { 3, 0 },
      par = 200,
      hints = {
        'Set `local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"`.',
        'Check `if not vim.loop.fs_stat(lazypath) then` and clone with `vim.fn.system({ "git", "clone", ... })`.',
        'Clone URL is `"https://github.com/folke/lazy.nvim.git"` with `"--branch=stable"`.',
        'Add to rtp: `vim.opt.rtp:prepend(lazypath)` then call `require("lazy").setup("plugins")`.',
      },
      validation = {
        { type = 'regex_match', pattern = 'stdpath%(%s*"data"%s*%)' },
        { type = 'regex_match', pattern = 'lazy%.nvim' },
        { type = 'regex_match', pattern = 'fs_stat%(' },
        { type = 'regex_match', pattern = 'vim%.fn%.system%(' },
        { type = 'regex_match', pattern = 'git.*clone' },
        { type = 'regex_match', pattern = 'rtp:prepend%(' },
        { type = 'regex_match', pattern = 'require%(%s*"lazy"%s*%)%.setup%(' },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Write a lazy.nvim plugin spec for nvim-treesitter that lazy-loads on the '
        .. '`BufReadPost` event, runs `:TSUpdate` after install, and configures `ensure_installed` '
        .. 'with "lua", "python", "javascript", and "typescript". Use the `opts` table pattern.',
      initial_content = {
        '-- plugins/treesitter.lua',
        '-- Treesitter syntax highlighting and text objects',
        '',
        'return {',
        '',
        '}',
      },
      initial_cursor = { 5, 0 },
      par = 160,
      hints = {
        'The spec starts with `"nvim-treesitter/nvim-treesitter"` as the first element.',
        'Add `event = "BufReadPost"` for lazy loading on file open.',
        'Add `build = ":TSUpdate"` to run after install.',
        'Add `opts = { ensure_installed = { "lua", "python", "javascript", "typescript" } }`.',
      },
      validation = {
        { type = 'regex_match', pattern = 'nvim%-treesitter/nvim%-treesitter' },
        { type = 'regex_match', pattern = 'event%s*=' },
        { type = 'regex_match', pattern = 'BufReadPost' },
        { type = 'regex_match', pattern = 'build%s*=%s*":TSUpdate"' },
        { type = 'regex_match', pattern = 'ensure_installed' },
        { type = 'regex_match', pattern = '"lua"' },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Write a complete `init.lua` entry point that: (1) sets leader keys before anything '
        .. 'else, (2) requires `config.options`, (3) requires `config.keymaps`, (4) requires '
        .. '`config.autocmds`, and (5) requires `config.lazy` to bootstrap plugins. Add a comment '
        .. 'explaining why leader must be set first.',
      initial_content = {
        '-- init.lua',
        '-- Neovim configuration entry point',
        '',
      },
      initial_cursor = { 3, 0 },
      par = 120,
      hints = {
        'Set `vim.g.mapleader = " "` and `vim.g.maplocalleader = ","` first.',
        'Comment: leader must be set before lazy.nvim loads plugins that use <leader> mappings.',
        'Then require each module: `require("config.options")`, `require("config.keymaps")`, etc.',
        'Require `config.lazy` last so plugins load after options and keymaps are set.',
      },
      validation = {
        { type = 'regex_match', pattern = 'vim%.g%.mapleader' },
        { type = 'regex_match', pattern = 'require%(%s*"config%.options"%s*%)' },
        { type = 'regex_match', pattern = 'require%(%s*"config%.keymaps"%s*%)' },
        { type = 'regex_match', pattern = 'require%(%s*"config%.autocmds"%s*%)' },
        { type = 'regex_match', pattern = 'require%(%s*"config%.lazy"%s*%)' },
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { 'init.lua', 'vim.opt', 'require()', 'lazy.nvim specs', 'modular config' },
  xp_base = 155,

  summary = {
    text = 'Your Neovim config is a project, and it deserves the same structure you would give any '
      .. 'codebase. A thin `init.lua` that sets leader keys first, then requires focused modules for '
      .. 'options, keymaps, autocommands, and plugin management keeps everything maintainable. '
      .. 'lazy.nvim plugin specs with proper lazy-loading triggers keep startup fast even with '
      .. 'dozens of plugins. The key insight is separation of concerns: when your treesitter config '
      .. 'breaks, you know exactly which file to edit. When you want to add a new mapping, there is '
      .. 'one obvious place to put it. This organizational discipline is what makes a config you can '
      .. 'maintain and evolve for years.',
    key_takeaways = {
      'Set `mapleader` before any plugin loads — plugins read it at require-time, not at mapping-time',
      'Separate options, keymaps, autocmds, and plugin specs into their own files',
      'lazy.nvim specs with `event`, `cmd`, `ft`, or `keys` triggers keep startup fast',
      'A well-structured config is easy to debug, share, and extend over time',
    },
    next_lesson = '12.13',
  },
}
