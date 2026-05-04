-- stone/data/belts/yellow/lesson_04.lua
-- Lesson 2.4: Replace Characters — r R (replace mode)

local C = {
  js_const = {
    'const MAX_COUNT = 1O0;',
    'const MIN_COUNT = 10;',
  },
  py_operator = {
    'total = price + tax - discount',
    'final = total * 1.1',
  },
  lua_bool = {
    'local is_enabled = treu',
    'local is_visible = false',
  },
  go_char = {
    'func main() {',
    '  fnt.Println("Hello, world!")',
    '  fnt.Println("Goodbye!")',
    '}',
  },
  log_level = {
    '[2024-01-15 09:23:41] WARN  Connection timeout after 30s',
    '[2024-01-15 09:23:42] ERROR Failed to reconnect',
  },
  sql_keyword = {
    'SELCET id, name, email',
    'FROM users',
    'WHERE active = true;',
  },
  ts_imports = {
    'import { useState } from "react";',
    'import { useEffact } from "react";',
    'import { useMeno } from "react";',
  },
}

return {
  id = '2.4',
  belt = 2,
  lesson = 4,
  title = 'Replace Characters',
  belt_name = 'yellow',
  estimated_minutes = 4,
  concepts = { 'replace-char', 'replace-mode' },

  intro = {
    text = 'Sometimes you just need to fix one or two characters. `r` replaces the single character '
      .. 'under the cursor without entering Insert mode — press `r` followed by the replacement character. '
      .. 'For replacing multiple characters in a row, `R` enters Replace mode, where every character you '
      .. 'type overwrites the one under the cursor. Press `Esc` to leave Replace mode. '
      .. '`r` is perfect for typos, `R` is great for overwriting a fixed-width field.',
    key_takeaways = {
      '`r` + char replaces the character under the cursor (stays in Normal mode)',
      '`R` enters Replace mode — each keystroke overwrites the next character',
      'Press `Esc` to leave Replace mode',
      '`r` is the fastest way to fix a single-character typo',
    },
  },

  exercises = {
    -- 1. r — fix single char (simple)
    {
      instruction = 'Fix the typo on line 2: "fnt" should be "fmt". Your cursor is on the "n". '
        .. 'Use `r` to replace it with "m".',
      initial_content = C.go_char,
      -- '  fnt.Println("Hello, world!")'
      --  f(2)n(3)t(4)
      initial_cursor = { 2, 3 },
      par = 2,
      hints = {
        '`r` followed by a character replaces the character under the cursor.',
        'Press `rm` to change "n" to "m", making "fnt" become "fmt".',
        'Optimal: `rm`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'func main() {',
          '  fmt.Println("Hello, world!")',
          '  fnt.Println("Goodbye!")',
          '}',
        } },
      },
      expected_keystrokes = {
        {'r'}, {'m'},
      },
      filetype = 'go',
    },
    -- 2. r — fix operator (different context)
    {
      instruction = 'The formula uses `+` but should use `-` for the tax. Your cursor is on the `+` sign. '
        .. 'Use `r` to replace it with `-`.',
      initial_content = C.py_operator,
      -- 'total = price + tax - discount'
      --  +(14)
      initial_cursor = { 1, 14 },
      par = 2,
      hints = {
        '`r` replaces exactly one character without entering Insert mode.',
        'Press `r-` to change `+` to `-`.',
        'Optimal: `r-`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'total = price - tax - discount',
          'final = total * 1.1',
        } },
      },
      expected_keystrokes = {
        {'r'}, {'-'},
      },
      filetype = 'python',
    },
    -- 3. r — fix typo'd digit (reinforce)
    {
      instruction = 'Line 1 has a typo: "1O0" uses a capital letter O instead of a zero. '
        .. 'Your cursor is on the "O". Use `r0` to replace it with "0".',
      initial_content = C.js_const,
      -- 'const MAX_COUNT = 1O0;'
      --  1(18)O(19)0(20)
      initial_cursor = { 1, 19 },
      par = 2,
      hints = {
        '`r` replaces the character under the cursor.',
        'Press `r0` to change the letter "O" to the digit "0".',
        'Optimal: `r0`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'const MAX_COUNT = 100;',
          'const MIN_COUNT = 10;',
        } },
      },
      expected_keystrokes = {
        {'r'}, {'0'},
      },
      filetype = 'javascript',
    },
    -- 4. r + navigate + r — fix two chars with checkpoint
    {
      instruction = 'Fix "treu" to "true" — two characters are swapped. Your cursor is on the "e" at column 21. '
        .. 'First `ru` to fix the "e" to "u", then move right and `re` to fix "u" to "e".',
      initial_content = C.lua_bool,
      -- 'local is_enabled = treu'
      --  t(19)r(20)e(21)u(22)
      initial_cursor = { 1, 21 },
      par = 4,
      hints = {
        'Press `ru` to change "e" to "u" at column 21.',
        'Then `l` to move right to the "u" at column 22, then `re` to change it to "e".',
        'Optimal: `rulre`',
      },
      checkpoints = {
        { validation = {
          { type = 'buffer_match', expected = {
            'local is_enabled = truu',
            'local is_visible = false',
          } },
        } },
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local is_enabled = true',
          'local is_visible = false',
        } },
      },
      expected_keystrokes = {
        {'r'}, {'u'},
        {'l'},
        {'r'}, {'e'},
      },
      filetype = 'lua',
    },
    -- 5. R — replace mode (simple)
    {
      instruction = 'Overwrite "WARN" with "INFO" in the log level. Your cursor is on the "W" of "WARN". '
        .. 'Use `R` to enter Replace mode and type "INFO".',
      initial_content = C.log_level,
      -- '[2024-01-15 09:23:41] WARN  Connection timeout after 30s'
      --  W(22)
      initial_cursor = { 1, 22 },
      par = 6,
      hints = {
        '`R` enters Replace mode — each character you type overwrites the one under the cursor.',
        'Type "INFO" and each letter replaces W, A, R, N. Press Escape when done.',
        'Optimal: `RINFO<Esc>`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '[2024-01-15 09:23:41] INFO  Connection timeout after 30s',
          '[2024-01-15 09:23:42] ERROR Failed to reconnect',
        } },
      },
      expected_keystrokes = {
        {'shift','r'},
        {'shift','i'}, {'shift','n'}, {'shift','f'}, {'shift','o'},
        {'escape'},
      },
      filetype = 'text',
    },
    -- 6. R — replace mode (reinforce)
    {
      instruction = 'Fix the SQL keyword "SELCET" to "SELECT". Your cursor is on the "S" of "SELCET". '
        .. 'Use `R` to overwrite the entire word.',
      initial_content = C.sql_keyword,
      initial_cursor = { 1, 0 },
      par = 8,
      hints = {
        '`R` enters Replace mode. Type "SELECT" to overwrite "SELCET".',
        'Each character replaces the one under the cursor as you type.',
        'Optimal: `RSELECT<Esc>`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'SELECT id, name, email',
          'FROM users',
          'WHERE active = true;',
        } },
      },
      expected_keystrokes = {
        {'shift','r'},
        {'shift','s'}, {'shift','e'}, {'shift','l'}, {'shift','e'}, {'shift','c'}, {'shift','t'},
        {'escape'},
      },
      filetype = 'sql',
    },
    -- 7. Multiple r fixes across lines with checkpoint
    {
      instruction = 'Fix two single-character typos in the imports. Line 2 has "useEffact" '
        .. '(should be "useEffect" — the "a" should be "e") and line 3 has "useMeno" '
        .. '(should be "useMemo" — the "n" should be "m"). Your cursor is on the "a" in "useEffact".',
      initial_content = C.ts_imports,
      -- 'import { useEffact } from "react";'
      --  i(0)m(1)p(2)o(3)r(4)t(5) (6){(7) (8)u(9)s(10)e(11)E(12)f(13)f(14)a(15)c(16)t(17)
      initial_cursor = { 2, 15 },
      par = 6,
      hints = {
        'Press `re` to replace the "a" with "e" on line 2.',
        'Then `j` to move to line 3 (lands on "o"), `h` to back up to the "n", and `rm` to replace it.',
        'Optimal: `rejhrm`',
      },
      checkpoints = {
        { validation = {
          { type = 'buffer_match', expected = {
            'import { useState } from "react";',
            'import { useEffect } from "react";',
            'import { useMeno } from "react";',
          } },
        } },
      },
      validation = {
        { type = 'buffer_match', expected = {
          'import { useState } from "react";',
          'import { useEffect } from "react";',
          'import { useMemo } from "react";',
        } },
      },
      expected_keystrokes = {
        {'r'}, {'e'},
        {'j'}, {'h'},
        {'r'}, {'m'},
      },
      filetype = 'typescript',
    },
  },

  keys_introduced = { 'r', 'R' },
  xp_base = 100,

  summary = {
    text = 'For quick character fixes, `r` is unbeatable — one key to replace, no mode switch needed. '
      .. '`R` (Replace mode) is handy when you need to overwrite several characters in place. '
      .. 'These complement `c` and `s` for when you know the exact characters to change.',
    key_takeaways = {
      '`r` + char for single character replacement (stays in Normal mode)',
      '`R` enters Replace mode for overwriting multiple characters',
      'Use `r` for typos, `R` for fixed-width overwrites',
    },
    next_lesson = '2.5',
  },
}
