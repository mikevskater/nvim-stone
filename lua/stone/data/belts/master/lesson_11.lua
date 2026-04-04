-- stone/data/belts/master/lesson_11.lua
-- Lesson 12.11: Debugging Vim Itself

return {
  id = '12.11',
  belt = 12,
  lesson = 11,
  title = 'Debugging Vim Itself',
  belt_name = 'master',
  estimated_minutes = 11,
  concepts = { 'verbose-map', 'scriptnames', 'profile', 'messages', 'vim-debugging', 'checkhealth' },

  intro = {
    text = 'When your Neovim config breaks — and it will — you need diagnostic tools to find the cause. '
      .. '`:verbose map <key>` reveals which file defined a mapping and at what line, instantly '
      .. 'resolving "who stole my keybinding?" mysteries. `:scriptnames` lists every Lua and VimScript '
      .. 'file that has been sourced, in order, so you can see exactly what loaded. `:profile` lets you '
      .. 'measure execution time to hunt down startup bottlenecks or slow autocommands. `:messages` '
      .. 'shows the message history including errors you might have missed. Together, these commands '
      .. 'form a complete debugging toolkit for when plugins conflict, mappings vanish, or startup '
      .. 'takes too long.',
    key_takeaways = {
      '`:verbose map <key>` shows where a mapping was defined (file and line number)',
      '`:scriptnames` lists all sourced files in load order — helps identify plugin load issues',
      '`:profile start <file>` followed by `:profile func *` enables profiling of all functions',
      '`:messages` shows the recent message/error log; `:messages clear` resets it',
      '`:checkhealth` runs diagnostic checks for Neovim and installed plugins',
    },
    demo = {
      description = 'Watch a verbose map command reveal the source file of a keybinding.',
      keystrokes = { ':', 'v', 'e', 'r', 'b', 'o', 's', 'e', ' ', 'n', 'm', 'a', 'p',
        ' ', '<', 'l', 'e', 'a', 'd', 'e', 'r', '>', 'f', 'f', '<CR>' },
      initial_content = {
        '-- Your config has a mysterious mapping on <leader>ff.',
        '-- Use :verbose nmap <leader>ff to find its origin.',
        '',
        '-- Output will look like:',
        '-- n  <Space>ff     <Cmd>Telescope find_files<CR>',
        '--         Last set from ~/.config/nvim/lua/keymaps.lua line 42',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'Write a Lua function `debug_mapping(mode, lhs)` that uses `vim.api.nvim_exec2()` '
        .. 'to run `:verbose <mode>map <lhs>` and returns the output string. This lets you '
        .. 'programmatically inspect where any mapping was defined.',
      initial_content = {
        '--- Inspect the origin of a keymap.',
        '---@param mode string e.g. "n", "v", "i"',
        '---@param lhs string the left-hand side of the mapping',
        '---@return string output the verbose map output',
        '',
        '',
      },
      initial_cursor = { 5, 0 },
      par = 120,
      hints = {
        'Define `local function debug_mapping(mode, lhs)`.',
        'Build the command: `"verbose " .. mode .. "map " .. lhs`.',
        'Call `vim.api.nvim_exec2(cmd, { output = true })` and return the `.output` field.',
      },
      validation = {
        { type = 'regex_match', pattern = 'function%s+debug_mapping%(' },
        { type = 'regex_match', pattern = 'verbose' },
        { type = 'regex_match', pattern = 'nvim_exec2%(' },
        { type = 'regex_match', pattern = 'output%s*=%s*true' },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Write a function `slow_plugins()` that captures the output of `:scriptnames`, '
        .. 'splits it into lines, and returns the list. This is useful for seeing which files '
        .. 'were loaded during startup.',
      initial_content = {
        '--- Get a list of all sourced script files.',
        '---@return string[] lines each line from :scriptnames output',
        '',
        '',
      },
      initial_cursor = { 3, 0 },
      par = 110,
      hints = {
        'Define `local function slow_plugins()`.',
        'Use `vim.api.nvim_exec2("scriptnames", { output = true })` to capture output.',
        'Split with `vim.split(result.output, "\\n", { trimempty = true })` and return the table.',
      },
      validation = {
        { type = 'regex_match', pattern = 'function%s+slow_plugins%(' },
        { type = 'regex_match', pattern = 'scriptnames' },
        { type = 'regex_match', pattern = 'nvim_exec2%(' },
        { type = 'regex_match', pattern = 'vim%.split%(' },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Write a function `show_recent_errors()` that captures `:messages`, filters lines '
        .. 'containing "Error" or "E%d+" patterns, and returns them as a list. This helps '
        .. 'surface errors that scrolled past during startup.',
      initial_content = {
        '--- Extract recent error messages from the Neovim message log.',
        '---@return string[] errors lines containing errors',
        '',
        '',
      },
      initial_cursor = { 3, 0 },
      par = 150,
      hints = {
        'Define `local function show_recent_errors()`.',
        'Capture output with `vim.api.nvim_exec2("messages", { output = true })`.',
        'Split into lines and filter with `vim.tbl_filter()` checking for "Error" or "E%d+".',
        'Use `string.match(line, "Error") or string.match(line, "E%d+")` as the filter predicate.',
      },
      validation = {
        { type = 'regex_match', pattern = 'function%s+show_recent_errors%(' },
        { type = 'regex_match', pattern = 'messages' },
        { type = 'regex_match', pattern = 'nvim_exec2%(' },
        { type = 'regex_match', pattern = 'tbl_filter' },
        { type = 'regex_match', pattern = 'Error' },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Write a startup profiling snippet that enables profiling to a file, profiles all '
        .. 'functions, then provides a function to stop profiling and open the results. Use '
        .. '`vim.cmd` to run the `:profile` commands.',
      initial_content = {
        '-- Startup profiling utility',
        'local M = {}',
        '',
        '--- Start profiling all functions to a file.',
        '---@param output_file? string defaults to "profile.log"',
        '',
        '',
        '',
        '',
        '--- Stop profiling and open the results in a new buffer.',
        '',
        '',
        '',
        '',
        'return M',
      },
      initial_cursor = { 6, 0 },
      par = 170,
      hints = {
        'Define `function M.start(output_file)` with a default: `output_file = output_file or "profile.log"`.',
        'Inside start: `vim.cmd("profile start " .. output_file)` then `vim.cmd("profile func *")`.',
        'Define `function M.stop()` that runs `vim.cmd("profile stop")` then opens the file.',
        'Open with `vim.cmd("edit " .. output_file)` or `vim.cmd("split profile.log")`.',
      },
      validation = {
        { type = 'regex_match', pattern = 'function%s+M%.start%(' },
        { type = 'regex_match', pattern = 'function%s+M%.stop%(' },
        { type = 'regex_match', pattern = 'profile start' },
        { type = 'regex_match', pattern = 'profile func' },
        { type = 'regex_match', pattern = 'profile stop' },
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { ':verbose map', ':scriptnames', ':profile', ':messages', ':checkhealth' },
  xp_base = 145,

  summary = {
    text = 'Debugging Neovim is a skill unto itself. When a mapping disappears, `:verbose map` tells you '
      .. 'exactly which plugin overwrote it. When startup feels slow, `:profile` and `:scriptnames` '
      .. 'reveal which files take the longest to load. When something silently fails, `:messages` '
      .. 'holds the evidence. These are not exotic commands — they are everyday tools for anyone '
      .. 'maintaining a non-trivial config. Combined with `:checkhealth`, you have a complete '
      .. 'diagnostic workflow that can resolve most configuration issues in minutes rather than hours.',
    key_takeaways = {
      '`:verbose map` is the fastest way to find which plugin or file defined a mapping',
      '`:scriptnames` shows load order — essential for debugging require/source issues',
      '`:profile start` + `:profile func *` identifies slow functions and scripts',
      '`:messages` is your error log — check it whenever something seems wrong',
    },
    next_lesson = '12.12',
  },
}
