-- stone/data/belts/white/lesson_08.lua
-- Lesson 1.8: Line Navigation — 0 ^ $ g_

return {
  id = '1.8',
  belt = 1,
  lesson = 8,
  title = 'Line Navigation',
  belt_name = 'white',
  estimated_minutes = 3,
  concepts = { '0-motion', 'caret-motion', 'dollar-motion', 'g_-motion' },

  intro = {
    text = '`0` goes to column 1, `^` goes to the first non-blank character, and `$` goes to the end. `g_` goes to the last non-blank character.',
    key_takeaways = {
      '`0` moves to column 0; `^` moves to the first non-whitespace character',
      '`$` moves to the last character; `g_` moves to the last non-blank',
    },
  },

  exercises = {
    {
      instruction = "Your cursor is in the middle of an indented line. Press `0` to jump to column 0.",
      initial_content = { '    local result = compute(values, opts)' },
      initial_cursor = { 1, 21 },
      par = 1,
      hints = {
        "`0` always moves to the very first column.",
      },
      validation = {
        { type = 'cursor_position', expected = { row = 1, col = 0 } },
      },
    },
    {
      instruction = "Your cursor is at column 0. Press `^` to jump to the first non-blank character ('l' of 'local').",
      initial_content = { '    local result = compute(values, opts)' },
      initial_cursor = { 1, 0 },
      par = 1,
      hints = {
        "`^` skips leading whitespace.",
      },
      validation = {
        { type = 'cursor_position', expected = { row = 1, col = 4 } },
      },
    },
    {
      instruction = "Your cursor is on 'local'. Use `$` to jump to the end of the line.",
      initial_content = { '    local result = compute(values, opts)' },
      initial_cursor = { 1, 4 },
      par = 1,
      hints = {
        "`$` moves to the last character on the line.",
      },
      validation = {
        { type = 'cursor_position', expected = { row = 1, col = 39 } },
      },
    },
  },

  keys_introduced = { '0', '^', '$', 'g_' },
  xp_base = 100,

  summary = {
    text = '`^` is your go-to for jumping to the start of actual content on a line. `$` reaches the end.',
    key_takeaways = {
      '`^` is more useful than `0` because most code is indented',
      '`$` and `g_` differ when there is trailing whitespace',
    },
    next_lesson = '1.9',
  },
}
