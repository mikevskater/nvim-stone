-- stone/data/belts/diamond/lesson_02.lua
-- Lesson 11.2: Keymaps in Lua

return {
  id = '11.2',
  belt = 11,
  lesson = 2,
  title = 'Keymaps in Lua',
  belt_name = 'diamond',
  estimated_minutes = 8,
  concepts = { 'vim-keymap-set', 'keymap-modes', 'keymap-opts', 'keymap-callbacks' },

  intro = {
    text = '`vim.keymap.set()` is the modern Lua way to create keymaps in Neovim. It replaces '
      .. 'VimScript\'s `:map`, `:nmap`, `:vmap`, etc. The function takes a mode (or table of modes), '
      .. 'a left-hand side, a right-hand side (string or Lua callback), and an optional table of '
      .. 'options like `desc`, `silent`, `buffer`, and `noremap`. Descriptions make keymaps '
      .. 'discoverable by which-key and Telescope.',
    key_takeaways = {
      '`vim.keymap.set(mode, lhs, rhs, opts)` is the standard keymap API',
      'Mode is a string ("n", "v", "i", "x", "t") or a table of modes',
      '`opts.desc` provides a human-readable description for which-key',
      '`opts.silent` suppresses command-line output when the map fires',
      'The rhs can be a string command or a Lua function callback',
    },
    demo = {
      description = 'Watch a normal-mode keymap being defined with vim.keymap.set.',
      keystrokes = { 'o', 'v', 'i', 'm', '.', 'k', 'e', 'y', 'm', 'a', 'p', '.', 's', 'e', 't', '(', '"', 'n', '"', ',', ' ', '"', '<', 'l', 'e', 'a', 'd', 'e', 'r', '>', 'w', '"', ',', ' ', '"', '<', 'c', 'm', 'd', '>', 'w', '<', 'c', 'r', '>', '"', ')', '<Esc>' },
      initial_content = {
        '-- Keymaps',
        'vim.keymap.set("n", "<leader>q", "<cmd>q<cr>", { desc = "Quit" })',
      },
      initial_cursor = { 2, 0 },
    },
  },

  exercises = {
    {
      instruction = 'Add a normal-mode keymap on line 4. Map `<leader>w` to `<cmd>w<cr>` with '
        .. 'the description "Save file". Replace the TODO comment.',
      initial_content = {
        '-- File operations',
        'vim.keymap.set("n", "<leader>q", "<cmd>q<cr>", { desc = "Quit" })',
        'vim.keymap.set("n", "<leader>e", "<cmd>Explore<cr>", { desc = "File explorer" })',
        '-- TODO: map <leader>w to save',
      },
      initial_cursor = { 4, 0 },
      par = 73,
      hints = {
        'The pattern is `vim.keymap.set("n", "<leader>w", "<cmd>w<cr>", { desc = "Save file" })`.',
        'Use `cc` to change the entire line, then type the keymap statement and press `<Esc>`.',
        'Make sure the desc option is exactly "Save file" with a capital S.',
      },
      validation = {
        {
          type = 'buffer_match',
          expected = {
            '-- File operations',
            'vim.keymap.set("n", "<leader>q", "<cmd>q<cr>", { desc = "Quit" })',
            'vim.keymap.set("n", "<leader>e", "<cmd>Explore<cr>", { desc = "File explorer" })',
            'vim.keymap.set("n", "<leader>w", "<cmd>w<cr>", { desc = "Save file" })',
          },
        },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Convert this VimScript mapping to Lua. Replace line 2 with the equivalent '
        .. '`vim.keymap.set` call. The VimScript version is shown as a comment on line 1 for reference.',
      initial_content = {
        '-- VimScript: nnoremap <leader>h :nohlsearch<CR>',
        '-- TODO: convert the above to vim.keymap.set',
      },
      initial_cursor = { 2, 0 },
      par = 58,
      hints = {
        '`nnoremap` means normal mode with noremap (which is the default in vim.keymap.set).',
        'The command is `:nohlsearch<CR>` which becomes `"<cmd>nohlsearch<cr>"`.',
        'Use `cc` then type: `vim.keymap.set("n", "<leader>h", "<cmd>nohlsearch<cr>")` and press `<Esc>`.',
      },
      validation = {
        {
          type = 'buffer_match',
          expected = {
            '-- VimScript: nnoremap <leader>h :nohlsearch<CR>',
            'vim.keymap.set("n", "<leader>h", "<cmd>nohlsearch<cr>")',
          },
        },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Create a keymap that works in both normal and visual mode. Map `<leader>y` '
        .. 'to `"+y` (yank to system clipboard) with desc "Yank to clipboard". '
        .. 'Replace the TODO comment on line 3.',
      initial_content = {
        '-- Clipboard keymaps',
        'vim.keymap.set("n", "<leader>p", \'"+p\', { desc = "Paste from clipboard" })',
        '-- TODO: yank to clipboard in normal and visual mode',
      },
      initial_cursor = { 3, 0 },
      par = 83,
      hints = {
        'To specify multiple modes, use a table: `{ "n", "v" }` as the first argument.',
        'The rhs is `\'"+y\'` (single-quoted to avoid escaping the double quote).',
        'Use `cc` then type the full statement: `vim.keymap.set({ "n", "v" }, "<leader>y", \'"+y\', { desc = "Yank to clipboard" })` and press `<Esc>`.',
      },
      validation = {
        {
          type = 'buffer_match',
          expected = {
            '-- Clipboard keymaps',
            'vim.keymap.set("n", "<leader>p", \'"+p\', { desc = "Paste from clipboard" })',
            'vim.keymap.set({ "n", "v" }, "<leader>y", \'"+y\', { desc = "Yank to clipboard" })',
          },
        },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Add a keymap that uses a Lua callback function. Map `<leader>d` in normal mode '
        .. 'to a function that calls `vim.diagnostic.open_float()`. Replace the TODO on line 3. '
        .. 'Include `{ desc = "Show diagnostics" }` as options.',
      initial_content = {
        '-- Diagnostic keymaps',
        'vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, { desc = "Previous diagnostic" })',
        '-- TODO: map <leader>d to open diagnostic float',
        'vim.keymap.set("n", "]d", vim.diagnostic.goto_next, { desc = "Next diagnostic" })',
      },
      initial_cursor = { 3, 0 },
      par = 93,
      hints = {
        'You can pass a function reference directly as the rhs argument.',
        'Use `vim.diagnostic.open_float` (without parentheses) as a function reference.',
        'Use `cc` then type: `vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float, { desc = "Show diagnostics" })` and press `<Esc>`.',
      },
      validation = {
        {
          type = 'buffer_match',
          expected = {
            '-- Diagnostic keymaps',
            'vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, { desc = "Previous diagnostic" })',
            'vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float, { desc = "Show diagnostics" })',
            'vim.keymap.set("n", "]d", vim.diagnostic.goto_next, { desc = "Next diagnostic" })',
          },
        },
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { 'vim.keymap.set()', 'mode', 'lhs', 'rhs', 'opts.desc', 'opts.silent' },
  xp_base = 130,

  summary = {
    text = '`vim.keymap.set()` is the idiomatic way to define keymaps in modern Neovim. It supports '
      .. 'string commands, function callbacks, multi-mode mappings, and descriptive options that '
      .. 'integrate with tools like which-key and Telescope. Always add a `desc` option so your '
      .. 'keymaps are self-documenting and discoverable.',
    key_takeaways = {
      '`vim.keymap.set(mode, lhs, rhs, opts)` replaces all `:map` variants',
      'Pass a table of modes like `{ "n", "v" }` for multi-mode mappings',
      'Use Lua function callbacks for complex actions instead of string commands',
      'Always include `desc` in opts for discoverability with which-key',
    },
    next_lesson = '11.3',
  },
}
