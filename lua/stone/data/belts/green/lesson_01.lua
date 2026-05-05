-- stone/data/belts/green/lesson_01.lua
-- Lesson 4.1: All Insert Entry Points — i I a A o O gi

return {
  id = '4.1',
  belt = 4,
  lesson = 1,
  title = 'All Insert Entry Points',
  belt_name = 'green',
  estimated_minutes = 5,
  concepts = { 'insert-i', 'insert-I', 'insert-a', 'insert-A', 'insert-o', 'insert-O', 'insert-gi' },

  intro = {
    text = 'Most beginners only use `i` to enter insert mode, but Vim gives you seven different entry '
      .. 'points — each placing your cursor exactly where you need it. `i` inserts before the cursor, '
      .. '`a` inserts after it. `I` jumps to the first non-blank character and inserts, while `A` jumps '
      .. 'to end of line. `o` opens a new line below, `O` opens one above. And `gi` resumes inserting '
      .. 'at the exact position where you last left insert mode — perfect for quick normal-mode detours.',
    key_takeaways = {
      '`i` inserts before cursor, `a` inserts after cursor',
      '`I` inserts at line start (first non-blank), `A` appends at line end',
      '`o` opens line below, `O` opens line above',
      '`gi` resumes insert at last insert position',
    },
    demo = {
      description = 'Watch how different insert entry points place the cursor in different positions.',
      keystrokes = { 'A', ',', ' ', 'w', 'o', 'r', 'l', 'd', '<Esc>', 'O', '-', '-', ' ', 'h', 'e', 'a', 'd', 'e', 'r', '<Esc>' },
      initial_content = {
        'hello',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'Add a semicolon at the end of the statement. Your cursor is at the start of the line. '
        .. 'Use `A` to jump to the end and enter insert mode, then type `;`.',
      initial_content = {
        'let name = "Alice"',
        'let age = 30',
        'let city = "Portland"',
      },
      initial_cursor = { 1, 0 },
      par = 4,
      hints = {
        '`A` moves to end of line and enters insert mode in one keystroke.',
        'After pressing `A`, just type `;` and press `<Esc>`.',
        'Optimal: `A;<Esc>` (4 keystrokes: A, ;, Esc) — but par accounts for the semicolon too.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'let name = "Alice";',
          'let age = 30',
          'let city = "Portland"',
        } },
      },
      expected_keystrokes = {
        {'shift','a'},
        {';'},
        {'escape'},
      },
      filetype = 'javascript',
    },
    {
      instruction = 'Add a comment prefix `// ` at the beginning of the line. Your cursor is in the '
        .. 'middle of the line. Use `I` to jump to the first non-blank character and insert.',
      initial_content = {
        '  console.log("debug output");',
        '  processData(input);',
      },
      initial_cursor = { 1, 14 },
      par = 6,
      hints = {
        '`I` moves to the first non-blank character on the line and enters insert mode.',
        'After pressing `I`, type `// ` then press `<Esc>`.',
        'Optimal: `I// <Esc>` (6 keystrokes: I, /, /, space, Esc) — par is 6.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '  // console.log("debug output");',
          '  processData(input);',
        } },
      },
      expected_keystrokes = {
        {'shift','i'},
        {'/'}, {'/'},
        {'space'},
        {'escape'},
      },
      filetype = 'javascript',
    },
    {
      instruction = 'Add a new line below the function signature with the body `  return nil`. '
        .. 'Your cursor is on the function line. Use `o` to open a line below.',
      initial_content = {
        'function get_value(key)',
        'end',
      },
      initial_cursor = { 1, 0 },
      par = 16,
      hints = {
        '`o` opens a new line below the cursor and enters insert mode.',
        'After pressing `o`, type `  return nil` then press `<Esc>`.',
        'Optimal: `o  return nil<Esc>` (16 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'function get_value(key)',
          '  return nil',
          'end',
        } },
      },
      expected_keystrokes = {
        {'o'},
        {'space'}, {'space'},
        {'r'}, {'e'}, {'t'}, {'u'}, {'r'}, {'n'},
        {'space'},
        {'n'}, {'i'}, {'l'},
        {'escape'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Add a shebang line `#!/usr/bin/env python3` above the first line. '
        .. 'Your cursor is on line 1. Use `O` to open a line above.',
      initial_content = {
        'import sys',
        '',
        'def main():',
        '    print("hello")',
      },
      initial_cursor = { 1, 0 },
      par = 25,
      hints = {
        '`O` opens a new line above the cursor and enters insert mode.',
        'After pressing `O`, type `#!/usr/bin/env python3` then press `<Esc>`.',
        'Optimal: `O#!/usr/bin/env python3<Esc>` (25 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '#!/usr/bin/env python3',
          'import sys',
          '',
          'def main():',
          '    print("hello")',
        } },
      },
      expected_keystrokes = {
        {'shift','o'},
        {'shift','3'},
        {'shift','1'},
        {'/'},
        {'u'}, {'s'}, {'r'},
        {'/'},
        {'b'}, {'i'}, {'n'},
        {'/'},
        {'e'}, {'n'}, {'v'},
        {'space'},
        {'p'}, {'y'}, {'t'}, {'h'}, {'o'}, {'n'}, {'3'},
        {'escape'},
      },
      filetype = 'python',
    },
    {
      instruction = 'Your cursor is on line 2. You previously inserted text on line 1 and left insert mode. '
        .. 'Use `gi` to jump back to where you last inserted and add ` world` after "hello".',
      initial_content = {
        'hello',
        'this is line two',
      },
      initial_cursor = { 2, 5 },
      last_insert_pos = { 1, 5 },
      par = 9,
      hints = {
        '`gi` enters insert mode at the position where you last exited insert mode.',
        'After pressing `gi`, type ` world` then press `<Esc>`.',
        'Optimal: `gi world<Esc>` (9 keystrokes: g, i, space, w, o, r, l, d, Esc)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'hello world',
          'this is line two',
        } },
      },
      expected_keystrokes = {
        {'g'}, {'i'},
        {'space'},
        {'w'}, {'o'}, {'r'}, {'l'}, {'d'},
        {'escape'},
      },
      filetype = 'text',
    },
  },

  keys_introduced = { 'i', 'I', 'a', 'A', 'o', 'O', 'gi' },
  xp_base = 100,

  summary = {
    text = 'Choosing the right insert entry point saves you from repositioning before typing. '
      .. '`A` and `I` handle line ends and starts, `o` and `O` handle new lines, and `gi` lets '
      .. 'you bounce back to your last insert position after a quick normal-mode operation.',
    key_takeaways = {
      '`A` to append at end of line — great for adding semicolons, commas, closing brackets',
      '`I` to insert at line start — great for adding comments or indentation prefixes',
      '`o`/`O` to open lines — faster than pressing `A<Enter>` or `ko`',
      '`gi` to resume where you left off — avoids re-navigating after a normal-mode detour',
    },
    next_lesson = '4.2',
  },
}
