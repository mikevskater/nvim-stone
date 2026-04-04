-- stone/data/belts/diamond/lesson_14.lua
-- Lesson 11.14: Real Scenario: Custom Tooling (Capstone)

return {
  id = '11.14',
  belt = 11,
  lesson = 14,
  title = 'Real Scenario: Custom Tooling',
  belt_name = 'diamond',
  estimated_minutes = 12,
  concepts = { 'user-commands', 'command-handlers', 'plugin-configuration', 'custom-tooling' },

  intro = {
    text = 'The ultimate Diamond Belt skill is building your own Neovim tooling. In this '
      .. 'grand finale you will write a complete small plugin from scratch: a user command '
      .. 'with a handler function, configurable options, and practical automation. '
      .. 'You will use `vim.api.nvim_create_user_command()` to register commands, write the '
      .. 'Lua handler that powers them, and add a `setup()` function for user configuration. '
      .. 'This is the pattern behind every modern Neovim plugin — and now you can build your own.',
    key_takeaways = {
      '`vim.api.nvim_create_user_command(name, fn, opts)` registers a custom Ex command',
      'Handler functions receive a single table with `args`, `bang`, `fargs`, and `range` fields',
      'A `setup(opts)` function with `vim.tbl_deep_extend` is the standard configuration pattern',
      'Combining user commands with Neovim APIs lets you automate any repetitive task',
      'This pattern is the foundation of every Lua-based Neovim plugin',
    },
    demo = {
      description = 'Watch creating a user command that counts lines in the current buffer.',
      keystrokes = { 'o', 'v', 'i', 'm', '.', 'a', 'p', 'i', '.', 'n', 'v', 'i', 'm', '_', 'c', 'r', 'e', 'a', 't', 'e', '_', 'u', 's', 'e', 'r', '_', 'c', 'o', 'm', 'm', 'a', 'n', 'd', '(', '"', 'L', 'i', 'n', 'e', 'C', 'o', 'u', 'n', 't', '"', ',', ' ', 'f', 'u', 'n', 'c', 't', 'i', 'o', 'n', '(', ')', '<CR>', '<Esc>' },
      initial_content = {
        '-- A simple line-counting command',
        'local M = {}',
      },
      initial_cursor = { 2, 0 },
    },
  },

  exercises = {
    {
      instruction = 'Create the configuration module for a "ScratchPad" plugin. Replace the `-- TODO` '
        .. 'on line 14 with a `vim.tbl_deep_extend` call that merges user options with defaults: '
        .. '`M.config = vim.tbl_deep_extend("force", M.defaults, opts or {})`.',
      initial_content = {
        'local M = {}',
        '',
        'M.defaults = {',
        '  filetype = "markdown",',
        '  split = "vertical",',
        '  width = 60,',
        '}',
        '',
        'M.config = vim.deepcopy(M.defaults)',
        '',
        '--- Configure the ScratchPad plugin.',
        '--- @param opts table|nil User configuration overrides',
        'function M.setup(opts)',
        '  -- TODO: merge user opts with defaults',
        'end',
        '',
        'return M',
      },
      initial_cursor = { 14, 0 },
      par = 68,
      hints = {
        'Delete the TODO line with `cc` to change the entire line.',
        'Type: `  M.config = vim.tbl_deep_extend("force", M.defaults, opts or {})` then press `<Esc>`.',
        '`vim.tbl_deep_extend("force", ...)` deep-merges tables with later values taking priority.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local M = {}',
          '',
          'M.defaults = {',
          '  filetype = "markdown",',
          '  split = "vertical",',
          '  width = 60,',
          '}',
          '',
          'M.config = vim.deepcopy(M.defaults)',
          '',
          '--- Configure the ScratchPad plugin.',
          '--- @param opts table|nil User configuration overrides',
          'function M.setup(opts)',
          '  M.config = vim.tbl_deep_extend("force", M.defaults, opts or {})',
          'end',
          '',
          'return M',
        } },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Write the handler function for the ScratchPad command. Replace the `-- TODO` '
        .. 'on line 4 with: `vim.cmd(config.split .. " new")` to open a new split, and replace '
        .. 'the `-- TODO` on line 5 with: `vim.bo.filetype = config.filetype` to set the filetype.',
      initial_content = {
        'local config = require("scratchpad.config").config',
        '',
        'local function open_scratch()',
        '  -- TODO: open a new split using config.split',
        '  -- TODO: set the buffer filetype from config',
        '  vim.bo.buftype = "nofile"',
        '  vim.bo.bufhidden = "wipe"',
        '  vim.bo.swapfile = false',
        '  local buf = vim.api.nvim_get_current_buf()',
        '  vim.api.nvim_buf_set_lines(buf, 0, -1, false, {',
        '    "# Scratch Pad",',
        '    "",',
        '    "Type your notes here...",',
        '  })',
        'end',
        '',
        'return { open = open_scratch }',
      },
      initial_cursor = { 4, 0 },
      par = 74,
      hints = {
        'On line 4, use `cc` to change the line, then type: `  vim.cmd(config.split .. " new")` and press `<Esc>`.',
        'Move to line 5 with `j`, use `cc`, then type: `  vim.bo.filetype = config.filetype` and press `<Esc>`.',
        '`vim.cmd("vertical new")` opens a vertical split with a new buffer.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local config = require("scratchpad.config").config',
          '',
          'local function open_scratch()',
          '  vim.cmd(config.split .. " new")',
          '  vim.bo.filetype = config.filetype',
          '  vim.bo.buftype = "nofile"',
          '  vim.bo.bufhidden = "wipe"',
          '  vim.bo.swapfile = false',
          '  local buf = vim.api.nvim_get_current_buf()',
          '  vim.api.nvim_buf_set_lines(buf, 0, -1, false, {',
          '    "# Scratch Pad",',
          '    "",',
          '    "Type your notes here...",',
          '  })',
          'end',
          '',
          'return { open = open_scratch }',
        } },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Register the user command. Replace the `-- TODO` on line 7 with a '
        .. '`vim.api.nvim_create_user_command` call that creates a `:ScratchPad` command. It should '
        .. 'call `pad.open` with no arguments and have `{ desc = "Open a scratch pad buffer" }` '
        .. 'as options.',
      initial_content = {
        'local config = require("scratchpad.config")',
        'local pad = require("scratchpad.pad")',
        '',
        '--- Initialize the ScratchPad plugin.',
        '--- @param opts table|nil',
        'local function setup(opts)',
        '  config.setup(opts)',
        '  -- TODO: create the :ScratchPad user command',
        'end',
        '',
        'return { setup = setup }',
      },
      initial_cursor = { 8, 0 },
      par = 97,
      hints = {
        'Delete the TODO line with `cc` to replace it.',
        'Type: `  vim.api.nvim_create_user_command("ScratchPad", pad.open, { desc = "Open a scratch pad buffer" })`',
        'The three arguments are: command name (string), handler (function), and options (table).',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local config = require("scratchpad.config")',
          'local pad = require("scratchpad.pad")',
          '',
          '--- Initialize the ScratchPad plugin.',
          '--- @param opts table|nil',
          'local function setup(opts)',
          '  config.setup(opts)',
          '  vim.api.nvim_create_user_command("ScratchPad", pad.open, { desc = "Open a scratch pad buffer" })',
          'end',
          '',
          'return { setup = setup }',
        } },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Grand finale: add a `:ScratchPadClear` command with a bang option. Replace the '
        .. '`-- TODO` on line 20 with the command registration. The command should call the `clear` '
        .. 'function, accept a bang (`!`), and include a description. The full line should be: '
        .. '`vim.api.nvim_create_user_command("ScratchPadClear", clear, { bang = true, desc = "Clear the scratch pad" })`.',
      initial_content = {
        'local pad = require("scratchpad.pad")',
        '',
        'local function clear(opts)',
        '  local buf = pad.get_scratch_buf()',
        '  if not buf then',
        '    vim.notify("No scratch pad open", vim.log.levels.WARN)',
        '    return',
        '  end',
        '  if not opts.bang then',
        '    local choice = vim.fn.confirm("Clear scratch pad?", "&Yes\\n&No", 2)',
        '    if choice ~= 1 then return end',
        '  end',
        '  vim.api.nvim_buf_set_lines(buf, 0, -1, false, {',
        '    "# Scratch Pad",',
        '    "",',
        '    "Type your notes here...",',
        '  })',
        'end',
        '',
        '-- TODO: register the :ScratchPadClear command with bang support',
      },
      initial_cursor = { 20, 0 },
      par = 102,
      hints = {
        'Delete the TODO line with `cc` to replace it.',
        'Type: `vim.api.nvim_create_user_command("ScratchPadClear", clear, { bang = true, desc = "Clear the scratch pad" })`',
        'The `bang = true` option allows users to run `:ScratchPadClear!` to skip the confirmation prompt.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local pad = require("scratchpad.pad")',
          '',
          'local function clear(opts)',
          '  local buf = pad.get_scratch_buf()',
          '  if not buf then',
          '    vim.notify("No scratch pad open", vim.log.levels.WARN)',
          '    return',
          '  end',
          '  if not opts.bang then',
          '    local choice = vim.fn.confirm("Clear scratch pad?", "&Yes\\n&No", 2)',
          '    if choice ~= 1 then return end',
          '  end',
          '  vim.api.nvim_buf_set_lines(buf, 0, -1, false, {',
          '    "# Scratch Pad",',
          '    "",',
          '    "Type your notes here...",',
          '  })',
          'end',
          '',
          'vim.api.nvim_create_user_command("ScratchPadClear", clear, { bang = true, desc = "Clear the scratch pad" })',
        } },
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { 'nvim_create_user_command', 'vim.tbl_deep_extend', 'vim.bo', 'vim.cmd("split")' },
  xp_base = 160,

  summary = {
    text = 'You have built a complete Neovim plugin from scratch — configuration with defaults '
      .. 'and user overrides, a handler function that opens buffers and sets options, and user '
      .. 'commands registered with the Neovim API. This is the exact pattern used by every modern '
      .. 'Lua plugin: `setup()` for configuration, `nvim_create_user_command()` for commands, and '
      .. 'Neovim APIs like `vim.cmd`, `vim.bo`, and `vim.api` for the actual work. The Diamond '
      .. 'Belt is complete — you now have the skills to extend Neovim itself.',
    key_takeaways = {
      '`vim.tbl_deep_extend("force", defaults, opts)` is the standard config merge pattern',
      '`vim.api.nvim_create_user_command(name, fn, opts)` registers custom Ex commands',
      'Handler functions receive a table with `args`, `bang`, `fargs`, and `range`',
      '`vim.bo` sets buffer-local options, `vim.cmd` runs Ex commands from Lua',
      'The setup/command/handler pattern is the foundation of all Lua Neovim plugins',
    },
    next_lesson = nil,
  },
}
