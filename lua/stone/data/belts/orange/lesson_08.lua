-- stone/data/belts/orange/lesson_08.lua
-- Lesson 3.8: Visual Mode: Block — Ctrl-v, I, A, c, r

return {
  id = '3.8',
  belt = 3,
  lesson = 8,
  title = 'Visual Mode: Block',
  belt_name = 'orange',
  estimated_minutes = 5,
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
    {
      instruction = 'These three variable declarations are missing the `local` keyword. '
        .. 'Use `Ctrl-v` to start block selection on line 1, `jj` to extend down two lines, '
        .. 'then `I` to insert `local ` (with trailing space) at the start. Press `Esc` when done.',
      initial_content = {
        'name = "config"',
        'version = "1.0.0"',
        'debug = false',
      },
      initial_cursor = { 1, 0 },
      par = 11,
      hints = {
        'Press `Ctrl-v` then `jj` to select a block spanning 3 lines at column 0.',
        'Press `I` (capital) to enter Insert mode at the block start, type `local `, then `Esc`.',
        'Optimal: `<C-v>jjIlocal <Esc>` (11 keystrokes: Ctrl-v, j, j, I, 6 chars, Esc)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local name = "config"',
          'local version = "1.0.0"',
          'local debug = false',
        } },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Add a semicolon at the end of each of the three lines. '
        .. 'Use `Ctrl-v` to start block mode on line 1, extend down with `jj`, '
        .. 'press `$` to extend to end of each line, then `A;` and `Esc`.',
      initial_content = {
        'int width = 800',
        'int height = 600',
        'int depth = 32',
      },
      initial_cursor = { 1, 0 },
      par = 7,
      hints = {
        'Press `Ctrl-v` then `jj` to start a block selection spanning 3 lines.',
        'Press `$` to extend each line to its end, then `A` to append after the selection.',
        'Optimal: `<C-v>jj$A;` then `<Esc>` (7 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'int width = 800;',
          'int height = 600;',
          'int depth = 32;',
        } },
      },
      filetype = 'c',
    },
    {
      instruction = 'Replace the access modifier column. Each line starts with `pub `. '
        .. 'Use `Ctrl-v` on line 1 column 0, extend down with `jj`, select 3 characters '
        .. 'right with `ll`, and press `r-` to replace each character with a dash (for a quick visual marker).',
      initial_content = {
        'pub fn connect(host: &str) {}',
        'pub fn disconnect() {}',
        'pub fn send(data: &[u8]) {}',
      },
      initial_cursor = { 1, 0 },
      par = 7,
      hints = {
        'Press `Ctrl-v` then `jj` to start a 3-line block, then `ll` to widen it to 3 columns.',
        'Press `r-` to replace every selected character with a dash.',
        'Optimal: `<C-v>jjllr-` (7 keystrokes: Ctrl-v, j, j, l, l, r, -)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '--- fn connect(host: &str) {}',
          '--- fn disconnect() {}',
          '--- fn send(data: &[u8]) {}',
        } },
      },
      filetype = 'rust',
    },
    {
      instruction = 'Change the indentation prefix on lines 1-3. Each line is indented with 4 spaces. '
        .. 'Select the first 4 columns across all 3 lines using `Ctrl-v` + `jj` + `lll`, '
        .. 'then press `c`, type 2 spaces as the new indent, and press `Esc`.',
      initial_content = {
        '    name: "stone",',
        '    version: "0.1",',
        '    license: "MIT",',
      },
      initial_cursor = { 1, 0 },
      par = 10,
      hints = {
        'Start block selection with `Ctrl-v`, extend with `jj` down and `lll` right to cover 4 columns.',
        'Press `c` to change the block, type two spaces, then `Esc`.',
        'Optimal: `<C-v>jjlllc  <Esc>` (10 keystrokes: Ctrl-v, j, j, l, l, l, c, space, space, Esc)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '  name: "stone",',
          '  version: "0.1",',
          '  license: "MIT",',
        } },
      },
      filetype = 'yaml',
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
