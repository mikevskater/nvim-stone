-- stone/data/belts/white/lesson_07.lua
-- Lesson 1.7: Word Motions — w b e ge W B E gE

return {
  id = '1.7',
  belt = 1,
  lesson = 7,
  title = 'Word Motions',
  belt_name = 'white',
  estimated_minutes = 4,
  concepts = { 'w-motion', 'b-motion', 'e-motion', 'ge-motion', 'W-motion', 'B-motion' },

  intro = {
    text = 'Word motions are the bread and butter of fast horizontal navigation. Lowercase `w`, `b`, `e`, `ge` move by "small" words (delimited by punctuation and whitespace). Uppercase `W`, `B`, `E`, `gE` move by "big" WORDS (delimited only by whitespace).',
    key_takeaways = {
      '`w` jumps to the start of the next word; `b` jumps back',
      '`e` moves to the end of the current/next word; `ge` moves back to the end of the previous word',
      'Uppercase versions treat any non-whitespace as a single WORD',
    },
  },

  exercises = {
    {
      instruction = "Your cursor is on 'local'. Use `w` to move forward word-by-word until your cursor lands on 'calculate' (the function name).",
      initial_content = { 'local function calculate_total(price, tax_rate)' },
      initial_cursor = { 1, 0 },
      par = 2,
      hints = {
        "Press `w` to jump to the next word boundary.",
        "Each `w` skips to the start of the next word.",
      },
      validation = {
        { type = 'cursor_position', expected = { row = 1, col = 15 } },
      },
    },
    {
      instruction = "Your cursor is at the end of the line. Use `b` to move back until your cursor is on 'config'.",
      initial_content = { 'vim.api.nvim_set_option("filetype", config.lang)' },
      initial_cursor = { 1, 42 },
      par = 3,
      hints = {
        "Press `b` to jump backwards to the previous word start.",
        "Punctuation like `.` counts as a word boundary for small-word motion.",
      },
      validation = {
        { type = 'cursor_position', expected = { row = 1, col = 36 } },
      },
    },
    {
      instruction = "Your cursor is on 'self'. Use `e` repeatedly to land on the end of 'width'.",
      initial_content = { 'self.frame.width = opts.max_width or 80' },
      initial_cursor = { 1, 0 },
      par = 4,
      hints = {
        "`e` moves to the end of the current or next word.",
        "Each press lands on the last character of successive words.",
      },
      validation = {
        { type = 'cursor_position', expected = { row = 1, col = 15 } },
      },
    },
    {
      instruction = "Your cursor is on 'data'. Use `W` (big WORD) to jump to 'format' — big WORD motion ignores slashes.",
      initial_content = { 'local path = data/users/export format_csv(path)' },
      initial_cursor = { 1, 13 },
      par = 2,
      hints = {
        "`W` moves to the next WORD (separated only by whitespace).",
        "Small `w` would stop at each `/`, but `W` skips over them.",
      },
      validation = {
        { type = 'cursor_position', expected = { row = 1, col = 31 } },
      },
    },
  },

  keys_introduced = { 'w', 'b', 'e', 'ge', 'W', 'B', 'E', 'gE' },
  xp_base = 100,

  summary = {
    text = 'Small-word motions stop at punctuation — great for code. Big-WORD motions blast through everything except whitespace — perfect for paths and URLs.',
    key_takeaways = {
      'Use `w`/`b` for precise word-level movement',
      'Use `W`/`B` to skip punctuation-heavy tokens',
      '`e`/`ge` target word endings instead of beginnings',
    },
    next_lesson = '1.8',
  },
}
