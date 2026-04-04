-- stone/data/belts/diamond/lesson_10.lua
-- Lesson 11.10: Extmarks & Virtual Text

return {
  id = '11.10',
  belt = 11,
  lesson = 10,
  title = 'Extmarks & Virtual Text',
  belt_name = 'diamond',
  estimated_minutes = 10,
  concepts = { 'extmarks', 'nvim-buf-set-extmark', 'virtual-text', 'inline-decorations', 'decoration-providers' },

  intro = {
    text = 'Extmarks are Neovim\'s powerful mechanism for attaching metadata to buffer positions. '
      .. 'Unlike simple marks, extmarks track their position as text is inserted or deleted around them. '
      .. 'They can display virtual text (text that appears in the buffer but is not part of the actual '
      .. 'content), add highlights, show inline diagnostics, and create ghost text overlays. The '
      .. '`nvim_buf_set_extmark()` API is the foundation for diagnostic signs, inline hints from LSP, '
      .. 'git blame overlays, and countless plugin features.',
    key_takeaways = {
      '`nvim_buf_set_extmark(buf, ns, row, col, opts)` places an extmark at a buffer position',
      'Extmarks automatically adjust their position when surrounding text changes',
      '`virt_text` option displays virtual text at the extmark position or end of line',
      '`virt_lines` option inserts entire virtual lines below the extmark row',
      'Namespaces (`nvim_create_namespace`) group extmarks for bulk operations like clearing',
    },
    demo = {
      description = 'Watch an extmark being created with virtual text appended to a line.',
      keystrokes = { 'G', 'o', 'v', 'i', 'm', '.', 'a', 'p', 'i', '.', 'n', 'v', 'i', 'm', '_',
        'b', 'u', 'f', '_', 's', 'e', 't', '_', 'e', 'x', 't', 'm', 'a', 'r', 'k', '(',
        '0', ',', ' ', 'n', 's', ',', ' ', '0', ',', ' ', '0', ',', ' ', '{', '}', ')', '<Esc>' },
      initial_content = {
        'local ns = vim.api.nvim_create_namespace("demo")',
        '',
        '-- Add virtual text to show inline type hints',
        'local function annotate(bufnr, line, text)',
      },
      initial_cursor = { 4, 0 },
    },
  },

  exercises = {
    {
      instruction = 'Create a namespace and use `nvim_buf_set_extmark()` to add virtual text at the '
        .. 'end of line 0 (first line). The virtual text should display " -- returns boolean" '
        .. 'with the "Comment" highlight group. Use `virt_text` in the opts table.',
      initial_content = {
        'local ns = vim.api.nvim_create_namespace("type_hints")',
        'local bufnr = vim.api.nvim_get_current_buf()',
        '',
        '-- Add a type hint to the first line of the buffer',
        '',
      },
      initial_cursor = { 5, 0 },
      par = 130,
      hints = {
        'Call `vim.api.nvim_buf_set_extmark(bufnr, ns, 0, 0, opts)` where row=0, col=0.',
        'Set `virt_text = { { " -- returns boolean", "Comment" } }` in the opts table.',
        'Set `virt_text_pos = "eol"` to place it at end of line.',
      },
      validation = {
        { type = 'regex_match', pattern = 'nvim_buf_set_extmark%(' },
        { type = 'regex_match', pattern = 'virt_text%s*=' },
        { type = 'regex_match', pattern = 'returns boolean' },
        { type = 'regex_match', pattern = 'Comment' },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Write a function `clear_hints(bufnr)` that clears all extmarks in a given '
        .. 'namespace from a buffer. Create the namespace at module level, then use '
        .. '`nvim_buf_clear_namespace()` inside the function.',
      initial_content = {
        'local M = {}',
        '',
        '',
        '',
        'return M',
      },
      initial_cursor = { 3, 0 },
      par = 140,
      hints = {
        'Create the namespace: `local ns = vim.api.nvim_create_namespace("hints")`.',
        'Define `function M.clear_hints(bufnr)` on the module table.',
        'Inside, call `vim.api.nvim_buf_clear_namespace(bufnr, ns, 0, -1)` to clear all lines.',
      },
      validation = {
        { type = 'regex_match', pattern = 'nvim_create_namespace%(' },
        { type = 'regex_match', pattern = 'function%s+M%.clear_hints%(' },
        { type = 'regex_match', pattern = 'nvim_buf_clear_namespace%(' },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Write a function that adds a virtual line below a given row. The function should '
        .. 'accept `bufnr`, `row`, and `message` parameters and use `virt_lines` to insert a '
        .. 'virtual line with the "DiagnosticWarn" highlight group.',
      initial_content = {
        'local ns = vim.api.nvim_create_namespace("inline_diag")',
        '',
        '--- Display a warning message as a virtual line below the given row.',
        '---@param bufnr integer',
        '---@param row integer 0-indexed line number',
        '---@param message string',
        '',
      },
      initial_cursor = { 7, 0 },
      par = 170,
      hints = {
        'Define `local function show_warning(bufnr, row, message)`.',
        'Use `virt_lines = { { { message, "DiagnosticWarn" } } }` in the extmark opts.',
        'Call `vim.api.nvim_buf_set_extmark(bufnr, ns, row, 0, opts)` to place the virtual line.',
      },
      validation = {
        { type = 'regex_match', pattern = 'function%s+show_warning%(' },
        { type = 'regex_match', pattern = 'virt_lines%s*=' },
        { type = 'regex_match', pattern = 'DiagnosticWarn' },
        { type = 'regex_match', pattern = 'nvim_buf_set_extmark%(' },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Write a function that retrieves all extmarks in a namespace within a buffer range '
        .. 'and returns their details. Use `nvim_buf_get_extmarks()` with the `details` option set to true.',
      initial_content = {
        'local ns = vim.api.nvim_create_namespace("inspector")',
        '',
        '--- Get all extmarks with details from the given buffer.',
        '---@param bufnr integer',
        '---@return table[] extmarks list of {id, row, col, details}',
        '',
      },
      initial_cursor = { 6, 0 },
      par = 110,
      hints = {
        'Define `local function get_all_marks(bufnr)`.',
        'Call `vim.api.nvim_buf_get_extmarks(bufnr, ns, 0, -1, { details = true })` and return the result.',
        'The function body can be a single `return` statement wrapping the API call.',
      },
      validation = {
        { type = 'regex_match', pattern = 'function%s+get_all_marks%(' },
        { type = 'regex_match', pattern = 'nvim_buf_get_extmarks%(' },
        { type = 'regex_match', pattern = 'details%s*=%s*true' },
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { 'nvim_buf_set_extmark()', 'nvim_create_namespace()', 'nvim_buf_clear_namespace()', 'nvim_buf_get_extmarks()' },
  xp_base = 140,

  summary = {
    text = 'Extmarks and virtual text are the foundation of modern Neovim UI features. Diagnostics, '
      .. 'LSP inlay hints, git blame, and code lens all use extmarks under the hood. The key insight '
      .. 'is that extmarks track buffer positions automatically as text changes, making them far more '
      .. 'robust than line-number-based approaches. Namespaces let you group and clear related marks '
      .. 'efficiently, which is essential for plugins that redecorate on every change.',
    key_takeaways = {
      '`nvim_buf_set_extmark()` is the core API for all virtual text and decoration',
      'Namespaces group extmarks for efficient bulk clearing with `nvim_buf_clear_namespace()`',
      '`virt_text` adds inline or end-of-line text; `virt_lines` adds entire virtual lines',
      '`nvim_buf_get_extmarks()` with `details = true` retrieves full mark information',
    },
    next_lesson = '11.11',
  },
}
