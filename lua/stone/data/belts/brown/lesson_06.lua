-- stone/data/belts/brown/lesson_06.lua
-- Lesson 8.6: Macros on Ranges — :5,20 normal @a

return {
  id = '8.6',
  belt = 8,
  lesson = 6,
  title = 'Macros on Ranges',
  belt_name = 'brown',
  estimated_minutes = 7,
  concepts = { 'macro-range', 'normal-command-range', 'visual-normal' },

  intro = {
    text = 'You can apply a macro to a range of lines using `:normal @a`. The command '
      .. '`:{range} normal @a` runs the macro on every line in the range. For example: '
      .. '`:5,20 normal @a` runs macro `a` on lines 5 through 20, `:%normal @a` runs it '
      .. 'on every line, and `:\'>,\'>normal @a` runs it on the visual selection. This is '
      .. 'more precise than counted replay because you specify exactly which lines to target.',
    key_takeaways = {
      '`:{range} normal @a` runs a macro on each line in the range',
      '`:%normal @a` applies a macro to every line in the file',
      '`:5,10 normal @a` applies to lines 5 through 10',
      "Visual select + `:normal @a` applies to the selected lines",
      'Each line is processed independently — the macro starts at column 1',
    },
    demo = {
      description = 'Watch a macro being applied to a range of lines.',
      keystrokes = { ':', '2', ',', '5', ' ', 'n', 'o', 'r', 'm', 'a', 'l', ' ', '@', 'a', '<CR>' },
      initial_content = {
        'header',
        'let a = 1',
        'let b = 2',
        'let c = 3',
        'let d = 4',
        'footer',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'The macro in register `a` appends `;` to the line (`A;<Esc>`). Use '
        .. '`:2,5 normal @a` to add semicolons only to the variable declarations (lines 2-5), '
        .. 'leaving the function wrapper untouched.',
      initial_content = {
        'function init() {',
        '  let x = 10',
        '  let y = 20',
        '  let z = 30',
        '  let w = 40',
        '}',
      },
      initial_cursor = { 1, 0 },
      par = 15,
      hints = {
        'Type `:2,5 normal @a` and press Enter.',
        'This runs macro `a` on lines 2 through 5 only.',
        'The macro appends a semicolon — lines 1 and 6 are untouched.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'function init() {',
          '  let x = 10;',
          '  let y = 20;',
          '  let z = 30;',
          '  let w = 40;',
          '}',
        } },
      },
      expected_keystrokes = {
        {'shift', ';'},
        {'2'}, {','}, {'5'},
        {'space'},
        {'n'}, {'o'}, {'r'}, {'m'}, {'a'}, {'l'},
        {'space'},
        {'shift', '2'}, {'a'},
        {'enter'},
      },
      filetype = 'javascript',
      setup = function()
        vim.fn.setreg('a', 'A;\x1b')
      end,
    },
    {
      instruction = 'The macro in register `b` comments a line with `// ` (`I// <Esc>`). '
        .. 'Use `:%normal @b` to comment out every line in the file.',
      initial_content = {
        'const API_KEY = "secret"',
        'const DB_PASS = "hunter2"',
        'const JWT_SECRET = "mysecret"',
      },
      initial_cursor = { 1, 0 },
      par = 13,
      hints = {
        'The `%` range means "every line in the file".',
        'Type `:%normal @b` and press Enter.',
        'Every line gets `// ` prepended.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '// const API_KEY = "secret"',
          '// const DB_PASS = "hunter2"',
          '// const JWT_SECRET = "mysecret"',
        } },
      },
      expected_keystrokes = {
        {'shift', ';'},
        {'shift', '5'},
        {'n'}, {'o'}, {'r'}, {'m'}, {'a'}, {'l'},
        {'space'},
        {'shift', '2'}, {'b'},
        {'enter'},
      },
      filetype = 'javascript',
      setup = function()
        vim.fn.setreg('b', 'I// \x1b')
      end,
    },
    {
      instruction = 'The macro in register `c` adds `export ` at the beginning of the line '
        .. '(`Iexport <Esc>`). Apply it to lines 3-5 only — the utility functions. Leave the '
        .. 'internal helpers on lines 1-2 unexported.',
      initial_content = {
        'function _validate(x) { return x > 0 }',
        'function _sanitize(s) { return s.trim() }',
        'function createUser(name) { return { name } }',
        'function deleteUser(id) { return db.remove(id) }',
        'function listUsers() { return db.findAll() }',
      },
      initial_cursor = { 1, 0 },
      par = 16,
      hints = {
        'Use a range to target lines 3 through 5.',
        'Type `:3,5 normal @c` and press Enter.',
        'Only the public functions get `export ` prepended.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'function _validate(x) { return x > 0 }',
          'function _sanitize(s) { return s.trim() }',
          'export function createUser(name) { return { name } }',
          'export function deleteUser(id) { return db.remove(id) }',
          'export function listUsers() { return db.findAll() }',
        } },
      },
      expected_keystrokes = {
        {'shift', ';'},
        {'3'}, {','}, {'5'},
        {'space'},
        {'n'}, {'o'}, {'r'}, {'m'}, {'a'}, {'l'},
        {'space'},
        {'shift', '2'}, {'c'},
        {'enter'},
      },
      filetype = 'javascript',
      setup = function()
        vim.fn.setreg('c', 'Iexport \x1b')
      end,
    },
    {
      instruction = 'The macro in register `d` changes `==` to `===` on the current line '
        .. '(`0f=a=<Esc>`). Apply it to lines 2, 3, and 4 using a range.',
      initial_content = {
        'function validate(input) {',
        '  if (input.type == "string") {',
        '    if (input.length == 0) {',
        '      if (input.value == null) {',
        '        return false',
        '      }',
        '    }',
        '  }',
        '}',
      },
      initial_cursor = { 1, 0 },
      par = 16,
      hints = {
        'Target lines 2 through 4 where the `==` comparisons are.',
        'Type `:2,4 normal @d` and press Enter.',
        'Each `==` becomes `===` on the targeted lines.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'function validate(input) {',
          '  if (input.type === "string") {',
          '    if (input.length === 0) {',
          '      if (input.value === null) {',
          '        return false',
          '      }',
          '    }',
          '  }',
          '}',
        } },
      },
      expected_keystrokes = {
        {'shift', ';'},
        {'2'}, {','}, {'4'},
        {'space'},
        {'n'}, {'o'}, {'r'}, {'m'}, {'a'}, {'l'},
        {'space'},
        {'shift', '2'}, {'d'},
        {'enter'},
      },
      filetype = 'javascript',
      setup = function()
        vim.fn.setreg('d', '0f=a=\x1b')
      end,
    },
  },

  keys_introduced = { ':normal @a', ':%normal @a', ":'<,'>normal @a" },
  xp_base = 130,

  summary = {
    text = 'Applying macros to ranges with `:normal @a` gives you surgical control. You choose '
      .. 'exactly which lines are affected — a specific range, the whole file with `%`, or a visual '
      .. 'selection. Unlike counted replay, the macro starts fresh at column 1 on each line, so it '
      .. 'doesn\'t need to include a `j` motion. This is the most reliable way to batch-apply macros.',
    key_takeaways = {
      '`:{range} normal @a` applies a macro to each line in the range',
      '`%` means all lines; `2,10` means lines 2-10; visual selection works too',
      'The macro starts at column 1 on each line — no `j` needed in the macro',
      'More precise than counted replay when you need to skip certain lines',
    },
    next_lesson = '8.7',
  },
}
