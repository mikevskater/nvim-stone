-- stone/data/test_lessons.lua
-- Single-purpose: hardcoded test lessons for exercising the engine during Phase 0.
-- Dependencies: none

local M = {}

---@return table[] lessons
function M.get_lessons()
  return {
    -- Test Lesson 1: Basic cursor movement with 'j'
    {
      id = 'test.1',
      belt = 0,
      lesson = 1,
      title = 'Move Down with j',
      belt_name = 'white',
      estimated_minutes = 1,
      concepts = { 'cursor-movement', 'j-down' },

      intro = {
        text = "In Vim, 'j' moves the cursor down one line.",
        key_takeaways = { "'j' moves cursor down", "No arrow keys needed" },
      },

      exercises = {
        {
          instruction = "Move the cursor to line 3 using 'j'.",
          initial_content = {
            'Line one',
            'Line two',
            'Line three',
            'Line four',
          },
          initial_cursor = { 1, 0 },
          par = 2,
          hints = {
            "Press 'j' to move down one line.",
            "Press 'j' twice to reach line 3.",
          },
          validation = {
            { type = 'cursor_position', expected = { row = 3 } },
          },
        },
        {
          instruction = "Now move to the last line.",
          initial_content = {
            'Line one',
            'Line two',
            'Line three',
            'Line four',
          },
          initial_cursor = { 1, 0 },
          par = 3,
          hints = {
            "Press 'j' three times.",
            "Or use '3j' to jump 3 lines at once.",
          },
          validation = {
            { type = 'cursor_position', expected = { row = 4 } },
          },
        },
      },

      keys_introduced = { 'j' },
      xp_base = 50,

      summary = {
        text = "You learned to move down with 'j'.",
        key_takeaways = { "'j' moves cursor down one line", "Count prefix (3j) moves multiple lines" },
        next_lesson = 'test.2',
      },
    },

    -- Test Lesson 2: Delete a word with 'dw'
    {
      id = 'test.2',
      belt = 0,
      lesson = 2,
      title = 'Delete a Word with dw',
      belt_name = 'white',
      estimated_minutes = 2,
      concepts = { 'delete', 'dw-word' },

      intro = {
        text = "'dw' deletes from the cursor to the start of the next word.",
        key_takeaways = { "'dw' deletes a word forward", "'d' is the delete operator" },
      },

      exercises = {
        {
          instruction = "Delete the word 'bad' from the sentence.",
          initial_content = { 'This is a bad sentence.' },
          initial_cursor = { 1, 10 },
          par = 2,
          hints = {
            "Place cursor on 'bad' and press 'dw'.",
            "Cursor should already be on 'bad'. Just type 'dw'.",
          },
          validation = {
            { type = 'buffer_match', expected = { 'This is a sentence.' } },
          },
        },
      },

      keys_introduced = { 'd', 'w', 'dw' },
      xp_base = 75,

      summary = {
        text = "'dw' is your first operator+motion combo.",
        key_takeaways = { "'d' + motion deletes", "'w' targets to next word" },
        next_lesson = 'test.3',
      },
    },

    -- Test Lesson 3: Change text with 'cw'
    {
      id = 'test.3',
      belt = 0,
      lesson = 3,
      title = 'Change a Word with cw',
      belt_name = 'white',
      estimated_minutes = 2,
      concepts = { 'change', 'cw-word', 'insert-mode' },

      intro = {
        text = "'cw' deletes to the end of the word and enters insert mode.",
        key_takeaways = { "'cw' changes a word", "'c' is the change operator" },
      },

      exercises = {
        {
          instruction = "Change 'hello' to 'world' on line 1.",
          initial_content = { 'hello there', 'general kenobi' },
          initial_cursor = { 1, 0 },
          par = 8,
          filetype = 'text',
          hints = {
            "Type 'cw' to delete 'hello' and enter insert mode.",
            "Then type 'world' and press <Esc>.",
            "Full sequence: cwworld<Esc>",
          },
          validation = {
            { type = 'buffer_match', expected = { 'world there', 'general kenobi' } },
          },
        },
        {
          instruction = "Now change 'general' to 'hello' on line 2.",
          initial_content = { 'world there', 'general kenobi' },
          initial_cursor = { 2, 0 },
          par = 8,
          hints = {
            "Type 'cw' then 'hello' then <Esc>.",
          },
          validation = {
            { type = 'buffer_match', expected = { 'world there', 'hello kenobi' } },
          },
        },
      },

      keys_introduced = { 'c', 'cw' },
      xp_base = 100,

      summary = {
        text = "'cw' combines deletion and insert mode in one motion.",
        key_takeaways = { "'c' + motion changes text", "Enters insert mode automatically" },
        next_lesson = nil,
      },
    },
  }
end

return M
