-- stone/data/belts/diamond/lesson_05.lua
-- Lesson 11.5: LSP Actions & Diagnostics

return {
  id = '11.5',
  belt = 11,
  lesson = 5,
  title = 'LSP Actions & Diagnostics',
  belt_name = 'diamond',
  estimated_minutes = 9,
  concepts = { 'diagnostic-navigation', 'vim-diagnostic-api', 'code-actions', 'lsp-rename' },

  intro = {
    text = 'Neovim has a first-class LSP client built in, and its diagnostic framework gives you '
      .. 'rich navigation and display. `[d` and `]d` jump between diagnostics (errors, warnings, '
      .. 'hints). `vim.diagnostic.open_float()` shows the full message in a popup. '
      .. '`vim.lsp.buf.code_action()` offers context-aware fixes, and `vim.lsp.buf.rename()` '
      .. 'performs project-wide symbol renaming. Configuring these keymaps is one of the first '
      .. 'things you do in any Neovim LSP setup.',
    key_takeaways = {
      '`[d` / `]d` jump to previous/next diagnostic in the buffer',
      '`vim.diagnostic.open_float()` shows the full diagnostic message',
      '`vim.lsp.buf.code_action()` offers context-aware fixes',
      '`vim.lsp.buf.rename()` renames a symbol across the project',
      '`vim.diagnostic.config()` controls how diagnostics are displayed',
    },
    demo = {
      description = 'Watch diagnostic keymaps being configured in an on_attach function.',
      keystrokes = { 'j', 'j', 'A', ',', ' ', '{', ' ', 'b', 'u', 'f', 'n', 'r', ' ', '=', ' ', 'b', 'u', 'f', ' ', '}' },
      initial_content = {
        'local on_attach = function(client, buf)',
        '  vim.keymap.set("n", "[d", vim.diagnostic.goto_prev)',
        '  vim.keymap.set("n", "]d", vim.diagnostic.goto_next)',
        'end',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'Complete the LSP `on_attach` function by adding a keymap that maps `<leader>rn` '
        .. 'to `vim.lsp.buf.rename`. Add the mapping on the blank line inside the function.',
      initial_content = {
        'local on_attach = function(client, bufnr)',
        '  local opts = { buffer = bufnr, silent = true }',
        '',
        '  vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)',
        '  vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)',
        'end',
      },
      initial_cursor = { 3, 0 },
      par = 63,
      hints = {
        'The blank line 3 is where you should add the rename keymap.',
        'Use `cc` to change the blank line, then type the full keymap statement.',
        'The full line is: `  vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local on_attach = function(client, bufnr)',
          '  local opts = { buffer = bufnr, silent = true }',
          '  vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)',
          '  vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)',
          '  vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)',
          'end',
        } },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Configure diagnostics to show virtual text only for errors and use signs for '
        .. 'all severities. Replace the `false` value for `virtual_text` with the severity filter table.',
      initial_content = {
        'vim.diagnostic.config({',
        '  virtual_text = false,',
        '  signs = true,',
        '  underline = true,',
        '  update_in_insert = false,',
        '  severity_sort = true,',
        '})',
      },
      initial_cursor = { 2, 17 },
      par = 48,
      hints = {
        'You need to change `false` on line 2 to a table with a severity filter.',
        'The filter table is: `{ severity = vim.diagnostic.severity.ERROR }`.',
        'With cursor on `false`, use `cw` to change the word, then type the replacement table and press `<Esc>`.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'vim.diagnostic.config({',
          '  virtual_text = { severity = vim.diagnostic.severity.ERROR },',
          '  signs = true,',
          '  underline = true,',
          '  update_in_insert = false,',
          '  severity_sort = true,',
          '})',
        } },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Add a keymap for `<leader>ca` that triggers code actions, and a keymap for '
        .. '`<leader>e` that opens a diagnostic float. Add both lines after the existing keymap.',
      initial_content = {
        'local map = function(mode, lhs, rhs)',
        '  vim.keymap.set(mode, lhs, rhs, { buffer = true })',
        'end',
        '',
        'map("n", "]d", vim.diagnostic.goto_next)',
      },
      initial_cursor = { 5, 0 },
      par = 100,
      hints = {
        'From line 5, use `o` to open a new line below and start typing.',
        'First line: `map("n", "<leader>ca", vim.lsp.buf.code_action)` then `<CR>` for a new line.',
        'Second line: `map("n", "<leader>e", vim.diagnostic.open_float)` then `<Esc>`.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local map = function(mode, lhs, rhs)',
          '  vim.keymap.set(mode, lhs, rhs, { buffer = true })',
          'end',
          '',
          'map("n", "]d", vim.diagnostic.goto_next)',
          'map("n", "<leader>ca", vim.lsp.buf.code_action)',
          'map("n", "<leader>e", vim.diagnostic.open_float)',
        } },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Write a diagnostic handler that counts errors in the current buffer. '
        .. 'Fill in the body of the function to get diagnostics filtered by ERROR severity.',
      initial_content = {
        'local function count_errors(bufnr)',
        '  -- TODO: get diagnostics for bufnr filtered to ERROR severity',
        '  -- TODO: return the count',
        'end',
        '',
        'print("Errors: " .. count_errors(0))',
      },
      initial_cursor = { 2, 0 },
      par = 117,
      hints = {
        'Select both TODO lines with `Vj`, then `c` to change them and type the implementation.',
        'Line 1: `  local diagnostics = vim.diagnostic.get(bufnr, { severity = vim.diagnostic.severity.ERROR })`',
        'Line 2: `  return #diagnostics` — use `#` to get the table length.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local function count_errors(bufnr)',
          '  local diagnostics = vim.diagnostic.get(bufnr, { severity = vim.diagnostic.severity.ERROR })',
          '  return #diagnostics',
          'end',
          '',
          'print("Errors: " .. count_errors(0))',
        } },
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { '[d', ']d', '<leader>rn', '<leader>ca', '<leader>e' },
  xp_base = 130,

  summary = {
    text = 'Neovim\'s built-in LSP client and diagnostic framework provide powerful code intelligence '
      .. 'without external plugins. `[d` and `]d` navigate between diagnostics, `vim.diagnostic.config()` '
      .. 'controls display, `vim.lsp.buf.code_action()` offers fixes, and `vim.lsp.buf.rename()` '
      .. 'handles project-wide renaming. Setting up these keymaps in an `on_attach` callback is a '
      .. 'fundamental part of any Neovim LSP configuration.',
    key_takeaways = {
      '`[d` / `]d` navigate diagnostics; `vim.diagnostic.open_float()` shows details',
      '`vim.diagnostic.config()` controls virtual text, signs, underlines, and severity sorting',
      '`vim.lsp.buf.code_action()` and `vim.lsp.buf.rename()` are essential LSP keymaps',
      '`vim.diagnostic.get()` retrieves diagnostics programmatically with optional severity filters',
    },
    next_lesson = '11.6',
  },
}
