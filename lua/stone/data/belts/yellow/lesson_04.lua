-- stone/data/belts/yellow/lesson_04.lua
-- Lesson 2.4: Replace Characters — r R (replace mode)

return {
  id = '2.4',
  belt = 2,
  lesson = 4,
  title = 'Replace Characters',
  belt_name = 'yellow',
  estimated_minutes = 3,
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
    {
      instruction = 'The variable name has a typo: "qurey" should be "query". Your cursor is on the "r" that should be an "e". Move to the "e" that should be an "r" and fix both characters using `r`.',
      initial_content = {
        'const qurey = db.prepare("SELECT * FROM users");',
        'const results = qurey.all();',
      },
      initial_cursor = { 1, 8 },
      par = 4,
      hints = {
        'Your cursor is on "e" at position 8. Press `re` to replace... wait, you need to swap "re" and "ey".',
        'The letters "r" and "e" are swapped: "qurey" -> "query". Fix "r" at col 7 to "e", and "e" at col 8 to "r".',
        'Optimal: `hre` to fix the first, then `lrr` to fix the second — but `hrelrr` is 6 keys. With cursor on col 8: `rrlhre` is also an option.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'const query = db.prepare("SELECT * FROM users");',
          'const results = qurey.all();',
        } },
      },
      filetype = 'javascript',
    },
    {
      instruction = 'Fix the boolean value: "treu" should be "true". Your cursor is on the "e" (column 19). Use `r` to fix the "e" to "u", then move right and fix the "u" to "e".',
      initial_content = {
        'local is_enabled = treu',
        'local is_visible = false',
      },
      initial_cursor = { 1, 19 },
      par = 4,
      hints = {
        'Press `ru` to change "e" to "u" at the cursor position.',
        'Then press `l` to move right to the "u", and press `re` to change it to "e".',
        'Optimal: `rulre`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local is_enabled = true',
          'local is_visible = false',
        } },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Use Replace mode (`R`) to overwrite "WARN" with "INFO" in the log level. Your cursor is on the "W" of "WARN".',
      initial_content = {
        '[2024-01-15 09:23:41] WARN  Connection timeout after 30s',
        '[2024-01-15 09:23:42] ERROR Failed to reconnect',
      },
      initial_cursor = { 1, 22 },
      par = 6,
      hints = {
        'Press `R` to enter Replace mode — the cursor changes to show overwrite mode.',
        'Type "INFO" and each character overwrites the one under the cursor.',
        'Press `Esc` when done. Optimal: `RINFO<Esc>`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '[2024-01-15 09:23:41] INFO  Connection timeout after 30s',
          '[2024-01-15 09:23:42] ERROR Failed to reconnect',
        } },
      },
      filetype = 'text',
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
