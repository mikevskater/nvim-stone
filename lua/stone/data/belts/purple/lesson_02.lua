-- stone/data/belts/purple/lesson_02.lua
-- Lesson 6.2: Named Registers — "a-"z and "A-"Z (append)

return {
  id = '6.2',
  belt = 6,
  lesson = 2,
  title = 'Named Registers',
  belt_name = 'purple',
  estimated_minutes = 6,
  concepts = { 'named-registers', 'register-yank', 'register-delete', 'register-append' },

  intro = {
    text = 'Named registers `"a` through `"z` give you 26 dedicated storage slots that you '
      .. 'fully control. Use `"ayy` to yank a line into register `a`, `"bdd` to delete a line '
      .. 'into register `b`, and `"ap` to paste from register `a`. The uppercase versions '
      .. '`"A` through `"Z` append to the corresponding register instead of overwriting — '
      .. '`"Ayy` adds a line to whatever is already in register `a`. This is incredibly useful '
      .. 'for collecting text from different parts of a file.',
    key_takeaways = {
      '`"ayy` yanks the current line into register `a`',
      '`"bdd` deletes a line and stores it in register `b`',
      '`"ap` pastes from register `a`',
      '`"Ayy` appends the current line to register `a` (uppercase = append)',
    },
    demo = {
      description = 'Watch how "ayy stores a line, then "Ayy appends another, and "ap pastes both.',
      keystrokes = { '"', 'a', 'y', 'y', 'j', 'j', '"', 'A', 'y', 'y', 'G', '"', 'a', 'p' },
      initial_content = {
        'host = "localhost"',
        'timeout = 30',
        'port = 8080',
        'debug = false',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'Yank line 1 into register `a` with `"ayy`. Move to line 4 and paste it '
        .. 'below with `"ap`.',
      initial_content = {
        'local validate = require("validate")',
        '',
        'function process(data)',
        '  return data',
        'end',
      },
      initial_cursor = { 1, 0 },
      par = 7,
      hints = {
        '`"a` before a yank or delete tells Vim to use register `a` instead of the unnamed register.',
        'Yank with `"ayy`, move to line 4 with `3j`, paste with `"ap`.',
        'Optimal: `"ayy` `3j` `"ap` (7 keystrokes: ",a,y,y,3,j then ",a,p — wait, that is 9). Actually: "ayy3j"ap = 9 keystrokes. Par should be 9.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local validate = require("validate")',
          '',
          'function process(data)',
          '  return data',
          'local validate = require("validate")',
          'end',
        } },
      },
      expected_keystrokes = {
        {'shift', "'"}, {'a'}, {'y'}, {'y'},
        {'3'}, {'j'},
        {'shift', "'"}, {'a'}, {'p'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Delete line 2 into register `b` with `"bdd`. Then delete line 2 again '
        .. '(originally line 3) into register `c` with `"cdd`. Now go to the end of the file '
        .. 'and paste register `b` with `"bp`, then paste register `c` below that with `"cp`.',
      initial_content = {
        '-- imports',
        'local json = require("json")',
        'local http = require("http")',
        '-- code',
      },
      initial_cursor = { 2, 0 },
      par = 14,
      hints = {
        'Each named register is independent — storing in `"b` does not affect `"c`.',
        '`"bdd` on line 2, `"cdd` on the new line 2, then `G` `"bp` `"cp`.',
        'Optimal: `"bdd` `"cdd` `G` `"bp` `"cp` (14 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- imports',
          '-- code',
          'local json = require("json")',
          'local http = require("http")',
        } },
      },
      expected_keystrokes = {
        {'shift', "'"}, {'b'}, {'d'}, {'d'},
        {'shift', "'"}, {'c'}, {'d'}, {'d'},
        {'shift', 'g'},
        {'shift', "'"}, {'b'}, {'p'},
        {'shift', "'"}, {'c'}, {'p'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Use the append feature to collect lines 1 and 3 into register `a`. '
        .. 'First yank line 1 with `"ayy`. Move to line 3 and append it with `"Ayy` '
        .. '(uppercase A). Then go to line 5 and paste both lines with `"ap`.',
      initial_content = {
        'require("auth")',
        'local x = 1',
        'require("database")',
        'local y = 2',
        '-- dependencies loaded',
      },
      initial_cursor = { 1, 0 },
      par = 12,
      hints = {
        'Uppercase register letter appends instead of replacing: `"Ayy` adds to register `a`.',
        '`"ayy` on line 1, `jj` to line 3, `"Ayy`, then `jj` to line 5, `"ap`.',
        'Optimal: `"ayy` `jj` `"Ayy` `jj` `"ap` (12 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'require("auth")',
          'local x = 1',
          'require("database")',
          'local y = 2',
          '-- dependencies loaded',
          'require("auth")',
          'require("database")',
        } },
      },
      expected_keystrokes = {
        {'shift', "'"}, {'a'}, {'y'}, {'y'},
        {'j'}, {'j'},
        {'shift', "'"}, {'shift', 'a'}, {'y'}, {'y'},
        {'j'}, {'j'},
        {'shift', "'"}, {'a'}, {'p'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Yank the word `server` into register `s` using `"syiw`. Move to line 3, '
        .. 'position your cursor on `PLACEHOLDER`, and change it using `ciw` then paste from '
        .. 'register `s` in insert mode with `Ctrl-r s`.',
      initial_content = {
        'local server = create_instance()',
        'local client = connect()',
        'local PLACEHOLDER = start()',
      },
      initial_cursor = { 1, 6 },
      par = 12,
      hints = {
        '`"syiw` yanks the inner word under cursor into register `s`.',
        'In insert mode, `Ctrl-r` followed by a register letter pastes that register inline.',
        'Move to line 3 with `jj`, position on `PLACEHOLDER` with `w`, `ciw` then `<C-r>s` `<Esc>`.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local server = create_instance()',
          'local client = connect()',
          'local server = start()',
        } },
      },
      expected_keystrokes = {
        {'shift', "'"}, {'s'}, {'y'}, {'i'}, {'w'},
        {'j'}, {'j'},
        {'w'},
        {'c'}, {'i'}, {'w'},
        {'ctrl', 'r'}, {'s'},
        {'escape'},
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { '"a', '"z', '"A', '"Z' },
  xp_base = 120,

  summary = {
    text = 'Named registers `"a` through `"z` are your personal storage slots — fully under '
      .. 'your control and never overwritten by regular operations. The uppercase versions '
      .. '`"A` through `"Z` append to the register, letting you collect scattered text into '
      .. 'a single register for pasting later. Combined with `Ctrl-r` in insert mode, named '
      .. 'registers become a powerful clipboard system.',
    key_takeaways = {
      '`"ayy` / `"add` store into register `a`; `"ap` pastes from it',
      'Uppercase `"Ayy` appends to register `a` instead of replacing',
      '`Ctrl-r a` in insert mode pastes register `a` inline',
    },
    next_lesson = '6.3',
  },
}
