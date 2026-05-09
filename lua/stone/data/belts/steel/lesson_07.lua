-- stone/data/belts/steel/lesson_07.lua
-- Lesson 9.7: Ex Normal Command — :norm I# :norm A; :%norm .

return {
  id = '9.7',
  belt = 9,
  lesson = 7,
  title = 'Ex Normal Command',
  belt_name = 'steel',
  estimated_minutes = 8,
  concepts = { 'norm-command', 'norm-range', 'norm-insert', 'norm-append', 'norm-dot' },

  intro = {
    text = '`:normal {keys}` (or `:norm`) executes normal-mode keystrokes as an Ex command. '
      .. 'This is powerful because it takes a range: `:%norm A;` appends a semicolon to every '
      .. 'line. `:2,5norm I# ` comments out lines 2-5. `:%norm .` repeats the last change on '
      .. 'every line. The command starts at column 1 of each line, so `I` prepends and `A` '
      .. 'appends reliably. Use `:norm!` to ignore user mappings.',
    key_takeaways = {
      '`:norm {keys}` runs normal-mode keys from the command line',
      '`:%norm A;` appends `;` to every line in the file',
      '`:2,5norm I# ` prepends `# ` to lines 2-5 (commenting them)',
      '`:%norm .` repeats the last change on every line',
      '`:norm!` ignores custom mappings (uses default Vim behavior)',
    },
    demo = {
      description = 'Watch :norm appending semicolons to multiple lines.',
      keystrokes = { ':', '%', 'n', 'o', 'r', 'm', ' ', 'A', ';', '<CR>' },
      initial_content = {
        'let x = 1',
        'let y = 2',
        'let z = 3',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'Use `:%norm A;` to append a semicolon to every line in this JavaScript file.',
      initial_content = {
        'const fs = require("fs")',
        'const path = require("path")',
        'const http = require("http")',
        'const url = require("url")',
      },
      initial_cursor = { 1, 0 },
      par = 10,
      hints = {
        'Type `:%norm A;` and press Enter.',
        '`%` means all lines, `A;` appends `;` at the end of each.',
        'Every line gets a semicolon.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'const fs = require("fs");',
          'const path = require("path");',
          'const http = require("http");',
          'const url = require("url");',
        } },
      },
      expected_keystrokes = {
        {'shift', ';'},
        {'shift', '5'},
        {'n'}, {'o'}, {'r'}, {'m'},
        {'space'},
        {'shift', 'a'},
        {';'},
        {'enter'},
      },
      filetype = 'javascript',
    },
    {
      instruction = 'Use `:2,5norm I# ` to comment out lines 2 through 5 with Python-style '
        .. 'comments. Leave lines 1 and 6 uncommented.',
      initial_content = {
        'def process():',
        '    validate()',
        '    transform()',
        '    save()',
        '    notify()',
        '    return True',
      },
      initial_cursor = { 1, 0 },
      par = 14,
      hints = {
        'Type `:2,5norm I# ` and press Enter.',
        '`I# ` inserts `# ` at the beginning of each line in the range.',
        'Lines 1 and 6 are outside the range and stay unchanged.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'def process():',
          '# validate()',
          '# transform()',
          '# save()',
          '# notify()',
          '    return True',
        } },
      },
      expected_keystrokes = {
        {'shift', ';'},
        {'2'}, {','}, {'5'},
        {'n'}, {'o'}, {'r'}, {'m'},
        {'space'},
        {'shift', 'i'},
        {'shift', '3'},
        {'space'},
        {'enter'},
      },
      filetype = 'python',
    },
    {
      instruction = 'Use `:%norm 0f=lD` to delete everything after the `=` sign on every line, '
        .. 'effectively clearing all the values while keeping the keys.',
      initial_content = {
        'DB_HOST=localhost',
        'DB_PORT=5432',
        'DB_NAME=production',
        'DB_USER=admin',
        'DB_PASS=secret123',
      },
      initial_cursor = { 1, 0 },
      par = 13,
      hints = {
        'Type `:%norm 0f=lD` and press Enter.',
        '`0` goes to start, `f=` finds `=`, `l` moves past it, `D` deletes to end.',
        'Each line keeps the key and `=` but loses the value.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'DB_HOST=',
          'DB_PORT=',
          'DB_NAME=',
          'DB_USER=',
          'DB_PASS=',
        } },
      },
      expected_keystrokes = {
        {'shift', ';'},
        {'shift', '5'},
        {'n'}, {'o'}, {'r'}, {'m'},
        {'space'},
        {'0'},
        {'f'},
        {'='},
        {'l'},
        {'shift', 'd'},
        {'enter'},
      },
      filetype = 'conf',
    },
    {
      instruction = 'First change `width` to `maxWidth` on line 1 using `cw`. Then use '
        .. '`:2,4norm .` to repeat that same change on lines 2-4.',
      initial_content = {
        'width: 100px;',
        'width: 200px;',
        'width: 300px;',
        'width: auto;',
      },
      initial_cursor = { 1, 0 },
      par = 19,
      hints = {
        'First `cw` on line 1 to change `width` to `maxWidth`, then `<Esc>`.',
        'Then `:2,4norm .` to repeat the `cw` change on lines 2-4.',
        '`.` replays the last edit on each line in the range.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'maxWidth: 100px;',
          'maxWidth: 200px;',
          'maxWidth: 300px;',
          'maxWidth: auto;',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'w'},
        {'m'}, {'a'}, {'x'},
        {'shift', 'w'},
        {'i'}, {'d'}, {'t'}, {'h'},
        {'escape'},
        {'shift', ';'},
        {'2'}, {','}, {'4'},
        {'n'}, {'o'}, {'r'}, {'m'},
        {'space'},
        {'.'},
        {'enter'},
      },
      filetype = 'css',
    },
  },

  keys_introduced = { ':norm', ':%norm', ':norm!' },
  xp_base = 130,

  summary = {
    text = '`:norm` bridges the command line and normal mode. It runs any normal-mode keystrokes '
      .. 'on a range of lines. `:%norm A;` for appending, `:2,5norm I# ` for commenting, '
      .. '`:%norm .` for repeating — these are some of the most practical Ex commands. The command '
      .. 'starts at column 1 on each line, making `I` and `A` especially predictable.',
    key_takeaways = {
      '`:norm {keys}` executes normal-mode commands from the command line',
      '`:%norm A;` appends to every line; `:2,5norm I# ` prepends to a range',
      '`:%norm .` repeats the last change across the entire file',
      '`:norm!` uses default Vim keys (ignores your custom mappings)',
    },
    next_lesson = '9.8',
  },
}
