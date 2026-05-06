-- stone/data/belts/purple/lesson_09.lua
-- Lesson 6.9: Local Marks — ma-mz 'a `a

return {
  id = '6.9',
  belt = 6,
  lesson = 9,
  title = 'Local Marks',
  belt_name = 'purple',
  estimated_minutes = 6,
  concepts = { 'set-mark', 'jump-to-mark-line', 'jump-to-mark-exact', 'mark-navigation' },

  intro = {
    text = 'Marks are like bookmarks in your file. Press `ma` to set mark `a` at the current '
      .. 'cursor position. Later, press `\'a` to jump to the line of mark `a`, or `` `a `` '
      .. 'to jump to the exact line and column. Lowercase marks (`a`-`z`) are local to the '
      .. 'current buffer — each file has its own set. Marks persist across editing sessions '
      .. 'and survive undo/redo. They are essential for navigating large files: set a mark '
      .. 'before jumping away, then return instantly.',
    key_takeaways = {
      '`ma` sets mark `a` at the current cursor position',
      "`'a` jumps to the line of mark `a` (first non-blank character)",
      '`` `a `` jumps to the exact line and column of mark `a`',
      'Lowercase marks `a`-`z` are local to the buffer',
    },
    demo = {
      description = 'Watch how ma sets a mark, then `a returns to the exact spot after navigating away.',
      keystrokes = { 'm', 'a', 'G', '`', 'a' },
      initial_content = {
        'function setup()',
        '  local config = load()',
        '  -- mark this spot',
        '  apply(config)',
        'end',
        '',
        'function teardown()',
        '  cleanup()',
        'end',
      },
      initial_cursor = { 3, 2 },
    },
  },

  exercises = {
    {
      instruction = 'Set mark `a` on line 1 with `ma`. Jump to the last line with `G`. '
        .. 'Then jump back to mark `a` with `\'a`.',
      initial_content = {
        'function connect()',
        '  local socket = create_socket()',
        '  socket:bind("0.0.0.0", 8080)',
        '  socket:listen()',
        '  return socket',
        'end',
        '',
        'function disconnect(socket)',
        '  socket:close()',
        'end',
      },
      initial_cursor = { 1, 0 },
      par = 5,
      hints = {
        '`ma` sets mark `a` at the cursor. `G` jumps to the last line.',
        "`'a` jumps to the line of mark `a`. The cursor lands on the first non-blank character.",
        "Optimal: `ma` `G` `'a` (5 keystrokes: m,a,G,',a)",
      },
      validation = {
        { type = 'cursor_position', target = { 1, 0 } },
      },
      expected_keystrokes = {
        {'m'}, {'a'},
        {'shift', 'g'},
        {"'"}, {'a'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Set mark `a` on line 3 with `ma`. Set mark `b` on line 7 with `mb`. '
        .. 'Jump to the end with `G`, then jump to mark `b` with `\'b`, then to mark `a` with `\'a`.',
      initial_content = {
        '-- section 1',
        'init()',
        'configure()',
        '',
        '-- section 2',
        'validate()',
        'process()',
        '',
        '-- section 3',
        'finalize()',
      },
      initial_cursor = { 3, 0 },
      par = 9,
      hints = {
        'Set marks with `ma` and `mb` at different positions to create navigation points.',
        "`ma` on line 3, `4j` `mb` on line 7, `G` then `'b` then `'a`.",
        "Optimal: `ma` `4j` `mb` `G` `'b` `'a` (9 keystrokes: m,a,4,j,m,b,G,',b,',a)",
      },
      validation = {
        { type = 'cursor_position', target = { 3, 0 } },
      },
      expected_keystrokes = {
        {'m'}, {'a'},
        {'4'}, {'j'},
        {'m'}, {'b'},
        {'shift', 'g'},
        {"'"}, {'b'},
        {"'"}, {'a'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Position on column 10 of line 2 (the `c` in `create`). Set mark `c` with `mc`. '
        .. 'Move to line 5 with `3j`. Now use backtick `` `c `` to jump back to the exact column '
        .. 'position (not just the line).',
      initial_content = {
        'function build()',
        '  local create = function()',
        '    return {}',
        '  end',
        '  return create()',
        'end',
      },
      initial_cursor = { 2, 8 },
      par = 6,
      hints = {
        "Backtick mark (`` `c ``) jumps to exact line AND column. Single quote (`'c`) jumps to line only.",
        '`mc` sets mark at line 2 col 8, `3j` moves away, `` `c `` returns exactly.',
        'Optimal: `mc` `3j` `` `c `` (6 keystrokes: m,c,3,j,`,c)',
      },
      validation = {
        { type = 'cursor_position', target = { 2, 8 } },
      },
      expected_keystrokes = {
        {'m'}, {'c'},
        {'3'}, {'j'},
        {'`'}, {'c'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Set mark `a` on line 1. Delete lines 5-6 with `5Gjd6G` or by going to line 5 '
        .. 'and typing `2dd`. Then jump to mark `a` to verify it still exists.',
      initial_content = {
        'local important = true',
        'local data = {}',
        'local config = {}',
        '',
        '-- remove these',
        '-- remove these too',
        '',
        'return important',
      },
      initial_cursor = { 1, 0 },
      par = 7,
      hints = {
        'Marks survive edits above and below them — they track the line they were set on.',
        "`ma` on line 1, then `4j` `2dd` to delete lines 5-6, then `'a` to return.",
        "Optimal: `ma` `4j` `2dd` `'a` (7 keystrokes: m,a,4,j,2,d,d,',a — 8)",
      },
      validation = {
        { type = 'cursor_position', target = { 1, 0 } },
      },
      expected_keystrokes = {
        {'m'}, {'a'},
        {'4'}, {'j'},
        {'2'}, {'d'}, {'d'},
        {"'"}, {'a'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Use marks with operators: set mark `a` on line 2. Move to line 5. '
        .. "Delete from the current line back to mark `a` using `d'a`. This deletes "
        .. 'lines 2 through 5.',
      initial_content = {
        '-- header',
        'remove1 = true',
        'remove2 = true',
        'remove3 = true',
        'remove4 = true',
        '-- footer',
      },
      initial_cursor = { 2, 0 },
      par = 7,
      hints = {
        "Operators like `d`, `y`, `c` work with marks: `d'a` deletes from cursor to mark `a`.",
        "`ma` on line 2, `3j` to line 5, `d'a` deletes lines 2-5 inclusive.",
        "Optimal: `ma` `3j` `d'a` (7 keystrokes: m,a,3,j,d,',a)",
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- header',
          '-- footer',
        } },
      },
      expected_keystrokes = {
        {'m'}, {'a'},
        {'3'}, {'j'},
        {'d'}, {"'"}, {'a'},
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { 'ma', "'a", '`a' },
  xp_base = 120,

  summary = {
    text = 'Local marks turn cursor positions into named waypoints you can jump back to '
      .. "instantly. Use `'a` for line-level jumps and `` `a `` for exact column positioning. "
      .. 'Marks also work as targets for operators — `d\'a` deletes from the cursor to mark `a`, '
      .. '`y\'a` yanks the range. Build the habit of setting a mark before jumping to a distant '
      .. 'part of the file so you always have a way back.',
    key_takeaways = {
      '`m{letter}` sets a mark, `\'{letter}` jumps to line, `` `{letter} `` jumps to exact position',
      'Marks work with operators: `d\'a`, `y\'a`, `c\'a` for range operations',
      'Marks survive edits and persist across sessions — use them freely',
    },
    next_lesson = '6.10',
  },
}
