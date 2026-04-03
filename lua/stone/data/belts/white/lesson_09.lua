-- stone/data/belts/white/lesson_09.lua
-- Lesson 1.9: File Navigation — gg G {n}G

return {
  id = '1.9',
  belt = 1,
  lesson = 9,
  title = 'File Navigation',
  belt_name = 'white',
  estimated_minutes = 3,
  concepts = { 'gg-motion', 'G-motion', 'nG-motion' },

  intro = {
    text = '`gg` goes to line 1, `G` goes to the last line, and `{n}G` goes to line n.',
    key_takeaways = {
      '`gg` = top of file, `G` = bottom of file',
      '`5G` or `:5<CR>` jumps to line 5',
    },
  },

  exercises = {
    {
      instruction = "Your cursor is on line 5. Press `gg` to jump to line 1.",
      initial_content = {
        'local M = {}',
        '',
        '--- Initialize the module',
        '--- @param opts table',
        'function M.setup(opts)',
        '  M.config = vim.tbl_deep_extend("force", defaults, opts or {})',
        '  M.state = { active = false }',
        'end',
        '',
        'return M',
      },
      initial_cursor = { 5, 0 },
      par = 2,
      hints = {
        "Press `gg` (two presses of g) to go to line 1.",
      },
      validation = {
        { type = 'cursor_position', expected = { row = 1, col = 0 } },
      },
    },
    {
      instruction = "Your cursor is on line 1. Press `G` to jump to the last line.",
      initial_content = {
        'local M = {}',
        '',
        '--- Initialize the module',
        '--- @param opts table',
        'function M.setup(opts)',
        '  M.config = vim.tbl_deep_extend("force", defaults, opts or {})',
        '  M.state = { active = false }',
        'end',
        '',
        'return M',
      },
      initial_cursor = { 1, 0 },
      par = 1,
      hints = {
        "Press `G` (uppercase) to go to the last line.",
      },
      validation = {
        { type = 'cursor_position', expected = { row = 10, col = 0 } },
      },
    },
    {
      instruction = "An error says line 6 has a bug. Use `6G` to jump directly there.",
      initial_content = {
        'local M = {}',
        '',
        '--- Initialize the module',
        '--- @param opts table',
        'function M.setup(opts)',
        '  M.config = vim.tbl_deep_extend("force", defaults, opts or {})',
        '  M.state = { active = false }',
        'end',
        '',
        'return M',
      },
      initial_cursor = { 1, 0 },
      par = 3,
      hints = {
        "Type `6G` — the number before `G` tells Vim which line to jump to.",
        "Alternatively, type `:6` and press Enter.",
      },
      validation = {
        { type = 'cursor_position', expected = { row = 6, col = 0 } },
      },
    },
  },

  keys_introduced = { 'gg', 'G', '{n}G', ':{n}' },
  xp_base = 100,

  summary = {
    text = 'You can now teleport anywhere in a file by line number.',
    key_takeaways = {
      '`gg` = top, `G` = bottom, `{n}G` = line n',
      'Essential when debugging — error messages include line numbers',
    },
    next_lesson = '1.10',
  },
}
