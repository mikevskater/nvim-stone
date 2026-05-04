-- stone/data/belts/white/lesson_09.lua
-- Lesson 1.9: File Navigation — gg G {n}G :{n}

local C = {
  lua_module = {
    'local M = {}',                                                          -- 1
    '',                                                                       -- 2
    '--- Initialize the module',                                              -- 3
    '--- @param opts table',                                                  -- 4
    'function M.setup(opts)',                                                  -- 5
    '  M.config = vim.tbl_deep_extend("force", defaults, opts or {})',        -- 6
    '  M.state = { active = false }',                                         -- 7
    'end',                                                                    -- 8
    '',                                                                       -- 9
    'return M',                                                               -- 10
  },
  python_script = {
    '#!/usr/bin/env python3',                                                 -- 1
    'import argparse',                                                        -- 2
    'import logging',                                                         -- 3
    '',                                                                       -- 4
    'logger = logging.getLogger(__name__)',                                    -- 5
    '',                                                                       -- 6
    'def parse_args():',                                                      -- 7
    '    parser = argparse.ArgumentParser()',                                  -- 8
    '    parser.add_argument("--verbose", action="store_true")',               -- 9
    '    return parser.parse_args()',                                          -- 10
    '',                                                                       -- 11
    'def main():',                                                            -- 12
    '    args = parse_args()',                                                 -- 13
    '    if args.verbose:',                                                    -- 14
    '        logging.basicConfig(level=logging.DEBUG)',                        -- 15
    '    logger.info("Starting...")',                                          -- 16
    '',                                                                       -- 17
    'if __name__ == "__main__":',                                              -- 18
    '    main()',                                                              -- 19
  },
}

return {
  id = '1.9',
  belt = 1,
  lesson = 9,
  title = 'File Navigation',
  belt_name = 'white',
  estimated_minutes = 3,
  concepts = { 'gg-motion', 'G-motion', 'nG-motion', 'colon-line-number' },

  intro = {
    text = 'When you see an error message like "line 14: unexpected token", you need to jump '
      .. 'there instantly. `gg` goes to the first line, `G` goes to the last line, and `{n}G` '
      .. 'goes to line n. You can also type `:{n}` followed by Enter as a command-line '
      .. 'alternative. These four motions let you teleport anywhere in a file by line number.',
    key_takeaways = {
      '`gg` jumps to the first line of the file',
      '`G` jumps to the last line of the file',
      '`{n}G` jumps to line n (e.g., `6G` goes to line 6)',
      '`:{n}` followed by Enter is equivalent to `{n}G`',
    },
  },

  exercises = {
    -- Exercise 1: gg from middle of file
    -- Cursor at line 5. Press gg (2 keystrokes) -> line 1, col 0.
    {
      instruction = 'Your cursor is on line 5. Press `gg` to jump to the first line.',
      initial_content = C.lua_module,
      initial_cursor = { 5, 0 },
      par = 2,
      hints = {
        '`gg` is two presses of the `g` key in quick succession.',
        'It always jumps to line 1, column 0 — the very top of the file.',
        'Optimal: `gg`',
      },
      validation = {
        { type = 'cursor_position', expected = { row = 1, col = 0 } },
      },
      expected_keystrokes = {
        {'g'}, {'g'},
      },
      filetype = 'lua',
    },
    -- Exercise 2: G to last line
    -- Cursor at line 1. Press G (1 keystroke) -> line 10.
    {
      instruction = 'Your cursor is on line 1. Press `G` to jump to the last line.',
      initial_content = C.lua_module,
      initial_cursor = { 1, 0 },
      par = 1,
      hints = {
        '`G` (uppercase) jumps to the last line of the file.',
        'This is a single keystroke — just press Shift+g.',
        'Optimal: `G`',
      },
      validation = {
        { type = 'cursor_position', expected = { row = 10, col = 0 } },
      },
      expected_keystrokes = {
        {'shift','g'},
      },
      filetype = 'lua',
    },
    -- Exercise 3: 6G to specific line
    -- Cursor at line 1. Press 6G (2 keystrokes) -> line 6.
    {
      instruction = 'An error says line 6 has a bug. Use `6G` to jump directly there.',
      initial_content = C.lua_module,
      initial_cursor = { 1, 0 },
      par = 2,
      hints = {
        'Type the line number first, then `G`. So type `6` followed by `G`.',
        'The number prefix tells Vim which line to target.',
        'Optimal: `6G`',
      },
      validation = {
        { type = 'cursor_position', expected = { row = 6, col = 0 } },
      },
      expected_keystrokes = {
        {'6'}, {'shift','g'},
      },
      filetype = 'lua',
    },
    -- Exercise 4: 12G in a longer file
    -- Cursor at line 1. Press 12G (3 keystrokes: 1, 2, G) -> line 12.
    {
      instruction = 'Jump to line 12 using `12G`. The "def main():" function starts there.',
      initial_content = C.python_script,
      initial_cursor = { 1, 0 },
      par = 3,
      hints = {
        'Type the digits `1` and `2`, then press `G`.',
        'Multi-digit line numbers work the same way — just type all the digits before `G`.',
        'Optimal: `12G`',
      },
      validation = {
        { type = 'cursor_position', expected = { row = 12, col = 0 } },
      },
      expected_keystrokes = {
        {'1'}, {'2'}, {'shift','g'},
      },
      filetype = 'python',
    },
    -- Exercise 5: Combine gg + 7G
    -- Cursor at line 19. Press gg (2) then 7G (2) = 4 keystrokes -> line 7.
    {
      instruction = 'You are at the bottom of the file. Jump to the top with `gg`, '
        .. 'then jump to line 7 with `7G`.',
      initial_content = C.python_script,
      initial_cursor = { 19, 0 },
      par = 4,
      hints = {
        'First press `gg` to go to line 1, then type `7G` to go to line 7.',
        'You can chain motions — each one executes immediately.',
        'Optimal: `gg7G`',
      },
      validation = {
        { type = 'cursor_position', expected = { row = 7, col = 0 } },
      },
      expected_keystrokes = {
        {'g'}, {'g'}, {'7'}, {'shift','g'},
      },
      filetype = 'python',
    },
    -- Exercise 6: :{n} command-line alternative
    -- Cursor at line 1. Type :14<CR> (4 keystrokes) -> line 14.
    {
      instruction = 'Use `:14` followed by Enter to jump to line 14. '
        .. 'This is the command-line alternative to `14G`.',
      initial_content = C.python_script,
      initial_cursor = { 1, 0 },
      par = 4,
      hints = {
        'Press `:` to open the command line, type `14`, then press Enter.',
        '`:14` and `14G` do the same thing — use whichever feels natural.',
        'Optimal: `:14<CR>`',
      },
      validation = {
        { type = 'cursor_position', expected = { row = 14, col = 0 } },
      },
      expected_keystrokes = {
        {'shift',';'}, {'1'}, {'4'}, {'enter'},
      },
      filetype = 'python',
    },
  },

  keys_introduced = { 'gg', 'G', '{n}G', ':{n}' },
  xp_base = 100,

  summary = {
    text = 'You can now teleport anywhere in a file by line number. '
      .. 'Error messages, linter warnings, and stack traces all include line numbers — '
      .. 'use `{n}G` or `:{n}` to jump straight to the problem. '
      .. '`gg` and `G` are your bookmarks for the top and bottom of any file.',
    key_takeaways = {
      '`gg` = top of file, `G` = bottom of file',
      '`{n}G` and `:{n}` both jump to line n',
      'Essential when debugging — error messages include line numbers',
    },
    next_lesson = '1.10',
  },
}
