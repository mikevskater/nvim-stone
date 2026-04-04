-- stone/data/belts/master/lesson_13.lua
-- Lesson 12.13: Performance & Large Files

return {
  id = '12.13',
  belt = 12,
  lesson = 13,
  title = 'Performance & Large Files',
  belt_name = 'master',
  estimated_minutes = 10,
  concepts = { 'syntax-off', 'nohlsearch', 'lazy-loading', 'large-file-patterns', 'autocommand-performance' },

  intro = {
    text = 'When you open a 50,000-line log file or a multi-megabyte minified JSON blob, Neovim can '
      .. 'grind to a halt. Syntax highlighting, folding, swap files, undo history, and sign columns '
      .. 'all consume resources that scale with file size. The solution is not to avoid large files '
      .. 'but to configure Neovim to handle them gracefully. In this lesson you will write '
      .. 'autocommands that detect large files and disable expensive features, configure lazy-loading '
      .. 'patterns that defer plugin initialization, and learn the `:nohlsearch` and `:syntax off` '
      .. 'commands that give you instant responsiveness when you need it.',
    key_takeaways = {
      '`:syntax off` disables syntax highlighting for the current buffer — massive speedup on large files',
      '`:nohlsearch` clears search highlighting without changing the search pattern',
      'Autocommands on `BufReadPre` can detect file size before content is loaded',
      'Lazy-loading plugins with `event`, `cmd`, or `keys` keeps startup under 50ms',
      '`vim.bo` options like `swapfile`, `undolevels`, and `foldmethod` can be tuned per-buffer',
    },
    demo = {
      description = 'Watch an autocommand that disables syntax highlighting for files over 1MB.',
      keystrokes = { 'o', 'v', 'i', 'm', '.', 'a', 'p', 'i', '.', 'n', 'v', 'i', 'm', '_', 'c', 'r', 'e', 'a', 't', 'e', '_', 'a', 'u', 't', 'o', 'c', 'm', 'd', '<Esc>' },
      initial_content = {
        'local big_file_group = vim.api.nvim_create_augroup("BigFile", { clear = true })',
        '',
      },
      initial_cursor = { 2, 0 },
    },
  },

  exercises = {
    {
      instruction = 'Complete the large-file detection autocommand. Replace the `-- TODO` comment on '
        .. 'line 8 with: `vim.bo[args.buf].syntax = "off"` to disable syntax highlighting for the '
        .. 'buffer, and replace the `-- TODO` on line 9 with: `vim.bo[args.buf].swapfile = false` '
        .. 'to disable swap file creation.',
      initial_content = {
        'local big_file_group = vim.api.nvim_create_augroup("BigFile", { clear = true })',
        '',
        'vim.api.nvim_create_autocmd("BufReadPost", {',
        '  group = big_file_group,',
        '  callback = function(args)',
        '    local size = vim.fn.getfsize(vim.api.nvim_buf_get_name(args.buf))',
        '    if size > 1024 * 1024 then',
        '      -- TODO: disable syntax for this buffer',
        '      -- TODO: disable swapfile for this buffer',
        '      vim.bo[args.buf].undolevels = -1',
        '      vim.notify("Large file detected: features disabled", vim.log.levels.INFO)',
        '    end',
        '  end,',
        '})',
      },
      initial_cursor = { 8, 0 },
      par = 72,
      hints = {
        'Use `cc` to change the current line, then type the replacement code.',
        '`vim.bo[args.buf].syntax = "off"` disables syntax highlighting for a specific buffer.',
        'After replacing line 8, move to line 9 with `j` and use `cc` again.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local big_file_group = vim.api.nvim_create_augroup("BigFile", { clear = true })',
          '',
          'vim.api.nvim_create_autocmd("BufReadPost", {',
          '  group = big_file_group,',
          '  callback = function(args)',
          '    local size = vim.fn.getfsize(vim.api.nvim_buf_get_name(args.buf))',
          '    if size > 1024 * 1024 then',
          '      vim.bo[args.buf].syntax = "off"',
          '      vim.bo[args.buf].swapfile = false',
          '      vim.bo[args.buf].undolevels = -1',
          '      vim.notify("Large file detected: features disabled", vim.log.levels.INFO)',
          '    end',
          '  end,',
          '})',
        } },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Write a lazy-loading plugin spec. Replace the `-- TODO` on line 5 with a proper '
        .. 'event trigger: `event = "BufReadPost",` so the plugin loads only when a buffer is read. '
        .. 'Then replace the `-- TODO` on line 6 with: `config = true,` to call setup automatically.',
      initial_content = {
        'return {',
        '  {',
        '    "nvim-treesitter/nvim-treesitter",',
        '    build = ":TSUpdate",',
        '    -- TODO: lazy-load on buffer read event',
        '    -- TODO: auto-call setup',
        '    opts = {',
        '      ensure_installed = { "lua", "python", "rust", "javascript" },',
        '      highlight = { enable = true },',
        '    },',
        '  },',
        '  {',
        '    "lewis6991/gitsigns.nvim",',
        '    event = "BufReadPost",',
        '    config = true,',
        '  },',
        '}',
      },
      initial_cursor = { 5, 0 },
      par = 48,
      hints = {
        'Use `cc` to replace the TODO comment with the event trigger.',
        'Type `    event = "BufReadPost",` with proper indentation.',
        'Move to line 6 and replace with `    config = true,`.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'return {',
          '  {',
          '    "nvim-treesitter/nvim-treesitter",',
          '    build = ":TSUpdate",',
          '    event = "BufReadPost",',
          '    config = true,',
          '    opts = {',
          '      ensure_installed = { "lua", "python", "rust", "javascript" },',
          '      highlight = { enable = true },',
          '    },',
          '  },',
          '  {',
          '    "lewis6991/gitsigns.nvim",',
          '    event = "BufReadPost",',
          '    config = true,',
          '  },',
          '}',
        } },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Add per-buffer performance options for log files. Replace the `-- TODO` on line 6 '
        .. 'with: `vim.wo.number = false` to hide line numbers, and replace the `-- TODO` on line 7 '
        .. 'with: `vim.wo.relativenumber = false` to hide relative numbers. These reduce rendering '
        .. 'cost on very long files.',
      initial_content = {
        'vim.api.nvim_create_autocmd("FileType", {',
        '  pattern = "log",',
        '  callback = function()',
        '    vim.bo.swapfile = false',
        '    vim.bo.undolevels = 100',
        '    -- TODO: disable line numbers',
        '    -- TODO: disable relative numbers',
        '    vim.wo.signcolumn = "no"',
        '    vim.wo.foldmethod = "manual"',
        '    vim.wo.wrap = false',
        '  end,',
        '})',
      },
      initial_cursor = { 6, 0 },
      par = 48,
      hints = {
        'Use `cc` to change line 6, then type `    vim.wo.number = false` and press `<Esc>`.',
        'Move down with `j`, use `cc` again, type `    vim.wo.relativenumber = false`.',
        '`vim.wo` sets window-local options; `number` and `relativenumber` control the gutter.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'vim.api.nvim_create_autocmd("FileType", {',
          '  pattern = "log",',
          '  callback = function()',
          '    vim.bo.swapfile = false',
          '    vim.bo.undolevels = 100',
          '    vim.wo.number = false',
          '    vim.wo.relativenumber = false',
          '    vim.wo.signcolumn = "no"',
          '    vim.wo.foldmethod = "manual"',
          '    vim.wo.wrap = false',
          '  end,',
          '})',
        } },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Complete the startup profiling utility. Replace the `-- TODO` on line 7 with: '
        .. '`local ms = (vim.loop.hrtime() - start) / 1e6` to calculate elapsed milliseconds, and '
        .. 'replace the `-- TODO` on line 8 with: '
        .. '`vim.notify(string.format("Startup: %.1fms", ms), vim.log.levels.INFO)` to display the result.',
      initial_content = {
        '-- Measure startup time for performance tuning',
        'local M = {}',
        '',
        'function M.measure_startup()',
        '  local start = vim.loop.hrtime()',
        '  vim.cmd("source $MYVIMRC")',
        '  -- TODO: calculate elapsed time in milliseconds',
        '  -- TODO: notify the user with formatted time',
        'end',
        '',
        'function M.profile_plugins()',
        '  vim.cmd("profile start /tmp/nvim-profile.log")',
        '  vim.cmd("profile func *")',
        '  vim.notify("Profiling started. Run :profile pause to stop.", vim.log.levels.INFO)',
        'end',
        '',
        'return M',
      },
      initial_cursor = { 7, 0 },
      par = 85,
      hints = {
        'Use `cc` on line 7 to replace it with the elapsed time calculation.',
        '`vim.loop.hrtime()` returns nanoseconds; dividing by 1e6 gives milliseconds.',
        'On line 8, use `cc` and type the `vim.notify` call with `string.format`.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- Measure startup time for performance tuning',
          'local M = {}',
          '',
          'function M.measure_startup()',
          '  local start = vim.loop.hrtime()',
          '  vim.cmd("source $MYVIMRC")',
          '  local ms = (vim.loop.hrtime() - start) / 1e6',
          '  vim.notify(string.format("Startup: %.1fms", ms), vim.log.levels.INFO)',
          'end',
          '',
          'function M.profile_plugins()',
          '  vim.cmd("profile start /tmp/nvim-profile.log")',
          '  vim.cmd("profile func *")',
          '  vim.notify("Profiling started. Run :profile pause to stop.", vim.log.levels.INFO)',
          'end',
          '',
          'return M',
        } },
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { ':syntax off', ':nohlsearch', 'vim.bo.syntax', 'vim.loop.hrtime', 'lazy-event' },
  xp_base = 145,

  summary = {
    text = 'Performance tuning is a Master Belt skill because it requires understanding which '
      .. 'features are expensive and when to disable them. You now know how to detect large files '
      .. 'with autocommands and disable syntax, swap, undo, and gutter features per-buffer. '
      .. 'Lazy-loading plugins with event triggers keeps startup fast, and profiling with '
      .. '`vim.loop.hrtime()` gives you hard numbers to guide optimization. A well-tuned Neovim '
      .. 'config handles any file size without breaking a sweat.',
    key_takeaways = {
      'Use `BufReadPost` autocommands with `getfsize()` to detect and handle large files',
      '`vim.bo[buf].syntax = "off"` disables highlighting for a specific buffer',
      'Lazy-load plugins with `event`, `cmd`, or `keys` to keep startup under 50ms',
      '`vim.loop.hrtime()` provides nanosecond precision for profiling',
      'Disable `number`, `signcolumn`, `swapfile`, and `foldmethod` on files that do not need them',
    },
    next_lesson = '12.14',
  },
}
