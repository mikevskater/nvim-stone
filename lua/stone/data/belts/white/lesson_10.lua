-- stone/data/belts/white/lesson_10.lua
-- Lesson 1.10: Searching Basics — / ? n N * #

return {
  id = '1.10',
  belt = 1,
  lesson = 10,
  title = 'Searching Basics',
  belt_name = 'white',
  estimated_minutes = 4,
  concepts = { 'forward-search', 'backward-search', 'n-next', 'N-prev', 'star-search', 'hash-search' },

  intro = {
    text = '`/pattern` searches forward, `?pattern` searches backward. `n` repeats, `N` reverses. `*` searches for the word under cursor forward, `#` backward.',
    key_takeaways = {
      '`/word<CR>` searches forward; `?word<CR>` searches backward',
      '`n` goes to next match; `N` goes to previous',
      '`*` and `#` search for the word under cursor',
    },
  },

  exercises = {
    {
      instruction = "Your cursor is on line 1. Use `/error` and press Enter to jump to the first occurrence of 'error'.",
      initial_content = {
        'function validate(input)',
        '  if not input then',
        '    local msg = "missing input"',
        '    log.warn(msg)',
        '    return nil, error(msg)',
        '  end',
        '  return true',
        'end',
      },
      initial_cursor = { 1, 0 },
      par = 7,
      hints = {
        "Type `/error` then press Enter to search forward.",
        "The cursor will land on the first 'error' it finds.",
      },
      validation = {
        { type = 'cursor_position', expected = { row = 5, col = 16 } },
      },
    },
    {
      instruction = "Your cursor is on 'config' at line 7. Press `*` to search forward for the next 'config'.",
      initial_content = {
        'local M = {}',
        '',
        'M.defaults = {',
        '  timeout = 5000,',
        '  retries = 3,',
        '}',
        'function M.setup(config)',
        '  M.config = vim.tbl_deep_extend("force", M.defaults, config or {})',
        '  if M.config.timeout < 0 then',
        '    M.config.timeout = 0',
        '  end',
        'end',
      },
      initial_cursor = { 7, 18 },
      par = 1,
      hints = {
        "`*` searches forward for the whole word under the cursor.",
      },
      validation = {
        { type = 'cursor_position', expected = { row = 8, col = 4 } },
      },
    },
  },

  keys_introduced = { '/', '?', 'n', 'N', '*', '#' },
  xp_base = 100,

  summary = {
    text = 'Searching is your long-range navigation tool.',
    key_takeaways = {
      '`/pattern` + Enter is the primary search; `n`/`N` cycle results',
      '`*` on a word searches forward for it; `#` searches backward',
    },
    next_lesson = '1.11',
  },
}
