-- stone/data/belts/white.lua
-- White Belt lesson definitions (Belt 1: "First Steps")
-- Lessons 1.1 through 1.6 — survival mode: modes, movement, saving, inserting, deleting, undo

local M = {}

---Return all White Belt lesson definitions
---@return table[] lessons Array of lesson definition tables
function M.get_lessons()
  return {
    ------------------------------------------------------------------
    -- Lesson 1.1: The Two Worlds
    ------------------------------------------------------------------
    {
      id = '1.1',
      belt = 1,
      lesson = 1,
      title = 'The Two Worlds',
      belt_name = 'white',
      estimated_minutes = 3,
      concepts = { 'normal-mode', 'insert-mode', 'mode-switching' },

      intro = {
        text = 'Vim has two primary modes: Normal mode and Insert mode. '
          .. 'In Normal mode, every key is a command — you move, delete, copy, and paste. '
          .. 'In Insert mode, keys type text just like any other editor. '
          .. 'Press `i` to enter Insert mode, and `Esc` to return to Normal mode. '
          .. 'You will spend most of your time in Normal mode, dipping into Insert mode only to add text.',
        key_takeaways = {
          'Normal mode is for commands, Insert mode is for typing',
          'Press `i` to enter Insert mode',
          'Press `Esc` to return to Normal mode',
          'You start in Normal mode when you open a file',
        },
      },

      exercises = {
        {
          instruction = 'You are in Normal mode. Press `i` to enter Insert mode, then type "Hello" (without quotes) at the beginning of line 1.',
          initial_content = { '' },
          initial_cursor = { 1, 0 },
          par = 6,
          hints = {
            'Press `i` to enter Insert mode — the cursor should not move.',
            'Now type the word Hello.',
            'Optimal: `iHello`',
          },
          validation = {
            { type = 'buffer_match', expected = { 'Hello' } },
          },
          filetype = 'text',
        },
        {
          instruction = 'The buffer contains a sentence with a typo. Enter Insert mode with `i`, fix the word "wrld" to "world", then press `Esc` to return to Normal mode.',
          initial_content = { 'Hello, wrld!' },
          initial_cursor = { 1, 8 },
          par = 9,
          hints = {
            'Your cursor is on the "l" in "wrld". Press `i` to insert before the cursor.',
            'Type "o" to insert the missing letter, then press `Esc`.',
            'Optimal: `io<Esc>`',
          },
          validation = {
            { type = 'buffer_match', expected = { 'Hello, world!' } },
          },
          filetype = 'text',
        },
        {
          instruction = 'Practice switching modes: enter Insert mode, type "vim is powerful", then return to Normal mode. The cursor should end up on the last character you typed.',
          initial_content = { '' },
          initial_cursor = { 1, 0 },
          par = 16,
          hints = {
            'Press `i` to enter Insert mode.',
            'Type: vim is powerful',
            'Press `Esc` to go back to Normal mode.',
          },
          validation = {
            { type = 'buffer_match', expected = { 'vim is powerful' } },
          },
          filetype = 'text',
        },
      },

      keys_introduced = { 'i', '<Esc>' },
      xp_base = 100,

      summary = {
        text = 'You now know the most fundamental concept in Vim: there are two worlds. '
          .. 'Normal mode is your home base — you will always return here. '
          .. 'Insert mode is where you type, but you visit it briefly and leave.',
        key_takeaways = {
          '`i` enters Insert mode, `Esc` returns to Normal mode',
          'Normal mode is the default — always come back to it',
        },
        next_lesson = '1.2',
      },
    },

    ------------------------------------------------------------------
    -- Lesson 1.2: Moving Around
    ------------------------------------------------------------------
    {
      id = '1.2',
      belt = 1,
      lesson = 2,
      title = 'Moving Around',
      belt_name = 'white',
      estimated_minutes = 4,
      concepts = { 'hjkl-movement', 'cursor-navigation' },

      intro = {
        text = 'In Normal mode, `h` `j` `k` `l` move the cursor: '
          .. '`h` moves left, `j` moves down, `k` moves up, and `l` moves right. '
          .. 'These keys sit on the home row of a QWERTY keyboard, so your fingers never leave their resting position. '
          .. 'It feels strange at first, but within a day it becomes second nature.',
        key_takeaways = {
          '`h` = left, `j` = down, `k` = up, `l` = right',
          'These are on the home row — much faster than arrow keys',
          'You must be in Normal mode for hjkl to work',
        },
      },

      exercises = {
        {
          instruction = 'Move the cursor down to line 5 using `j`. Your cursor starts on line 1.',
          initial_content = {
            'Line one: the quick brown fox',
            'Line two: jumps over the lazy dog',
            'Line three: pack my box with five',
            'Line four: dozen liquor jugs',
            'Line five: the end of the passage',
          },
          initial_cursor = { 1, 0 },
          par = 4,
          hints = {
            'Press `j` to move down one line.',
            'Keep pressing `j` until you reach line 5.',
            'Optimal: `jjjj` (four presses of j)',
          },
          validation = {
            { type = 'cursor_position', expected = { row = 5 } },
          },
          filetype = 'text',
        },
        {
          instruction = 'Navigate to the word "treasure" on line 3, column 22. Use `j` to go down and `l` to go right.',
          initial_content = {
            'The old map showed a path',
            'through the dark forest and',
            'finally revealed the treasure',
            'buried beneath the ancient oak.',
          },
          initial_cursor = { 1, 0 },
          par = 23,
          hints = {
            'First press `j` twice to reach line 3.',
            'Then press `l` repeatedly to reach column 22.',
            'Optimal: `jj` then `l` 21 times to reach the "t" in "treasure"',
          },
          validation = {
            { type = 'cursor_position', expected = { row = 3, col = 22 } },
          },
          filetype = 'text',
        },
        {
          instruction = 'Starting from line 4, move up to line 1 using `k`, then move right to column 10 using `l`.',
          initial_content = {
            'function greet(name)',
            '  local msg = "Hello"',
            '  print(msg .. name)',
            'end',
          },
          initial_cursor = { 4, 0 },
          par = 13,
          hints = {
            'Press `k` three times to reach line 1.',
            'Press `l` ten times to reach column 10.',
            'Optimal: `kkk` then `llllllllll`',
          },
          validation = {
            { type = 'cursor_position', expected = { row = 1, col = 10 } },
          },
          filetype = 'lua',
        },
      },

      keys_introduced = { 'h', 'j', 'k', 'l' },
      xp_base = 100,

      summary = {
        text = 'You can now navigate without ever touching the arrow keys. '
          .. 'This might feel slow right now, but hjkl is the foundation of Vim speed. '
          .. 'Later you will learn motions that jump words, sentences, and entire paragraphs.',
        key_takeaways = {
          '`h` left, `j` down, `k` up, `l` right',
          'Stay in Normal mode to navigate',
        },
        next_lesson = '1.3',
      },
    },

    ------------------------------------------------------------------
    -- Lesson 1.3: Saving & Quitting
    ------------------------------------------------------------------
    {
      id = '1.3',
      belt = 1,
      lesson = 3,
      title = 'Saving & Quitting',
      belt_name = 'white',
      estimated_minutes = 3,
      concepts = { 'command-mode', 'save-file', 'quit-vim' },

      intro = {
        text = 'To save or quit, you use Command-line mode. Press `:` in Normal mode to open the command line at the bottom of the screen. '
          .. 'The essential commands are: `:w` (write/save), `:q` (quit), `:wq` (save and quit), and `:q!` (force quit without saving). '
          .. 'Two Normal-mode shortcuts exist: `ZZ` saves and quits, `ZQ` quits without saving. '
          .. 'In this lesson we will practice typing these commands. The sandbox will intercept them so nothing actually closes.',
        key_takeaways = {
          '`:w` saves the file',
          '`:q` quits (fails if unsaved changes exist)',
          '`:wq` saves and quits',
          '`:q!` force-quits without saving',
          '`ZZ` = `:wq`, `ZQ` = `:q!`',
        },
      },

      exercises = {
        {
          instruction = 'This file has been modified. Practice saving by adding the text "saved" on line 2. This simulates what you would do before typing `:w`.',
          initial_content = {
            'server:',
            '  port: 8080',
            '  host: localhost',
          },
          initial_cursor = { 2, 0 },
          par = 10,
          hints = {
            'Press `o` to open a new line below and enter Insert mode.',
            'Type "  status: saved" and press `Esc`.',
            'In real usage, you would then type `:w` to write the file.',
          },
          validation = {
            { type = 'buffer_match', expected = {
              'server:',
              '  port: 8080',
              '  status: saved',
              '  host: localhost',
            } },
          },
          filetype = 'yaml',
        },
        {
          instruction = 'Type the command `:wq` followed by Enter. The sandbox will catch it. This is how you save and quit in one step.',
          initial_content = {
            'This file is ready to save.',
            'Type :wq to write and quit.',
          },
          initial_cursor = { 1, 0 },
          par = 4,
          hints = {
            'Press `:` to enter Command-line mode.',
            'Type `wq` and press Enter.',
            'Optimal: `:wq<Enter>`',
          },
          validation = {
            { type = 'buffer_match', expected = {
              'This file is ready to save.',
              'Type :wq to write and quit.',
            } },
          },
          filetype = 'text',
        },
        {
          instruction = 'Sometimes you want to abandon your changes. Add the word "mistake" at the end of line 1, then undo it with `u`. This is what you would do instead of `:q!` — revert and keep working.',
          initial_content = {
            'The server config looks correct.',
            'No changes needed here.',
          },
          initial_cursor = { 1, 0 },
          par = 12,
          hints = {
            'Press `A` to append at end of line 1, type " mistake", press `Esc`.',
            'Then press `u` to undo the change.',
            'The buffer should be back to its original state.',
          },
          validation = {
            { type = 'buffer_match', expected = {
              'The server config looks correct.',
              'No changes needed here.',
            } },
          },
          filetype = 'text',
        },
      },

      keys_introduced = { ':w', ':q', ':wq', ':q!', 'ZZ', 'ZQ' },
      xp_base = 100,

      summary = {
        text = 'You now know how to save and quit — the commands that have trapped countless beginners. '
          .. 'Remember: `:wq` to save and leave, `:q!` to abandon changes. '
          .. 'In Normal mode, `ZZ` and `ZQ` are the quick equivalents.',
        key_takeaways = {
          '`:w` write, `:q` quit, `:wq` both, `:q!` force quit',
          '`ZZ` = save+quit, `ZQ` = quit without saving',
        },
        next_lesson = '1.4',
      },
    },

    ------------------------------------------------------------------
    -- Lesson 1.4: Inserting Text Everywhere
    ------------------------------------------------------------------
    {
      id = '1.4',
      belt = 1,
      lesson = 4,
      title = 'Inserting Text Everywhere',
      belt_name = 'white',
      estimated_minutes = 4,
      concepts = { 'insert-before', 'insert-after', 'open-line', 'insert-bol', 'insert-eol' },

      intro = {
        text = 'You already know `i` enters Insert mode before the cursor. But Vim offers six ways to start inserting: '
          .. '`i` inserts before the cursor, `a` inserts after the cursor, '
          .. '`o` opens a new line below, `O` opens a new line above, '
          .. '`I` inserts at the first non-blank character of the line, '
          .. 'and `A` appends at the end of the line. '
          .. 'Choosing the right entry point saves you from unnecessary cursor movement.',
        key_takeaways = {
          '`i` before cursor, `a` after cursor',
          '`o` new line below, `O` new line above',
          '`I` beginning of line, `A` end of line',
        },
      },

      exercises = {
        {
          instruction = 'Use `A` to append a semicolon at the end of each line. Start on line 1, append `;`, press `Esc`, move down with `j`, and repeat.',
          initial_content = {
            'let name = "Alice"',
            'let age = 30',
            'let city = "Portland"',
          },
          initial_cursor = { 1, 0 },
          par = 12,
          hints = {
            'Press `A` to jump to end of line and enter Insert mode.',
            'Type `;` then `Esc`, press `j` to go down, repeat.',
            'Optimal: `A;<Esc>jA;<Esc>jA;<Esc>`',
          },
          validation = {
            { type = 'buffer_match', expected = {
              'let name = "Alice";',
              'let age = 30;',
              'let city = "Portland";',
            } },
          },
          filetype = 'javascript',
        },
        {
          instruction = 'Use `o` to open a new line below line 2 and type "  return total" (with two leading spaces).',
          initial_content = {
            'function sum(a, b)',
            '  local total = a + b',
            'end',
          },
          initial_cursor = { 2, 0 },
          par = 16,
          hints = {
            'Press `o` to open a new line below the current line.',
            'Type "  return total" (two spaces, then the text).',
            'Press `Esc` when done.',
          },
          validation = {
            { type = 'buffer_match', expected = {
              'function sum(a, b)',
              '  local total = a + b',
              '  return total',
              'end',
            } },
          },
          filetype = 'lua',
        },
        {
          instruction = 'Use `O` to open a new line above line 1 and type "-- Configuration file" as a comment header.',
          initial_content = {
            'local config = {',
            '  debug = false,',
            '  version = "1.0",',
            '}',
          },
          initial_cursor = { 1, 0 },
          par = 23,
          hints = {
            'Press `O` (capital O) to open a line above the current line.',
            'Type "-- Configuration file" and press `Esc`.',
            'Optimal: `O-- Configuration file<Esc>`',
          },
          validation = {
            { type = 'buffer_match', expected = {
              '-- Configuration file',
              'local config = {',
              '  debug = false,',
              '  version = "1.0",',
              '}',
            } },
          },
          filetype = 'lua',
        },
        {
          instruction = 'Use `I` to insert "export " at the beginning of each line. Start on line 1.',
          initial_content = {
            'const API_URL = "/api"',
            'const TIMEOUT = 5000',
          },
          initial_cursor = { 1, 0 },
          par = 18,
          hints = {
            'Press `I` to move to the start of the line and enter Insert mode.',
            'Type "export " (with trailing space), press `Esc`, `j`, repeat.',
            'Optimal: `Iexport <Esc>jIexport <Esc>`',
          },
          validation = {
            { type = 'buffer_match', expected = {
              'export const API_URL = "/api"',
              'export const TIMEOUT = 5000',
            } },
          },
          filetype = 'javascript',
        },
      },

      keys_introduced = { 'i', 'a', 'o', 'O', 'I', 'A' },
      xp_base = 100,

      summary = {
        text = 'You now have six different ways to enter Insert mode, each placing your cursor exactly where you need it. '
          .. 'Choosing the right one means fewer keystrokes and faster editing.',
        key_takeaways = {
          'Pick the insert command that puts your cursor closest to where you need to type',
          '`o`/`O` create new lines, `I`/`A` jump to line start/end',
        },
        next_lesson = '1.5',
      },
    },

    ------------------------------------------------------------------
    -- Lesson 1.5: Deleting Things
    ------------------------------------------------------------------
    {
      id = '1.5',
      belt = 1,
      lesson = 5,
      title = 'Deleting Things',
      belt_name = 'white',
      estimated_minutes = 3,
      concepts = { 'delete-char', 'delete-line', 'delete-to-eol' },

      intro = {
        text = 'Vim gives you several ways to delete text without leaving Normal mode. '
          .. '`x` deletes the character under the cursor, `X` deletes the character before it. '
          .. '`dd` deletes the entire current line, and `D` deletes from the cursor to the end of the line. '
          .. 'Deleted text is saved in a register — you can paste it later with `p`.',
        key_takeaways = {
          '`x` deletes character under cursor',
          '`X` deletes character before cursor',
          '`dd` deletes the whole line',
          '`D` deletes from cursor to end of line',
        },
      },

      exercises = {
        {
          instruction = 'The word "heello" has an extra "e". Place your cursor on the extra letter and use `x` to delete it. Your cursor starts on column 0.',
          initial_content = { 'heello world' },
          initial_cursor = { 1, 0 },
          par = 2,
          hints = {
            'Move right with `l` to reach the extra "e" at column 1.',
            'Press `x` to delete the character under the cursor.',
            'Optimal: `lx`',
          },
          validation = {
            { type = 'buffer_match', expected = { 'hello world' } },
          },
          filetype = 'text',
        },
        {
          instruction = 'Delete the entire third line (the debug statement) using `dd`.',
          initial_content = {
            'function validate(input)',
            '  if input == nil then',
            '  print("DEBUG: input is nil")',
            '    return false',
            '  end',
            '  return true',
            'end',
          },
          initial_cursor = { 3, 0 },
          par = 2,
          hints = {
            'Make sure your cursor is on line 3.',
            'Press `dd` to delete the entire line.',
            'Optimal: `dd`',
          },
          validation = {
            { type = 'buffer_match', expected = {
              'function validate(input)',
              '  if input == nil then',
              '    return false',
              '  end',
              '  return true',
              'end',
            } },
          },
          filetype = 'lua',
        },
        {
          instruction = 'Delete everything after "name:" on line 1 using `D`. Your cursor is on the space before "John".',
          initial_content = {
            'name: John Doe (REDACTED)',
            'email: john@example.com',
          },
          initial_cursor = { 1, 5 },
          par = 1,
          hints = {
            'Press `D` to delete from the cursor to end of line.',
            'Everything from the cursor position onward will be removed.',
            'Optimal: `D`',
          },
          validation = {
            { type = 'buffer_match', expected = {
              'name:',
              'email: john@example.com',
            } },
          },
          filetype = 'text',
        },
      },

      keys_introduced = { 'x', 'X', 'dd', 'D' },
      xp_base = 100,

      summary = {
        text = 'You can now delete individual characters, whole lines, and everything to the end of a line — all without leaving Normal mode. '
          .. 'Remember that deleted text is saved and can be pasted with `p`.',
        key_takeaways = {
          '`x` = delete char, `dd` = delete line, `D` = delete to end',
          'Deleted text goes into a register for later pasting',
        },
        next_lesson = '1.6',
      },
    },

    ------------------------------------------------------------------
    -- Lesson 1.6: Undo & Redo
    ------------------------------------------------------------------
    {
      id = '1.6',
      belt = 1,
      lesson = 6,
      title = 'Undo & Redo',
      belt_name = 'white',
      estimated_minutes = 3,
      concepts = { 'undo', 'redo', 'undo-tree' },

      intro = {
        text = 'Made a mistake? Press `u` to undo the last change. '
          .. 'Changed your mind about the undo? Press `Ctrl-r` to redo. '
          .. 'Vim remembers a full tree of changes, so you can undo and redo many steps back and forth. '
          .. 'One important detail: everything you type in a single Insert mode session counts as one undo step.',
        key_takeaways = {
          '`u` undoes the last change',
          '`Ctrl-r` redoes (reverses an undo)',
          'Each Insert mode session is one undo step',
          'You can undo many times in a row',
        },
      },

      exercises = {
        {
          instruction = 'This function has been broken by a bad edit. The word "result" was changed to "banana". Use `u` to undo and restore the original code.',
          initial_content = {
            'function calculate(a, b)',
            '  local banana = a + b',
            '  return banana',
            'end',
          },
          initial_cursor = { 1, 0 },
          par = 1,
          hints = {
            'Press `u` to undo the last change.',
            'The buffer should revert to its previous state.',
            'Optimal: `u`',
          },
          validation = {
            { type = 'buffer_match', expected = {
              'function calculate(a, b)',
              '  local result = a + b',
              '  return result',
              'end',
            } },
          },
          filetype = 'lua',
        },
        {
          instruction = 'Delete line 2 with `dd`, then immediately undo the deletion with `u` to bring it back.',
          initial_content = {
            'title: My Document',
            'author: Jane Smith',
            'date: 2026-01-15',
          },
          initial_cursor = { 2, 0 },
          par = 4,
          hints = {
            'Press `dd` to delete the current line.',
            'Press `u` to undo and restore the line.',
            'Optimal: `ddu`',
          },
          validation = {
            { type = 'buffer_match', expected = {
              'title: My Document',
              'author: Jane Smith',
              'date: 2026-01-15',
            } },
          },
          filetype = 'yaml',
        },
        {
          instruction = 'Delete lines 2 and 3 using `dd` twice. Then use `u` twice to undo both deletions, restoring all lines.',
          initial_content = {
            'import os',
            'import sys',
            'import json',
            '',
            'def main():',
            '    pass',
          },
          initial_cursor = { 2, 0 },
          par = 6,
          hints = {
            'Press `dd` twice to delete lines 2 and 3.',
            'Press `u` twice to undo both deletions.',
            'Optimal: `dddduuu` — wait, `dddd` deletes two lines, then `uu` undoes both.',
          },
          validation = {
            { type = 'buffer_match', expected = {
              'import os',
              'import sys',
              'import json',
              '',
              'def main():',
              '    pass',
            } },
          },
          filetype = 'python',
        },
      },

      keys_introduced = { 'u', '<C-r>' },
      xp_base = 100,

      summary = {
        text = 'Undo and redo are your safety net. No matter what you do, `u` can take it back. '
          .. 'This frees you to experiment boldly — try a change, and if it does not work, just undo.',
        key_takeaways = {
          '`u` to undo, `Ctrl-r` to redo',
          'Experiment freely — undo is always there',
        },
        next_lesson = '1.7',
      },
    },

    -- 1.7 Word Motions
    {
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
    },

    -- 1.8 Line Navigation
    {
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
    },

    -- 1.9 File Navigation
    {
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
    },

    -- 1.10 Searching Basics
    {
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
    },

    -- 1.11 Sentence & Paragraph Jumps
    {
      id = '1.11',
      belt = 1,
      lesson = 11,
      title = 'Sentence & Paragraph Jumps',
      belt_name = 'white',
      estimated_minutes = 3,
      concepts = { 'paragraph-forward', 'paragraph-backward', 'sentence-forward', 'sentence-backward' },

      intro = {
        text = '`}` jumps to the next blank line (paragraph boundary), `{` to the previous. `)` and `(` move by sentence. In code, paragraph motions are especially useful because functions are separated by blank lines.',
        key_takeaways = {
          '`}` and `{` move by paragraph (blank-line boundaries)',
          '`)` and `(` move by sentence',
        },
      },

      exercises = {
        {
          instruction = "Your cursor is on line 1. Use `}` to jump to the first blank line.",
          initial_content = {
            'function greet(name)',
            '  return "Hello, " .. name',
            'end',
            '',
            'function farewell(name)',
            '  return "Goodbye, " .. name',
            'end',
            '',
            'function ask(question)',
            '  return question .. "?"',
            'end',
          },
          initial_cursor = { 1, 0 },
          par = 1,
          hints = {
            "`}` jumps forward to the next blank line.",
          },
          validation = {
            { type = 'cursor_position', expected = { row = 4, col = 0 } },
          },
        },
        {
          instruction = "Your cursor is on line 4. Press `}` again to jump to the next paragraph boundary.",
          initial_content = {
            'function greet(name)',
            '  return "Hello, " .. name',
            'end',
            '',
            'function farewell(name)',
            '  return "Goodbye, " .. name',
            'end',
            '',
            'function ask(question)',
            '  return question .. "?"',
            'end',
          },
          initial_cursor = { 4, 0 },
          par = 1,
          hints = {
            "Press `}` to jump to the next blank line.",
          },
          validation = {
            { type = 'cursor_position', expected = { row = 8, col = 0 } },
          },
        },
        {
          instruction = "Your cursor is on line 8. Use `{` to jump back to the previous paragraph boundary.",
          initial_content = {
            'function greet(name)',
            '  return "Hello, " .. name',
            'end',
            '',
            'function farewell(name)',
            '  return "Goodbye, " .. name',
            'end',
            '',
            'function ask(question)',
            '  return question .. "?"',
            'end',
          },
          initial_cursor = { 8, 0 },
          par = 1,
          hints = {
            "`{` jumps backward to the previous blank line.",
          },
          validation = {
            { type = 'cursor_position', expected = { row = 4, col = 0 } },
          },
        },
      },

      keys_introduced = { '(', ')', '{', '}' },
      xp_base = 100,

      summary = {
        text = 'Paragraph motions let you jump between logical blocks separated by blank lines.',
        key_takeaways = {
          '`}` and `{` jump by blank-line-delimited blocks',
          'Combine with counts: `3}` jumps forward three paragraphs',
        },
        next_lesson = '1.12',
      },
    },

    -- 1.12 Putting It Together (Capstone)
    {
      id = '1.12',
      belt = 1,
      lesson = 12,
      title = 'Putting It Together',
      belt_name = 'white',
      estimated_minutes = 5,
      concepts = { 'combined-navigation', 'mode-switching', 'word-motions-applied', 'file-nav-applied', 'search-applied' },

      intro = {
        text = 'Time to combine everything from the White Belt. These exercises require mode switching, insertion, deletion, and navigation. There is no single right way — but efficient solutions use fewer keystrokes.',
        key_takeaways = {
          'Real editing combines motions, mode switches, and operators fluidly',
          'Think destination first, then pick the fastest motion',
        },
      },

      exercises = {
        {
          instruction = "Fix the typo: 'fucntion' should be 'function'. Use search to find it, then correct it.",
          initial_content = {
            'local M = {}',
            '',
            '--- Create a new handler',
            '--- @param name string',
            'fucntion M.create(name)',
            '  return { name = name, active = true }',
            'end',
            '',
            'return M',
          },
          initial_cursor = { 1, 0 },
          par = 15,
          hints = {
            "Use `/fucntion` then Enter to jump to the typo.",
            "Use `cw` to change the word, type `function`, press Escape.",
          },
          validation = {
            { type = 'buffer_match', expected = {
              'local M = {}',
              '',
              '--- Create a new handler',
              '--- @param name string',
              'function M.create(name)',
              '  return { name = name, active = true }',
              'end',
              '',
              'return M',
            } },
          },
        },
        {
          instruction = "Navigate to line 6, go to end of line, and append: ' -- default values'",
          initial_content = {
            'local M = {}',
            '',
            'function M.create(name)',
            '  return {',
            '    name = name,',
            '    active = true,',
            '  }',
            'end',
            '',
            'return M',
          },
          initial_cursor = { 1, 0 },
          par = 14,
          hints = {
            "Use `6G` to jump to line 6, then `A` to append at end of line.",
            "Type ` -- default values` (with leading space) then press Escape.",
          },
          validation = {
            { type = 'buffer_match', expected = {
              'local M = {}',
              '',
              'function M.create(name)',
              '  return {',
              '    name = name,',
              '    active = true, -- default values',
              '  }',
              'end',
              '',
              'return M',
            } },
          },
        },
        {
          instruction = "Delete the two blank lines (lines 4 and 6) so only code lines remain.",
          initial_content = {
            'local a = 1',
            'local b = 2',
            'local c = 3',
            '',
            'local d = 4',
            '',
            'local e = 5',
          },
          initial_cursor = { 1, 0 },
          par = 6,
          hints = {
            "Use `4G` to jump to line 4, then `dd` to delete.",
            "The next blank line is now below — press `dd` again.",
          },
          validation = {
            { type = 'buffer_match', expected = {
              'local a = 1',
              'local b = 2',
              'local c = 3',
              'local d = 4',
              'local e = 5',
            } },
          },
        },
      },

      keys_introduced = {},
      xp_base = 100,

      summary = {
        text = 'Congratulations — you have completed the White Belt! You can now switch modes, insert and delete text, navigate by character, word, line, paragraph, and file, and use search to jump anywhere.',
        key_takeaways = {
          'Vim editing is about composing small, precise actions',
          'Practice these basics until they become automatic',
        },
        next_lesson = nil,
      },
    },
  }
end

return M
