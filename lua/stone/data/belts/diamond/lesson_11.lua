-- stone/data/belts/diamond/lesson_11.lua
-- Lesson 11.11: Fuzzy Finding Patterns

return {
  id = '11.11',
  belt = 11,
  lesson = 11,
  title = 'Fuzzy Finding Patterns',
  belt_name = 'diamond',
  estimated_minutes = 8,
  concepts = { 'telescope-setup', 'fuzzy-find-files', 'fuzzy-grep', 'fuzzy-buffers', 'fuzzy-help', 'custom-pickers' },

  intro = {
    text = 'Fuzzy finding transforms how you navigate code. Instead of remembering exact paths or '
      .. 'grepping manually, you type a few characters and a fuzzy matcher instantly narrows results. '
      .. 'Telescope.nvim is the most popular fuzzy finder for Neovim, built on a picker/sorter/previewer '
      .. 'architecture. The standard keymaps are `<leader>ff` (find files), `<leader>fg` (live grep), '
      .. '`<leader>fb` (buffers), and `<leader>fh` (help tags). You can also build custom pickers for '
      .. 'any list of items.',
    key_takeaways = {
      '`<leader>ff` finds files by name using fuzzy matching',
      '`<leader>fg` searches file contents with live grep (ripgrep)',
      '`<leader>fb` switches between open buffers by fuzzy name',
      '`<leader>fh` searches Neovim help tags',
      'Telescope is configured via `require("telescope").setup({})` with defaults and per-picker overrides',
    },
    demo = {
      description = 'Watch Telescope keymaps being configured for common fuzzy finding workflows.',
      keystrokes = { 'o', 'v', 'i', 'm', '.', 'k', 'e', 'y', 'm', 'a', 'p', '.', 's', 'e', 't',
        '(', '"', 'n', '"', ',', ' ', '"', '<', 'l', 'e', 'a', 'd', 'e', 'r', '>', 'f', 'f',
        '"', ',', ' ', 'b', 'u', 'i', 'l', 't', 'i', 'n', '.', 'f', 'i', 'n', 'd', '_',
        'f', 'i', 'l', 'e', 's', ')', '<Esc>' },
      initial_content = {
        'local builtin = require("telescope.builtin")',
        '',
      },
      initial_cursor = { 2, 0 },
    },
  },

  exercises = {
    {
      instruction = 'Write the basic Telescope setup call. Require telescope and call its `setup()` '
        .. 'function with a `defaults` table that sets `layout_strategy` to "horizontal" and '
        .. '`sorting_strategy` to "ascending".',
      initial_content = {
        '-- Telescope configuration',
        '',
      },
      initial_cursor = { 2, 0 },
      par = 125,
      hints = {
        'Start with `require("telescope").setup({ ... })`.',
        'Inside the setup table, add a `defaults` key with the options.',
        'Example: `defaults = { layout_strategy = "horizontal", sorting_strategy = "ascending" }`.',
      },
      validation = {
        { type = 'regex_match', pattern = 'require%(%s*"telescope"%s*%)' },
        { type = 'regex_match', pattern = '%.setup%(' },
        { type = 'regex_match', pattern = 'layout_strategy%s*=%s*"horizontal"' },
        { type = 'regex_match', pattern = 'sorting_strategy%s*=%s*"ascending"' },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Set up the four standard fuzzy finding keymaps. Require `telescope.builtin` and '
        .. 'create keymaps for `<leader>ff` (find_files), `<leader>fg` (live_grep), `<leader>fb` '
        .. '(buffers), and `<leader>fh` (help_tags). Use `vim.keymap.set` with "n" mode.',
      initial_content = {
        'local builtin = require("telescope.builtin")',
        '',
        '-- File finder',
        '',
        '-- Live grep',
        '',
        '-- Buffer switcher',
        '',
        '-- Help search',
        '',
      },
      initial_cursor = { 4, 0 },
      par = 210,
      hints = {
        'On each blank line after a comment, type a `vim.keymap.set(...)` call.',
        'Line 4: `vim.keymap.set("n", "<leader>ff", builtin.find_files)`',
        'Repeat for `fg`/`live_grep`, `fb`/`buffers`, and `fh`/`help_tags` on lines 6, 8, 10.',
      },
      validation = {
        { type = 'regex_match', pattern = 'keymap%.set%(%s*"n"%s*,%s*"<leader>ff"' },
        { type = 'regex_match', pattern = 'keymap%.set%(%s*"n"%s*,%s*"<leader>fg"' },
        { type = 'regex_match', pattern = 'keymap%.set%(%s*"n"%s*,%s*"<leader>fb"' },
        { type = 'regex_match', pattern = 'keymap%.set%(%s*"n"%s*,%s*"<leader>fh"' },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Write a custom Telescope picker function that searches dotfiles. The function '
        .. 'should call `builtin.find_files` with `hidden = true` and `search_dirs` set to a table '
        .. 'containing `"~/.config"`. Add a descriptive `prompt_title`.',
      initial_content = {
        'local builtin = require("telescope.builtin")',
        '',
        '--- Search dotfiles in ~/.config with hidden files visible.',
        '',
      },
      initial_cursor = { 4, 0 },
      par = 135,
      hints = {
        'Define `local function find_dotfiles()` and type the body.',
        'Call `builtin.find_files({ hidden = true, search_dirs = { "~/.config" }, prompt_title = "Dotfiles" })`.',
        'Close the function with `end`. The key options are `hidden`, `search_dirs`, and `prompt_title`.',
      },
      validation = {
        { type = 'regex_match', pattern = 'function%s+find_dotfiles%(' },
        { type = 'regex_match', pattern = 'find_files%(' },
        { type = 'regex_match', pattern = 'hidden%s*=%s*true' },
        { type = 'regex_match', pattern = 'search_dirs' },
        { type = 'regex_match', pattern = '~/%.config' },
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { '<leader>ff', '<leader>fg', '<leader>fb', '<leader>fh' },
  xp_base = 120,

  summary = {
    text = 'Fuzzy finding is one of the most impactful workflow improvements in Neovim. With Telescope '
      .. 'and a handful of keymaps, you can find any file, grep any pattern, switch any buffer, or '
      .. 'search help docs in seconds. The real power comes from customization: you can build pickers '
      .. 'for dotfiles, git branches, LSP symbols, or any list you can imagine. Once you internalize '
      .. '`<leader>f` as your "find" prefix, navigation becomes effortless.',
    key_takeaways = {
      '`<leader>ff/fg/fb/fh` cover 90% of daily navigation needs',
      'Telescope setup accepts `defaults` for global options and per-picker overrides',
      'Custom pickers are just `builtin.*` calls with extra options like `search_dirs` and `hidden`',
      'Fuzzy finding replaces manual `:find`, `:grep`, and `:ls` workflows',
    },
    next_lesson = '11.12',
  },
}
