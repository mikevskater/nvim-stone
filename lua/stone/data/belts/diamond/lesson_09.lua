-- stone/data/belts/diamond/lesson_09.lua
-- Lesson 11.9: Floating Windows & UI

return {
  id = '11.9',
  belt = 11,
  lesson = 9,
  title = 'Floating Windows & UI',
  belt_name = 'diamond',
  estimated_minutes = 10,
  concepts = { 'nvim-open-win', 'float-config', 'vim-ui-select', 'vim-ui-input', 'popup-patterns' },

  intro = {
    text = 'Neovim exposes a powerful floating window API through `vim.api.nvim_open_win()`. '
      .. 'Unlike splits, floating windows hover above the editor and are perfect for tooltips, '
      .. 'dialogs, and previews. Combined with `vim.ui.select()` and `vim.ui.input()`, you can '
      .. 'build rich interactive UIs entirely in Lua. Many plugins (Telescope, Lazy, Mason) are '
      .. 'built on these primitives. Understanding them lets you customize your editor deeply and '
      .. 'write your own UI components.',
    key_takeaways = {
      '`nvim_open_win(buf, enter, config)` creates a floating window with position, size, and border options',
      'The `relative` field controls anchoring: "editor", "win", or "cursor"',
      '`vim.ui.select(items, opts, on_choice)` provides a chooser UI that plugins can override',
      '`vim.ui.input(opts, on_confirm)` provides a text input prompt that plugins can override',
      'Always clean up floating windows with `nvim_win_close()` or autocmds to avoid leaked buffers',
    },
    demo = {
      description = 'Watch a floating window configuration being written step by step.',
      keystrokes = { 'G', 'o', 'v', 'i', 'm', '.', 'a', 'p', 'i', '.', 'n', 'v', 'i', 'm', '_',
        'o', 'p', 'e', 'n', '_', 'w', 'i', 'n', '(', 'b', 'u', 'f', ',', ' ', 't', 'r', 'u',
        'e', ',', ' ', 'c', 'o', 'n', 'f', 'i', 'g', ')', '<Esc>' },
      initial_content = {
        'local buf = vim.api.nvim_create_buf(false, true)',
        'local config = {',
        '  relative = "editor",',
        '  width = 60,',
        '  height = 20,',
        '  col = 10,',
        '  row = 5,',
        '  border = "rounded",',
        '}',
      },
      initial_cursor = { 9, 0 },
    },
  },

  exercises = {
    {
      instruction = 'Write a Lua function that creates a scratch floating buffer and opens it as a '
        .. 'centered floating window. Fill in the function body so it creates a buffer with '
        .. '`nvim_create_buf(false, true)`, calculates centered position, and calls `nvim_open_win()`.',
      initial_content = {
        'local function open_float()',
        '  local buf = vim.api.nvim_create_buf(false, true)',
        '  local width = 60',
        '  local height = 20',
        '',
        '',
        '',
        'end',
      },
      initial_cursor = { 5, 0 },
      par = 200,
      hints = {
        'Calculate col as `math.floor((vim.o.columns - width) / 2)` for horizontal centering.',
        'Calculate row as `math.floor((vim.o.lines - height) / 2)` for vertical centering.',
        'Call `vim.api.nvim_open_win(buf, true, { relative = "editor", width = width, height = height, col = col, row = row, border = "rounded" })`.',
      },
      validation = {
        { type = 'regex_match', pattern = 'nvim_create_buf%(false,%s*true%)' },
        { type = 'regex_match', pattern = 'nvim_open_win%(' },
        { type = 'regex_match', pattern = 'relative%s*=%s*"editor"' },
        { type = 'regex_match', pattern = 'border%s*=' },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Override `vim.ui.select` with a custom implementation that uses a floating window. '
        .. 'Write the assignment so that `vim.ui.select` is replaced with a function that receives '
        .. '`items`, `opts`, and `on_choice` and calls `on_choice` with the first item.',
      initial_content = {
        '-- Override vim.ui.select with a custom floating picker',
        '',
      },
      initial_cursor = { 2, 0 },
      par = 80,
      hints = {
        'Assign a function to `vim.ui.select` with parameters `items, opts, on_choice`.',
        'Inside the function, call `on_choice(items[1], 1)` to select the first item.',
        'Example: `vim.ui.select = function(items, opts, on_choice) ... end`',
      },
      validation = {
        { type = 'regex_match', pattern = 'vim%.ui%.select%s*=' },
        { type = 'regex_match', pattern = 'function%s*%(items' },
        { type = 'regex_match', pattern = 'on_choice%(' },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Override `vim.ui.input` with a custom implementation. Write the assignment so that '
        .. '`vim.ui.input` is replaced with a function that receives `opts` and `on_confirm`, '
        .. 'uses `vim.fn.input()` to get user text, and passes it to `on_confirm`.',
      initial_content = {
        '-- Override vim.ui.input with a custom prompt',
        '',
      },
      initial_cursor = { 2, 0 },
      par = 110,
      hints = {
        'Assign a function to `vim.ui.input` with parameters `opts, on_confirm`.',
        'Use `local text = vim.fn.input(opts.prompt or "Input: ")` to get the text.',
        'Pass the result to `on_confirm(text)` and close with `end`.',
      },
      validation = {
        { type = 'regex_match', pattern = 'vim%.ui%.input%s*=' },
        { type = 'regex_match', pattern = 'function%s*%(opts' },
        { type = 'regex_match', pattern = 'on_confirm%(' },
        { type = 'regex_match', pattern = 'vim%.fn%.input%(' },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Write a helper function `close_float(win)` that safely closes a floating window. '
        .. 'Check if the window is valid with `nvim_win_is_valid()` before closing it with '
        .. '`nvim_win_close()`, and also delete the associated buffer.',
      initial_content = {
        '--- Safely close a floating window and its buffer.',
        '---@param win integer window handle',
        '',
      },
      initial_cursor = { 3, 0 },
      par = 210,
      hints = {
        'Start with `local function close_float(win)` then open an `if` block.',
        'Check `vim.api.nvim_win_is_valid(win)` before doing anything.',
        'Inside: get buffer with `nvim_win_get_buf(win)`, close with `nvim_win_close(win, true)`, delete with `nvim_buf_delete(buf, { force = true })`.',
      },
      validation = {
        { type = 'regex_match', pattern = 'function%s+close_float%(' },
        { type = 'regex_match', pattern = 'nvim_win_is_valid%(' },
        { type = 'regex_match', pattern = 'nvim_win_close%(' },
        { type = 'regex_match', pattern = 'nvim_buf_delete%(' },
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { 'nvim_open_win()', 'nvim_create_buf()', 'vim.ui.select()', 'vim.ui.input()' },
  xp_base = 140,

  summary = {
    text = 'Floating windows are the building blocks of modern Neovim UIs. The `nvim_open_win()` API '
      .. 'gives you full control over position, size, and borders. Meanwhile, `vim.ui.select()` and '
      .. '`vim.ui.input()` provide standardized UI entry points that plugins can override, letting you '
      .. 'swap in Telescope, fzf-lua, or your own floating implementation. Always remember to clean up '
      .. 'floating windows and their buffers to avoid resource leaks.',
    key_takeaways = {
      '`nvim_open_win()` creates floating windows with flexible positioning and borders',
      '`vim.ui.select()` and `vim.ui.input()` are overridable UI hooks used across the ecosystem',
      'Always validate window handles before closing to avoid errors',
      'Floating windows need explicit cleanup unlike regular splits',
    },
    next_lesson = '11.10',
  },
}
