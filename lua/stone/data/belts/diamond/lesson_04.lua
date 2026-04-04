-- stone/data/belts/diamond/lesson_04.lua
-- Lesson 11.4: LSP Navigation

return {
  id = '11.4',
  belt = 11,
  lesson = 4,
  title = 'LSP Navigation',
  belt_name = 'diamond',
  estimated_minutes = 8,
  concepts = { 'lsp-definition', 'lsp-declaration', 'lsp-references', 'lsp-implementation', 'lsp-hover' },

  intro = {
    text = 'The Language Server Protocol (LSP) transforms Neovim into a full IDE. The built-in LSP '
      .. 'client provides keymaps for powerful code navigation: `gd` jumps to a symbol\'s definition, '
      .. '`gD` to its declaration, `gr` lists all references, `gi` finds implementations, and `K` '
      .. 'shows hover documentation. Setting up these keymaps in your config is essential for a '
      .. 'productive Lua-based Neovim workflow. In this lesson you will write the LSP keymap '
      .. 'configuration code that wires these features together.',
    key_takeaways = {
      '`gd` — go to definition (most commonly used LSP navigation)',
      '`gD` — go to declaration (header/interface in some languages)',
      '`gr` — list all references to the symbol under cursor',
      '`gi` — go to implementation (for interfaces/abstract methods)',
      '`K` — show hover documentation in a floating window',
    },
    demo = {
      description = 'Watch LSP keymap configuration being written with vim.keymap.set and vim.lsp.buf.',
      keystrokes = { 'j', 'j', 'j', 'j', 'V', 'j', 'j' },
      initial_content = {
        '-- LSP keymaps (attached via on_attach callback)',
        'local function on_attach(client, bufnr)',
        '  local opts = { buffer = bufnr, silent = true }',
        '',
        '  vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)',
        '  vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)',
        '  vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)',
        'end',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'Complete this LSP on_attach function. Add the missing `gD` keymap for '
        .. '`vim.lsp.buf.declaration` on line 6. Replace the TODO comment. Use the same `opts` '
        .. 'variable that is already defined.',
      initial_content = {
        'local function on_attach(client, bufnr)',
        '  local opts = { buffer = bufnr, silent = true }',
        '',
        '  vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)',
        '  vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)',
        '  -- TODO: add gD for declaration',
        '  vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)',
        'end',
      },
      initial_cursor = { 6, 0 },
      par = 61,
      lsp_mock = {
        server_name = 'stone-lua-ls',
        symbols = {
          { name = 'on_attach', lnum = 0, col = 15, hover = 'function on_attach(client: lsp.Client, bufnr: integer)\nCallback invoked when an LSP client attaches to a buffer.' },
          { name = 'vim.keymap.set', lnum = 3, col = 2, hover = 'vim.keymap.set(mode, lhs, rhs, opts)\nSet a keymap in the given mode(s).' },
          { name = 'vim.lsp.buf.definition', lnum = 3, col = 30, hover = 'vim.lsp.buf.definition()\nJump to the definition of the symbol under the cursor.' },
        },
        diagnostics = {
          { lnum = 5, col = 2, end_lnum = 5, end_col = 38, severity = vim.diagnostic.severity.HINT, message = 'TODO: add gD for declaration' },
        },
      },
      hints = {
        'Follow the same pattern as the other keymaps but use "gD" and `vim.lsp.buf.declaration`.',
        'Use `cc` to change the line, type the statement with two-space indent, then press `<Esc>`.',
        'The full line is: `  vim.keymap.set("n", "gD", vim.lsp.buf.declaration, opts)`',
      },
      validation = {
        {
          type = 'buffer_match',
          expected = {
            'local function on_attach(client, bufnr)',
            '  local opts = { buffer = bufnr, silent = true }',
            '',
            '  vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)',
            '  vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)',
            '  vim.keymap.set("n", "gD", vim.lsp.buf.declaration, opts)',
            '  vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)',
            'end',
          },
        },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Add two LSP keymaps: `gi` for `vim.lsp.buf.implementation` and `<leader>rn` '
        .. 'for `vim.lsp.buf.rename`. Replace the two TODO lines (7 and 8).',
      initial_content = {
        'local function on_attach(client, bufnr)',
        '  local opts = { buffer = bufnr, silent = true }',
        '',
        '  vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)',
        '  vim.keymap.set("n", "gD", vim.lsp.buf.declaration, opts)',
        '  vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)',
        '  -- TODO: add gi for implementation',
        '  -- TODO: add <leader>rn for rename',
        'end',
      },
      initial_cursor = { 7, 0 },
      par = 127,
      lsp_mock = {
        server_name = 'stone-lua-ls',
        symbols = {
          { name = 'on_attach', lnum = 0, col = 15, hover = 'function on_attach(client, bufnr)\nLSP on_attach callback.' },
        },
        diagnostics = {
          { lnum = 6, col = 2, end_lnum = 6, end_col = 36, severity = vim.diagnostic.severity.HINT, message = 'TODO: add gi for implementation' },
          { lnum = 7, col = 2, end_lnum = 7, end_col = 38, severity = vim.diagnostic.severity.HINT, message = 'TODO: add <leader>rn for rename' },
        },
      },
      hints = {
        'Line 7: `  vim.keymap.set("n", "gi", vim.lsp.buf.implementation, opts)`',
        'Line 8: `  vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)`',
        'Use `cc` on each line to replace the TODO, type the statement, press `<Esc>`, then `j` to the next line.',
      },
      validation = {
        {
          type = 'buffer_match',
          expected = {
            'local function on_attach(client, bufnr)',
            '  local opts = { buffer = bufnr, silent = true }',
            '',
            '  vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)',
            '  vim.keymap.set("n", "gD", vim.lsp.buf.declaration, opts)',
            '  vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)',
            '  vim.keymap.set("n", "gi", vim.lsp.buf.implementation, opts)',
            '  vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)',
            'end',
          },
        },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Write a complete lspconfig setup block. Replace the TODO on line 4 with the '
        .. 'call to set up lua_ls, passing the `on_attach` function. Use the pattern: '
        .. '`require("lspconfig").lua_ls.setup({ on_attach = on_attach })`',
      initial_content = {
        'local function on_attach(client, bufnr)',
        '  vim.keymap.set("n", "gd", vim.lsp.buf.definition, { buffer = bufnr })',
        'end',
        '-- TODO: configure lua_ls with on_attach',
      },
      initial_cursor = { 4, 0 },
      par = 63,
      lsp_mock = {
        server_name = 'stone-lua-ls',
        symbols = {
          { name = 'on_attach', lnum = 0, col = 15, hover = 'function on_attach(client, bufnr)\nLSP on_attach callback.' },
          { name = 'lspconfig', lnum = 3, col = 9, hover = 'module lspconfig\nNeovim LSP configuration helper plugin.' },
        },
        diagnostics = {
          { lnum = 3, col = 2, end_lnum = 3, end_col = 40, severity = vim.diagnostic.severity.HINT, message = 'TODO: configure lua_ls with on_attach' },
        },
      },
      hints = {
        'Use `require("lspconfig")` to access the lspconfig module.',
        'Chain `.lua_ls.setup()` to configure the Lua language server.',
        'Use `cc` then type: `require("lspconfig").lua_ls.setup({ on_attach = on_attach })` and press `<Esc>`.',
      },
      validation = {
        {
          type = 'buffer_match',
          expected = {
            'local function on_attach(client, bufnr)',
            '  vim.keymap.set("n", "gd", vim.lsp.buf.definition, { buffer = bufnr })',
            'end',
            'require("lspconfig").lua_ls.setup({ on_attach = on_attach })',
          },
        },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Add a `<leader>ca` keymap for code actions using `vim.lsp.buf.code_action`. '
        .. 'This keymap should work in both normal and visual mode. Replace the TODO on line 7.',
      initial_content = {
        'local function on_attach(client, bufnr)',
        '  local opts = { buffer = bufnr, silent = true }',
        '',
        '  vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)',
        '  vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)',
        '  vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)',
        '  -- TODO: add <leader>ca for code action (normal + visual mode)',
        'end',
      },
      initial_cursor = { 7, 0 },
      par = 77,
      lsp_mock = {
        server_name = 'stone-lua-ls',
        symbols = {
          { name = 'on_attach', lnum = 0, col = 15, hover = 'function on_attach(client, bufnr)\nLSP on_attach callback.' },
          { name = 'vim.lsp.buf.code_action', lnum = 6, col = 2, hover = 'vim.lsp.buf.code_action()\nSelect a code action from the LSP server.' },
        },
        diagnostics = {
          { lnum = 6, col = 2, end_lnum = 6, end_col = 55, severity = vim.diagnostic.severity.HINT, message = 'TODO: add <leader>ca for code action (normal + visual mode)' },
        },
      },
      hints = {
        'Use a table of modes `{ "n", "v" }` to support both normal and visual mode.',
        'The function is `vim.lsp.buf.code_action`.',
        'Use `cc` then type: `  vim.keymap.set({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, opts)` and press `<Esc>`.',
      },
      validation = {
        {
          type = 'buffer_match',
          expected = {
            'local function on_attach(client, bufnr)',
            '  local opts = { buffer = bufnr, silent = true }',
            '',
            '  vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)',
            '  vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)',
            '  vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)',
            '  vim.keymap.set({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, opts)',
            'end',
          },
        },
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { 'gd', 'gD', 'gr', 'gi', 'K', '<leader>ca', '<leader>rn' },
  xp_base = 120,

  summary = {
    text = 'LSP navigation keymaps are the bridge between Neovim and language intelligence. By '
      .. 'configuring `gd`, `gD`, `gr`, `gi`, `K`, and action keymaps like `<leader>ca` and '
      .. '`<leader>rn` in your `on_attach` callback, you get IDE-level code navigation that works '
      .. 'with any language server. The `on_attach` pattern ensures keymaps are only active in '
      .. 'buffers where an LSP client is attached.',
    key_takeaways = {
      '`gd` (definition) and `gr` (references) are the most frequently used LSP navigations',
      '`K` shows hover docs — one of the fastest ways to understand unfamiliar code',
      'Define LSP keymaps inside `on_attach` so they are buffer-local to LSP-enabled files',
      'Use `{ buffer = bufnr }` in opts to scope keymaps to the current buffer',
    },
    next_lesson = '11.5',
  },
}
