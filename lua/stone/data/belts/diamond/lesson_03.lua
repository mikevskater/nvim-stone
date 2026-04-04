-- stone/data/belts/diamond/lesson_03.lua
-- Lesson 11.3: Autocommands in Lua

return {
  id = '11.3',
  belt = 11,
  lesson = 3,
  title = 'Autocommands in Lua',
  belt_name = 'diamond',
  estimated_minutes = 9,
  concepts = { 'nvim-create-autocmd', 'nvim-create-augroup', 'autocmd-events', 'autocmd-callbacks', 'autocmd-patterns' },

  intro = {
    text = 'Neovim provides `vim.api.nvim_create_autocmd()` and `vim.api.nvim_create_augroup()` to '
      .. 'define autocommands entirely in Lua. Autocommands let you run code automatically when '
      .. 'specific events occur — like opening a file, saving a buffer, entering insert mode, or '
      .. 'changing the window. Augroups organize related autocommands and prevent duplicates when '
      .. 'your config is re-sourced.',
    key_takeaways = {
      '`nvim_create_augroup(name, { clear = true })` creates a group and clears old entries',
      '`nvim_create_autocmd(event, opts)` defines an autocommand for one or more events',
      '`opts.group` ties the autocommand to an augroup for safe re-sourcing',
      '`opts.pattern` filters by filename pattern (e.g., "*.lua", "*.py")',
      '`opts.callback` runs a Lua function when the event fires',
    },
    demo = {
      description = 'Watch an augroup and autocommand being created for highlighting on yank.',
      keystrokes = { 'j', 'j', 'j', 'j', 'j', 'V', 'j', 'j', 'j', 'j' },
      initial_content = {
        '-- Highlight text on yank',
        'local highlight_group = vim.api.nvim_create_augroup("YankHighlight", { clear = true })',
        '',
        'vim.api.nvim_create_autocmd("TextYankPost", {',
        '  group = highlight_group,',
        '  callback = function()',
        '    vim.highlight.on_yank({ timeout = 200 })',
        '  end,',
        '})',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'Create an augroup called "FormatOnSave" with `clear = true`. Replace the TODO '
        .. 'comment on line 1 with the `nvim_create_augroup` call, storing the result in a local '
        .. 'variable called `format_group`.',
      initial_content = {
        '-- TODO: create augroup "FormatOnSave"',
        '',
        'vim.api.nvim_create_autocmd("BufWritePre", {',
        '  group = format_group,',
        '  pattern = "*.lua",',
        '  callback = function()',
        '    vim.lsp.buf.format({ async = false })',
        '  end,',
        '})',
      },
      initial_cursor = { 1, 0 },
      par = 85,
      hints = {
        'The syntax is `local name = vim.api.nvim_create_augroup("GroupName", { clear = true })`.',
        'Use `cc` to change the entire line, then type the full statement and press `<Esc>`.',
        'The complete line is: `local format_group = vim.api.nvim_create_augroup("FormatOnSave", { clear = true })`',
      },
      validation = {
        {
          type = 'buffer_match',
          expected = {
            'local format_group = vim.api.nvim_create_augroup("FormatOnSave", { clear = true })',
            '',
            'vim.api.nvim_create_autocmd("BufWritePre", {',
            '  group = format_group,',
            '  pattern = "*.lua",',
            '  callback = function()',
            '    vim.lsp.buf.format({ async = false })',
            '  end,',
            '})',
          },
        },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Write an autocommand that sets the filetype-specific option `tabstop = 2` when '
        .. 'opening Lua files. Replace the TODO block (lines 4-8) with a complete '
        .. '`nvim_create_autocmd` call using the "FileType" event, pattern "lua", and a callback.',
      initial_content = {
        'local file_settings = vim.api.nvim_create_augroup("FileSettings", { clear = true })',
        '',
        '-- Set tabstop for Lua files',
        '-- TODO: vim.api.nvim_create_autocmd("FileType", {',
        '--   group = file_settings,',
        '--   pattern = "lua",',
        '--   callback = function()',
        '--     vim.opt_local.tabstop = 2',
        '--   end,',
        '-- })',
      },
      initial_cursor = { 4, 0 },
      par = 24,
      hints = {
        'You need to remove the comment prefixes: `-- TODO: ` on line 4, and `-- ` on lines 5-10.',
        'From line 4, use `9x` to delete the 9-character `-- TODO: ` prefix, then `j3x` on each subsequent line to remove `-- `.',
        'Or use `:4,10s/^-- //` to strip `-- ` from all lines, then `4G06x` to remove the leftover `TODO: ` on line 4.',
      },
      validation = {
        {
          type = 'buffer_match',
          expected = {
            'local file_settings = vim.api.nvim_create_augroup("FileSettings", { clear = true })',
            '',
            '-- Set tabstop for Lua files',
            'vim.api.nvim_create_autocmd("FileType", {',
            '  group = file_settings,',
            '  pattern = "lua",',
            '  callback = function()',
            '    vim.opt_local.tabstop = 2',
            '  end,',
            '})',
          },
        },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Add a second autocommand to this configuration. On line 10, replace the TODO '
        .. 'with an autocmd that listens for "BufEnter" on pattern "*.md" and sets '
        .. '`vim.opt_local.wrap` to `true`. Use the existing `prose_group` augroup.',
      initial_content = {
        'local prose_group = vim.api.nvim_create_augroup("ProseSettings", { clear = true })',
        '',
        'vim.api.nvim_create_autocmd("BufEnter", {',
        '  group = prose_group,',
        '  pattern = "*.txt",',
        '  callback = function()',
        '    vim.opt_local.spell = true',
        '  end,',
        '})',
        '-- TODO: add BufEnter autocmd for *.md to enable wrap',
      },
      initial_cursor = { 10, 0 },
      par = 35,
      hints = {
        'An efficient approach: yank the existing block (lines 3-9) with `3Gy6j`, then paste over line 10 with `10GVp`.',
        'After pasting, change `"*.txt"` to `"*.md"` and `spell` to `wrap` in the new copy.',
        'Use `/txt<CR>ciwmd<Esc>` and `/spell<CR>ciwwrap<Esc>` to make the two changes.',
      },
      validation = {
        {
          type = 'buffer_match',
          expected = {
            'local prose_group = vim.api.nvim_create_augroup("ProseSettings", { clear = true })',
            '',
            'vim.api.nvim_create_autocmd("BufEnter", {',
            '  group = prose_group,',
            '  pattern = "*.txt",',
            '  callback = function()',
            '    vim.opt_local.spell = true',
            '  end,',
            '})',
            'vim.api.nvim_create_autocmd("BufEnter", {',
            '  group = prose_group,',
            '  pattern = "*.md",',
            '  callback = function()',
            '    vim.opt_local.wrap = true',
            '  end,',
            '})',
          },
        },
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { 'nvim_create_autocmd()', 'nvim_create_augroup()', 'BufWritePre', 'FileType', 'BufEnter' },
  xp_base = 130,

  summary = {
    text = 'Lua autocommands give you precise, type-safe control over Neovim events. Always use '
      .. 'augroups with `clear = true` to prevent duplicate autocommands when re-sourcing your '
      .. 'config. The callback-based API is more powerful than VimScript autocmds because you can '
      .. 'use closures, access the event object, and call any Lua code directly.',
    key_takeaways = {
      'Always wrap autocommands in an augroup with `clear = true` for idempotent config',
      '`nvim_create_autocmd` takes an event string (or table) and an opts table',
      'Use `opts.pattern` to filter by filename glob and `opts.callback` for the handler',
      'Common events: BufWritePre, FileType, BufEnter, TextYankPost, VimEnter',
    },
    next_lesson = '11.4',
  },
}
