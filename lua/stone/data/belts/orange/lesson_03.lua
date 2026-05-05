-- stone/data/belts/orange/lesson_03.lua
-- Lesson 3.3: Quote Text Objects — i" a" i' a' i` a`

local C = {
  rust_error = {
    'fn handle_error(code: u32) {',
    '    let msg = "File not found";',
    '    eprintln!("{}", msg);',
    '}',
  },
  py_role = {
    "role = 'admin'",
    'permissions = []',
  },
  js_paths = {
    'const DEFAULT_PATH = "/usr/local/bin";',
    'const BACKUP_PATH = "/tmp/backup";',
  },
  md_user = {
    'The current user is `username` and has admin access.',
  },
  go_println = {
    'func greet(name string) {',
    '\tfmt.Println("Hello, world!")',
    '}',
  },
  html_attr = {
    '<input type="text" placeholder="enter name" />',
  },
  rb_message = {
    "puts 'loading configuration'",
    "puts 'starting server'",
  },
  ts_template = {
    'const greeting = `Hello, ${name}!`;',
  },
}

return {
  id = '3.3',
  belt = 3,
  lesson = 3,
  title = 'Quote Text Objects',
  belt_name = 'orange',
  estimated_minutes = 4,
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
    -- 1. ci" — change inner double quotes
    {
      instruction = 'Change the error message from "File not found" to "Permission denied". Your cursor '
        .. 'is on the "F" inside the string. Use `ci"` to change the string contents.',
      initial_content = C.rust_error,
      -- '    let msg = "File not found";'
      --                 F(15)
      initial_cursor = { 2, 15 },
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
      expected_keystrokes = {
        {'c'}, {'i'}, {'shift','\''},
        {'shift','p'}, {'e'}, {'r'}, {'m'}, {'i'}, {'s'}, {'s'}, {'i'}, {'o'}, {'n'},
        {'space'},
        {'d'}, {'e'}, {'n'}, {'i'}, {'e'}, {'d'},
        {'escape'},
      },
      filetype = 'rust',
    },
    -- 2. ci" — change inner double quotes (reinforce)
    {
      instruction = 'Change the greeting from `"Hello, world!"` to `"Hello, Go!"`. Your cursor is inside '
        .. 'the string on line 2. Use `ci"` to change the string contents.',
      initial_content = C.go_println,
      -- '\tfmt.Println("Hello, world!")'
      -- \t(0) f(1)...          H(14)
      initial_cursor = { 2, 14 },
      par = 15,
      hints = {
        '`ci"` works from anywhere inside the double quotes.',
        'Type the replacement and press Esc when done.',
        'Optimal: `ci"Hello, Go!<Esc>` (15 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'func greet(name string) {',
          '\tfmt.Println("Hello, Go!")',
          '}',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'i'}, {'shift','\''},
        {'shift','h'}, {'e'}, {'l'}, {'l'}, {'o'},
        {','}, {'space'},
        {'shift','g'}, {'o'}, {'shift','1'},
        {'escape'},
      },
      filetype = 'go',
    },
    -- 3. da' — delete around single quotes
    {
      instruction = 'Delete the entire single-quoted string including its quotes. Your cursor is on '
        .. 'the "a" of "admin". Use `da\'` to remove the string and quotes.',
      initial_content = C.py_role,
      -- "role = 'admin'"
      -- r(0)...a(8)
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
      expected_keystrokes = {
        {'d'}, {'a'}, {'\''},
      },
      filetype = 'python',
    },
    -- 4. ci' — change inner single quotes (reinforce)
    {
      instruction = "Change the first message on line 1 from 'loading configuration' to 'ready'. "
        .. "Your cursor is inside the single-quoted string. Use `ci'` to change it.",
      initial_content = C.rb_message,
      -- "puts 'loading configuration'"
      -- p(0)...l(6)
      initial_cursor = { 1, 6 },
      par = 9,
      hints = {
        "`ci'` changes the text inside the nearest pair of single quotes.",
        'Type "ready" and press Esc.',
        "Optimal: `ci'ready<Esc>` (9 keystrokes)",
      },
      validation = {
        { type = 'buffer_match', expected = {
          "puts 'ready'",
          "puts 'starting server'",
        } },
      },
      expected_keystrokes = {
        {'c'}, {'i'}, {'\''},
        {'r'}, {'e'}, {'a'}, {'d'}, {'y'},
        {'escape'},
      },
      filetype = 'ruby',
    },
    -- 5. di" — delete inner double quotes (clear)
    {
      instruction = 'Clear the contents of the string literal on line 1, leaving empty quotes `""`. '
        .. 'Your cursor is inside the string. Use `di"` to delete the inner contents.',
      initial_content = C.js_paths,
      -- 'const DEFAULT_PATH = "/usr/local/bin";'
      --                         u(23)
      initial_cursor = { 1, 23 },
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
      expected_keystrokes = {
        {'d'}, {'i'}, {'shift','\''},
      },
      filetype = 'javascript',
    },
    -- 6. di" — delete inner quotes (HTML attribute)
    {
      instruction = 'Clear the `placeholder` attribute value so it becomes `placeholder=""`. Your cursor '
        .. 'is inside the placeholder string. Use `di"` to delete the inner contents.',
      initial_content = C.html_attr,
      -- '<input type="text" placeholder="enter name" />'
      --                                 e(32)
      initial_cursor = { 1, 32 },
      par = 3,
      hints = {
        '`di"` clears the text inside the nearest quotes on the line.',
        'The surrounding quote characters and the rest of the tag remain untouched.',
        'Optimal: `di"` (3 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '<input type="text" placeholder="" />',
        } },
      },
      expected_keystrokes = {
        {'d'}, {'i'}, {'shift','\''},
      },
      filetype = 'html',
    },
    -- 7. ci` — change inner backticks (markdown)
    {
      instruction = 'Change the template variable name inside backticks from `username` to `displayName`. '
        .. 'Your cursor is on the "u" of "username". Use `ci\\`` to change the backtick contents.',
      initial_content = C.md_user,
      -- 'The current user is `username` and has admin access.'
      --                       u(21)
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
      expected_keystrokes = {
        {'c'}, {'i'}, {'`'},
        {'d'}, {'i'}, {'s'}, {'p'}, {'l'}, {'a'}, {'y'},
        {'shift','n'}, {'a'}, {'m'}, {'e'},
        {'escape'},
      },
      filetype = 'markdown',
    },
    -- 8. ci` — change inner backticks (template literal)
    {
      instruction = 'Change the template literal to `Welcome, ${name}.`. Your cursor is inside the '
        .. 'backticks on line 1. Use `ci\\`` to change the template content.',
      initial_content = C.ts_template,
      -- 'const greeting = `Hello, ${name}!`;'
      --                    H(18)
      initial_cursor = { 1, 18 },
      par = 21,
      hints = {
        '`ci\\`` replaces everything between the backticks.',
        'Type the new template text and press Esc.',
        'Optimal: `ci\\`Welcome, ${name}.<Esc>` (21 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'const greeting = `Welcome, ${name}.`;',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'i'}, {'`'},
        {'shift','w'}, {'e'}, {'l'}, {'c'}, {'o'}, {'m'}, {'e'},
        {','}, {'space'},
        {'shift','4'}, {'shift','['},
        {'n'}, {'a'}, {'m'}, {'e'},
        {'shift',']'},
        {'.'},
        {'escape'},
      },
      filetype = 'typescript',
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
