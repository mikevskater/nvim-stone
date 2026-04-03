-- stone/data/belts/orange/lesson_03.lua
-- Lesson 3.3: Quote Text Objects — i" a" i' a' i` a`

return {
  id = '3.3',
  belt = 3,
  lesson = 3,
  title = 'Quote Text Objects',
  belt_name = 'orange',
  estimated_minutes = 3,
  concepts = { 'quote-text-object', 'inner-quote', 'around-quote' },

  intro = {
    text = 'Quote text objects work on strings delimited by `"`, `\'`, or backticks. `i"` selects '
      .. 'the text inside double quotes, `a"` selects the text including the quotes. The same pattern '
      .. 'applies to single quotes (`i\'`/`a\'`) and backticks (`i\\``/`a\\``). These are invaluable for '
      .. 'editing string literals, attribute values, and template expressions. Like bracket text objects, '
      .. 'your cursor can be anywhere on the line — Vim will search forward to find the nearest quote pair.',
    key_takeaways = {
      '`i"` selects inside double quotes, `a"` includes the quotes',
      '`i\'`/`a\'` work for single-quoted strings',
      '`i\\``/`a\\`` work for backtick-quoted strings',
      'Vim searches forward on the line if cursor is before the quotes',
    },
  },

  exercises = {
    {
      instruction = 'Change the error message from "File not found" to "Permission denied". Your cursor '
        .. 'is on the "F" inside the string. Use `ci"` to change the string contents.',
      initial_content = {
        'fn handle_error(code: u32) {',
        '    let msg = "File not found";',
        '    eprintln!("{}", msg);',
        '}',
      },
      initial_cursor = { 2, 16 },
      par = 21,
      hints = {
        '`ci"` deletes everything between the double quotes and enters Insert mode.',
        'After `ci"`, type "Permission denied" then press Esc.',
        'Optimal: `ci"Permission denied<Esc>` (21 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'fn handle_error(code: u32) {',
          '    let msg = "Permission denied";',
          '    eprintln!("{}", msg);',
          '}',
        } },
      },
      filetype = 'rust',
    },
    {
      instruction = 'Delete the entire single-quoted string including its quotes from the hash. '
        .. 'Your cursor is on the "a" of "admin". Use `da\'` to remove the string and quotes.',
      initial_content = {
        "role = 'admin'",
        'permissions = []',
      },
      initial_cursor = { 1, 8 },
      par = 3,
      hints = {
        "`da'` deletes the quoted string including the quote characters.",
        'This leaves just the variable name and equals sign.',
        "Optimal: `da'` (3 keystrokes)",
      },
      validation = {
        { type = 'buffer_match', expected = {
          'role = ',
          'permissions = []',
        } },
      },
      filetype = 'python',
    },
    {
      instruction = 'Clear the contents of the string literal, leaving empty quotes `""`. '
        .. 'Your cursor is inside the string. Use `di"` to delete the inner contents.',
      initial_content = {
        'const DEFAULT_PATH = "/usr/local/bin";',
        'const BACKUP_PATH = "/tmp/backup";',
      },
      initial_cursor = { 1, 25 },
      par = 3,
      hints = {
        '`di"` deletes everything inside the quotes but keeps the quote characters.',
        'The result should be an empty string: `""`.',
        'Optimal: `di"` (3 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'const DEFAULT_PATH = "";',
          'const BACKUP_PATH = "/tmp/backup";',
        } },
      },
      filetype = 'javascript',
    },
    {
      instruction = 'Change the template variable name inside backticks from `username` to `displayName`. '
        .. 'Your cursor is on the "u" of "username". Use `ci\\`` to change the backtick contents.',
      initial_content = {
        'The current user is `username` and has admin access.',
      },
      initial_cursor = { 1, 21 },
      par = 15,
      hints = {
        '`ci\\`` works the same as `ci"` but for backtick-delimited text.',
        'After the backtick contents are deleted, type "displayName" and press Esc.',
        'Optimal: `ci\\`displayName<Esc>` (15 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'The current user is `displayName` and has admin access.',
        } },
      },
      filetype = 'markdown',
    },
  },

  keys_introduced = { 'i"', 'a"', "i'", "a'", 'i`', 'a`' },
  xp_base = 100,

  summary = {
    text = 'Quote text objects make string editing effortless. `ci"` to rewrite a string, `di"` to '
      .. 'clear it, `da"` to remove it entirely — these three-keystroke combos replace what would '
      .. 'otherwise be tedious cursor positioning and character counting.',
    key_takeaways = {
      '`ci"` is the fastest way to replace string contents',
      '`di"` clears a string to empty quotes, `da"` removes quotes and all',
      'Single quotes and backticks follow the same `i`/`a` pattern',
    },
    next_lesson = '3.4',
  },
}
