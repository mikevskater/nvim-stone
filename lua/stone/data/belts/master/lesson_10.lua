-- stone/data/belts/master/lesson_10.lua
-- Lesson 12.10: Key Mappings & Config Design

return {
  id = '12.10',
  belt = 12,
  lesson = 10,
  title = 'Key Mappings & Config Design',
  belt_name = 'master',
  estimated_minutes = 12,
  concepts = { 'nmap', 'imap', 'vmap', 'leader-key', 'noremap', 'vim-keymap-set', 'keymap-organization' },

  intro = {
    text = 'Your keymap layer is the interface between your brain and Neovim. A well-designed set of '
      .. 'mappings makes common actions instant while keeping rare operations accessible. In modern '
      .. 'Neovim, `vim.keymap.set()` replaces the old VimScript `:map` commands with a cleaner API '
      .. 'that supports Lua callbacks, buffer-local mappings, and descriptive labels. The `<leader>` '
      .. 'key acts as a personal namespace prefix — typically Space or Backslash — giving you dozens '
      .. 'of mnemonic two-key combos without conflicting with built-in bindings. The `noremap` '
      .. 'principle (non-recursive mapping) is critical: without it, mappings can trigger each other '
      .. 'in unexpected chains. This lesson covers designing, writing, and organizing your keymap layer.',
    key_takeaways = {
      '`vim.keymap.set(mode, lhs, rhs, opts)` is the modern Lua API for creating mappings',
      '`:nmap`, `:imap`, `:vmap` show existing mappings for each mode — essential for debugging conflicts',
      '`noremap` (default in `vim.keymap.set`) prevents recursive mapping chains',
      '`<leader>` provides a personal prefix namespace — set it early with `vim.g.mapleader`',
      'Organize mappings by purpose in separate files (navigation, editing, LSP, git, etc.)',
    },
    demo = {
      description = 'Watch a leader-key mapping being created with vim.keymap.set() and a descriptive label.',
      keystrokes = { 'o', 'v', 'i', 'm', '.', 'k', 'e', 'y', 'm', 'a', 'p', '.', 's', 'e', 't',
        '(', "'", 'n', "'", ',', ' ', "'", '<', 'l', 'e', 'a', 'd', 'e', 'r', '>', 'f', 'f',
        "'", ',', ' ', "'", '<', 'c', 'm', 'd', '>', 'T', 'e', 'l', 'e', 's', 'c', 'o', 'p',
        'e', ' ', 'f', 'i', 'n', 'd', '_', 'f', 'i', 'l', 'e', 's', '<', 'c', 'r', '>', "'",
        ',', ' ', '{', ' ', 'd', 'e', 's', 'c', ' ', '=', ' ', "'", 'F', 'i', 'n', 'd', ' ',
        'f', 'i', 'l', 'e', 's', "'", ' ', '}', ')', '<Esc>' },
      initial_content = {
        'vim.g.mapleader = " "',
        'vim.g.maplocalleader = ","',
        '',
        '-- File navigation',
      },
      initial_cursor = { 4, 0 },
    },
  },

  exercises = {
    {
      instruction = 'Set the leader key to Space and the local leader to comma. Then create a normal-mode '
        .. 'mapping that uses `<leader>w` to save the current file. Include a `desc` option.',
      initial_content = {
        '-- Leader key configuration',
        '',
        '',
        '',
        '-- Save file with leader',
        '',
      },
      initial_cursor = { 2, 0 },
      par = 120,
      hints = {
        'Set `vim.g.mapleader = " "` for Space as leader.',
        'Set `vim.g.maplocalleader = ","` for comma as local leader.',
        'Use `vim.keymap.set("n", "<leader>w", "<cmd>w<cr>", { desc = "Save file" })`.',
      },
      validation = {
        { type = 'regex_match', pattern = 'vim%.g%.mapleader' },
        { type = 'regex_match', pattern = 'vim%.g%.maplocalleader' },
        { type = 'regex_match', pattern = 'vim%.keymap%.set%(' },
        { type = 'regex_match', pattern = '<leader>w' },
        { type = 'regex_match', pattern = 'desc' },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Create three mappings using `vim.keymap.set()`: (1) normal mode `<leader>ff` for '
        .. 'Telescope find_files, (2) normal mode `<leader>fg` for Telescope live_grep, and '
        .. '(3) normal mode `<leader>fb` for Telescope buffers. Each must have a `desc`.',
      initial_content = {
        '-- Telescope mappings',
        'local builtin = require("telescope.builtin")',
        '',
        '',
        '',
        '',
      },
      initial_cursor = { 3, 0 },
      par = 180,
      hints = {
        'Use Lua callbacks: `vim.keymap.set("n", "<leader>ff", builtin.find_files, { desc = "Find files" })`.',
        'For live_grep: `vim.keymap.set("n", "<leader>fg", builtin.live_grep, { desc = "Live grep" })`.',
        'For buffers: `vim.keymap.set("n", "<leader>fb", builtin.buffers, { desc = "List buffers" })`.',
      },
      validation = {
        { type = 'regex_match', pattern = '<leader>ff' },
        { type = 'regex_match', pattern = '<leader>fg' },
        { type = 'regex_match', pattern = '<leader>fb' },
        { type = 'regex_match', pattern = 'find_files' },
        { type = 'regex_match', pattern = 'live_grep' },
        { type = 'regex_match', pattern = 'buffers' },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Write a `map` helper function that wraps `vim.keymap.set()` with sensible defaults '
        .. '(`silent = true` and `noremap = true`). Then use it to create a visual-mode mapping '
        .. 'that moves selected lines down with `J` using `":m \'>+1<CR>gv=gv"` as the rhs.',
      initial_content = {
        '--- Helper to create mappings with default opts.',
        '---@param mode string|string[]',
        '---@param lhs string',
        '---@param rhs string|function',
        '---@param opts? table',
        '',
        '',
        '',
        '',
        '-- Move selected lines down in visual mode',
        '',
      },
      initial_cursor = { 6, 0 },
      par = 160,
      hints = {
        'Define `local function map(mode, lhs, rhs, opts)` that merges defaults with opts.',
        'Use `vim.tbl_extend("force", { silent = true, noremap = true }, opts or {})` for defaults.',
        'Call `vim.keymap.set(mode, lhs, rhs, merged_opts)` inside the helper.',
        'Then call `map("v", "J", ":m \'>+1<CR>gv=gv", { desc = "Move selection down" })`.',
      },
      validation = {
        { type = 'regex_match', pattern = 'function%s+map%(' },
        { type = 'regex_match', pattern = 'silent%s*=%s*true' },
        { type = 'regex_match', pattern = 'noremap%s*=%s*true' },
        { type = 'regex_match', pattern = 'vim%.keymap%.set%(' },
        { type = 'regex_match', pattern = 'map%(%s*"v"' },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Create a buffer-local LSP keymapping function that should be called in an '
        .. '`on_attach` callback. It must map `gd` to `vim.lsp.buf.definition`, `K` to '
        .. '`vim.lsp.buf.hover`, and `<leader>rn` to `vim.lsp.buf.rename`, all with `buffer = bufnr`.',
      initial_content = {
        '--- Set up LSP keybindings for a buffer.',
        '---@param bufnr integer',
        'local function lsp_keymaps(bufnr)',
        '  local opts = { buffer = bufnr, silent = true }',
        '',
        '',
        '',
        '',
        'end',
        '',
        '-- Usage in on_attach:',
        '-- lsp.on_attach = function(client, bufnr)',
        '--   lsp_keymaps(bufnr)',
        '-- end',
      },
      initial_cursor = { 5, 0 },
      par = 150,
      hints = {
        'Use `vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)` inside the function.',
        'Use `vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)` for hover.',
        'Use `vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)` for rename.',
      },
      validation = {
        { type = 'regex_match', pattern = 'vim%.lsp%.buf%.definition' },
        { type = 'regex_match', pattern = 'vim%.lsp%.buf%.hover' },
        { type = 'regex_match', pattern = 'vim%.lsp%.buf%.rename' },
        { type = 'regex_match', pattern = 'buffer%s*=' },
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { ':nmap', ':imap', ':vmap', '<leader>', 'noremap', 'vim.keymap.set()' },
  xp_base = 150,

  summary = {
    text = 'A thoughtful keymap layer is what separates a fluent Neovim user from someone constantly '
      .. 'reaching for the mouse. The principles are simple: use `<leader>` as your personal prefix, '
      .. 'keep mappings mnemonic (f for find, w for write, r for rename), always use `noremap` to '
      .. 'avoid recursive chains, and organize by purpose. The `vim.keymap.set()` API gives you Lua '
      .. 'callbacks, buffer-local scope, and `desc` labels that integrate with which-key and Telescope '
      .. 'keymaps. A well-structured keymaps file is one of the most impactful parts of your config.',
    key_takeaways = {
      '`vim.keymap.set()` with `desc` makes mappings self-documenting and discoverable',
      'A helper function with sensible defaults reduces boilerplate across your config',
      'Buffer-local LSP mappings via `on_attach` keep keybinds scoped to active language servers',
      'Organize mappings by domain: navigation, editing, LSP, git, diagnostics',
    },
    next_lesson = '12.11',
  },
}
