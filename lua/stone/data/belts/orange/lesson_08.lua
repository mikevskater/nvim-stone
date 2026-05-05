-- stone/data/belts/orange/lesson_08.lua
-- Lesson 3.8: Visual Mode: Block — Ctrl-v, I, A, c, r

local C = {
  lua_vars = {
    'name = "config"',
    'version = "1.0.0"',
    'debug = false',
  },
  c_ints = {
    'int width = 800',
    'int height = 600',
    'int depth = 32',
  },
  rust_pubs = {
    'pub fn connect(host: &str) {}',
    'pub fn disconnect() {}',
    'pub fn send(data: &[u8]) {}',
  },
  yaml_indent4 = {
    '    name: "stone",',
    '    version: "0.1",',
    '    license: "MIT",',
  },
  py_todo = {
    'x = 1',
    'y = 2',
    'z = 3',
    'total = x + y + z',
  },
  html_list = {
    '<li>Apple</li>',
    '<li>Banana</li>',
    '<li>Cherry</li>',
  },
  sql_rows = {
    'INSERT INTO items VALUES (1)',
    'INSERT INTO items VALUES (2)',
    'INSERT INTO items VALUES (3)',
  },
  js_comment = {
    'console.log("first");',
    'console.log("second");',
    'console.log("third");',
  },
}

return {
  id = '3.8',
  belt = 3,
  lesson = 8,
  title = 'Visual Mode: Block',
  belt_name = 'orange',
  estimated_minutes = 6,
  concepts = { 'visual-block', 'column-editing', 'block-insert', 'block-append' },

  intro = {
    text = 'Block Visual mode (`Ctrl-v`) selects a rectangular column of text. This is one of Vim\'s '
      .. 'most powerful features for editing structured or aligned text. After selecting a block, '
      .. 'press `I` to insert text at the start of every line in the selection, `A` to append after '
      .. 'the block, `c` to change the block content, or `r` to replace every character in the block '
      .. 'with a single character. The changes appear on all lines after you press `Esc`.',
    key_takeaways = {
      '`Ctrl-v` enters block (column) Visual mode',
      '`I` inserts before the block on every line, `A` appends after it',
      '`c` changes the block, `r` replaces every character in the block',
    },
  },

  exercises = {
    -- 1. Ctrl-v + I — prepend to multiple lines
    {
      instruction = 'These three variable declarations are missing the `local` keyword. '
        .. 'Use `Ctrl-v` to start block selection on line 1, `jj` to extend down two lines, '
        .. 'then `I` to insert `local ` (with trailing space) at the start. Press `Esc` when done.',
      initial_content = C.lua_vars,
      initial_cursor = { 1, 0 },
      par = 11,
      hints = {
        'Press `Ctrl-v` then `jj` to select a block spanning 3 lines at column 0.',
        'Press `I` (capital) to enter Insert mode at the block start, type `local `, then `Esc`.',
        'Optimal: `<C-v>jjIlocal <Esc>` (11 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local name = "config"',
          'local version = "1.0.0"',
          'local debug = false',
        } },
      },
      expected_keystrokes = {
        {'ctrl','v'}, {'j'}, {'j'},
        {'shift','i'},
        {'l'}, {'o'}, {'c'}, {'a'}, {'l'}, {'space'},
        {'escape'},
      },
      filetype = 'lua',
    },
    -- 2. Ctrl-v + I — comment out three lines
    {
      instruction = 'Comment out the three log statements by prepending `// ` to each. Use `Ctrl-v` '
        .. 'on line 1 col 0, extend down with `jj`, then `I// <Esc>`.',
      initial_content = C.js_comment,
      initial_cursor = { 1, 0 },
      par = 8,
      hints = {
        '`<C-v>jj` creates a 3-line block at column 0.',
        '`I// ` inserts at the start of every selected line after Esc.',
        'Optimal: `<C-v>jjI// <Esc>` (8 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '// console.log("first");',
          '// console.log("second");',
          '// console.log("third");',
        } },
      },
      expected_keystrokes = {
        {'ctrl','v'}, {'j'}, {'j'},
        {'shift','i'},
        {'/'}, {'/'}, {'space'},
        {'escape'},
      },
      filetype = 'javascript',
    },
    -- 3. Ctrl-v + A — append to end of each line
    {
      instruction = 'Add a semicolon at the end of each of the three lines. '
        .. 'Use `Ctrl-v` to start block mode on line 1, extend down with `jj`, '
        .. 'press `$` to extend to end of each line, then `A;` and `Esc`.',
      initial_content = C.c_ints,
      initial_cursor = { 1, 0 },
      par = 7,
      hints = {
        'Press `Ctrl-v` then `jj` to start a block selection spanning 3 lines.',
        'Press `$` to extend each line to its end, then `A` to append after the selection.',
        'Optimal: `<C-v>jj$A;<Esc>` (7 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'int width = 800;',
          'int height = 600;',
          'int depth = 32;',
        } },
      },
      expected_keystrokes = {
        {'ctrl','v'}, {'j'}, {'j'},
        {'shift','4'},
        {'shift','a'},
        {';'},
        {'escape'},
      },
      filetype = 'c',
    },
    -- 4. Ctrl-v + A — append text to multiple lines
    {
      instruction = 'Add ` -- done` after each TODO line (1-3). Use `Ctrl-v` to start block mode '
        .. 'on line 1, `jj` to extend to line 3, `$` to reach the end of each, then `A -- done<Esc>`.',
      initial_content = C.py_todo,
      initial_cursor = { 1, 0 },
      par = 14,
      hints = {
        '`<C-v>jj$` selects to the end of each of 3 lines.',
        '`A` enters Insert mode after the end of the block — type ` -- done` then Esc.',
        'Optimal: `<C-v>jj$A -- done<Esc>` (14 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'x = 1 -- done',
          'y = 2 -- done',
          'z = 3 -- done',
          'total = x + y + z',
        } },
      },
      expected_keystrokes = {
        {'ctrl','v'}, {'j'}, {'j'},
        {'shift','4'},
        {'shift','a'},
        {'space'},
        {'-'}, {'-'},
        {'space'},
        {'d'}, {'o'}, {'n'}, {'e'},
        {'escape'},
      },
      filetype = 'python',
    },
    -- 5. Ctrl-v + r — replace a column
    {
      instruction = 'Replace the access modifier column. Each line starts with `pub `. '
        .. 'Use `Ctrl-v` on line 1 column 0, extend down with `jj`, select 3 characters '
        .. 'right with `ll`, and press `r-` to replace each character with a dash.',
      initial_content = C.rust_pubs,
      initial_cursor = { 1, 0 },
      par = 7,
      hints = {
        'Press `Ctrl-v` then `jj` to start a 3-line block, then `ll` to widen it to 3 columns.',
        'Press `r-` to replace every selected character with a dash.',
        'Optimal: `<C-v>jjllr-` (7 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '--- fn connect(host: &str) {}',
          '--- fn disconnect() {}',
          '--- fn send(data: &[u8]) {}',
        } },
      },
      expected_keystrokes = {
        {'ctrl','v'}, {'j'}, {'j'},
        {'l'}, {'l'},
        {'r'}, {'-'},
      },
      filetype = 'rust',
    },
    -- 6. Ctrl-v + r — replace column with space
    {
      instruction = 'Replace the opening `<li>` tags with 4 spaces on all three lines. Use `Ctrl-v` '
        .. 'on line 1 col 0, `jj` + `lll` to select a 4x3 block, then `r` followed by a space.',
      initial_content = C.html_list,
      initial_cursor = { 1, 0 },
      par = 8,
      hints = {
        '`<C-v>jjlll` selects 4 columns across 3 lines.',
        '`r` + <space> replaces every char in the block with a space.',
        'Optimal: `<C-v>jjlllr<Space>` (8 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '    Apple</li>',
          '    Banana</li>',
          '    Cherry</li>',
        } },
      },
      expected_keystrokes = {
        {'ctrl','v'}, {'j'}, {'j'},
        {'l'}, {'l'}, {'l'},
        {'r'}, {'space'},
      },
      filetype = 'html',
    },
    -- 7. Ctrl-v + c — change a column block
    {
      instruction = 'Change the indentation prefix on lines 1-3. Each line is indented with 4 spaces. '
        .. 'Select the first 4 columns across all 3 lines using `Ctrl-v` + `jj` + `lll`, '
        .. 'then press `c`, type 2 spaces as the new indent, and press `Esc`.',
      initial_content = C.yaml_indent4,
      initial_cursor = { 1, 0 },
      par = 10,
      hints = {
        'Start block selection with `Ctrl-v`, extend with `jj` down and `lll` right to cover 4 columns.',
        'Press `c` to change the block, type two spaces, then `Esc`.',
        'Optimal: `<C-v>jjlllc  <Esc>` (10 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '  name: "stone",',
          '  version: "0.1",',
          '  license: "MIT",',
        } },
      },
      expected_keystrokes = {
        {'ctrl','v'}, {'j'}, {'j'},
        {'l'}, {'l'}, {'l'},
        {'c'},
        {'space'}, {'space'},
        {'escape'},
      },
      filetype = 'yaml',
    },
    -- 8. Ctrl-v + c — change a numeric column
    {
      instruction = 'Change the integer literal at the end of each INSERT statement from 1/2/3 to 0. '
        .. 'Your cursor is on the `1` of line 1. Use `<C-v>jj` to select the column, then `c0<Esc>`.',
      initial_content = C.sql_rows,
      -- 'INSERT INTO items VALUES (1)'
      --                            1(26)
      initial_cursor = { 1, 26 },
      par = 6,
      hints = {
        'Select the single column with `<C-v>jj` — one char wide, three rows tall.',
        'Change it with `c`, type `0`, then `Esc`.',
        'Optimal: `<C-v>jjc0<Esc>` (6 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'INSERT INTO items VALUES (0)',
          'INSERT INTO items VALUES (0)',
          'INSERT INTO items VALUES (0)',
        } },
      },
      expected_keystrokes = {
        {'ctrl','v'}, {'j'}, {'j'},
        {'c'}, {'0'},
        {'escape'},
      },
      filetype = 'sql',
    },
  },

  keys_introduced = { '<C-v>', '<C-v> + I', '<C-v> + A', '<C-v> + c', '<C-v> + r' },
  xp_base = 120,

  summary = {
    text = 'Block Visual mode unlocks true column editing. Prepend text to multiple lines with `I`, '
      .. 'append with `A`, replace entire columns with `r`, or change them with `c`. Whenever you '
      .. 'see vertically aligned text that needs the same edit, reach for `Ctrl-v`.',
    key_takeaways = {
      '`Ctrl-v` selects a rectangular block across lines',
      '`I` inserts before the block on all lines, `A` appends after it',
      '`r` replaces every character in the block, `c` changes the block content',
    },
    next_lesson = '3.9',
  },
}
