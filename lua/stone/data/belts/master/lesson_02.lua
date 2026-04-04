-- stone/data/belts/master/lesson_02.lua
-- Lesson 12.2: The Dot Formula

return {
  id = '12.2',
  belt = 12,
  lesson = 2,
  title = 'The Dot Formula',
  belt_name = 'master',
  estimated_minutes = 10,
  concepts = { 'dot-repeat', 'dot-formula', 'repeatable-changes', 'search-and-dot' },

  intro = {
    text = 'The `.` command repeats your last change, but its true power depends on how you structure '
      .. 'that change. The "dot formula" is a discipline: craft your first edit so that `.` replays it '
      .. 'perfectly at each subsequent location. This means favoring `ciw` over `bce`, using `f`/`/` to '
      .. 'navigate, and thinking one step ahead about what the repeat will do.',
    key_takeaways = {
      '`.` repeats the last change — structure your edits to make that repeat useful',
      '`ciw` is more repeatable than `bce` because it works regardless of cursor position within the word',
      'The formula: make a change, move to next target, press `.`',
      'Use `/pattern` + `n` + `.` to apply the same edit across a file',
      'Compound changes (`c`, `s`, `A`, `I`) are better dot targets than multiple small edits',
    },
    demo = {
      description = 'Watch how `ciwuser<Esc>` followed by `n.n.` renames variables efficiently.',
      keystrokes = { 'c', 'i', 'w', 'u', 's', 'e', 'r', '<Esc>', 'n', '.', 'n', '.' },
      initial_content = {
        'local client = get_client()',
        'print(client.name)',
        'save(client)',
      },
      initial_cursor = { 1, 6 },
    },
  },

  exercises = {
    {
      instruction = 'Each line assigns a value to `var`. Change all three occurrences of `var` to '
        .. '`config` using `ciw` for the first edit, then `.` to repeat. Use `j0w` or a search to '
        .. 'navigate between occurrences.',
      initial_content = {
        'local var = {}',
        'var.timeout = 5000',
        'var.retries = 3',
        'return var',
      },
      initial_cursor = { 1, 6 },
      par = 20,
      hints = {
        'Type `ciw` to change the word under the cursor, then type `config` and press `<Esc>`.',
        'Move to the next `var` on line 2 (e.g., `j0`) and press `.` to repeat the change.',
        'Use `ciwconfig<Esc>` on line 1, then `j0.` for line 2, `j0.` for line 3, `j0w.` for line 4.',
      },
      validation = {
        {
          type = 'buffer_match',
          expected = {
            'local config = {}',
            'config.timeout = 5000',
            'config.retries = 3',
            'return config',
          },
        },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Every function parameter uses `string` as its type. Change each `string` to '
        .. '`str` using a single `ciw` edit and then `.` for the rest. Use `f` or `w` to navigate.',
      initial_content = {
        'def format_record(name: string, email: string, role: string) -> string:',
        '    return f"{name} <{email}> ({role})"',
      },
      initial_cursor = { 1, 24 },
      par = 18,
      hints = {
        'Position cursor on the first `string` and use `ciwstr<Esc>` to change it.',
        'Use `f:w` or `W` to move to the next `string` parameter type, then press `.`.',
        'Repeat the navigation and `.` for each remaining `string` — four total.',
      },
      validation = {
        {
          type = 'buffer_match',
          expected = {
            'def format_record(name: str, email: str, role: str) -> str:',
            '    return f"{name} <{email}> ({role})"',
          },
        },
      },
      filetype = 'python',
    },
    {
      instruction = 'Each list item is missing a trailing comma. Use `A,<Esc>` on the first item to '
        .. 'append a comma at end of line, then `j.` to repeat on each subsequent line. Do NOT add '
        .. 'a comma to the last item (line 6).',
      initial_content = {
        'local colors = {',
        '  "red"',
        '  "green"',
        '  "blue"',
        '  "yellow"',
        '  "purple"',
        '}',
      },
      initial_cursor = { 2, 0 },
      par = 10,
      hints = {
        '`A` moves to end of line and enters Insert mode — perfect for appending a comma.',
        'Type `A,<Esc>` on line 2, then `j.` to repeat on line 3, and so on.',
        'Do this for lines 2 through 5 only. Line 6 is the last item and should not have a trailing comma.',
      },
      validation = {
        {
          type = 'buffer_match',
          expected = {
            'local colors = {',
            '  "red",',
            '  "green",',
            '  "blue",',
            '  "yellow",',
            '  "purple"',
            '}',
          },
        },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Each `console.log` call should be wrapped in an `if (DEBUG)` guard. On line 2, '
        .. 'use `I` to prepend `if (DEBUG) ` before the `console.log`. Then use `j.` to repeat the '
        .. 'same insertion on lines 3 and 4.',
      initial_content = {
        'function processData(items) {',
        '  console.log("start processing");',
        '  console.log("item count:", items.length);',
        '  console.log("first item:", items[0]);',
        '  return items.map(transform);',
        '}',
      },
      initial_cursor = { 2, 0 },
      par = 20,
      hints = {
        '`I` moves to the first non-blank character and enters Insert mode.',
        'Type `Iif (DEBUG) <Esc>` to prepend the guard on line 2.',
        'Press `j.` to move down and repeat the insertion on lines 3 and 4.',
      },
      validation = {
        {
          type = 'buffer_match',
          expected = {
            'function processData(items) {',
            '  if (DEBUG) console.log("start processing");',
            '  if (DEBUG) console.log("item count:", items.length);',
            '  if (DEBUG) console.log("first item:", items[0]);',
            '  return items.map(transform);',
            '}',
          },
        },
      },
      filetype = 'javascript',
    },
  },

  keys_introduced = { '.', 'ciw', 'A_append', 'I_insert', 'n_dot_pattern' },
  xp_base = 145,

  summary = {
    text = 'The dot formula transforms Vim from a text editor into an edit multiplier. The discipline '
      .. 'is simple: before making a change, ask yourself "will `.` do the right thing at the next '
      .. 'location?" If yes, you have a dot-repeatable edit. If not, restructure your change. '
      .. 'Favor `ciw` over manual navigation, `A`/`I` for line-edge edits, and `/pattern` + `n.` for '
      .. 'scattered targets.',
    key_takeaways = {
      'Structure your first edit so `.` repeats it perfectly at each new location',
      '`ciw` is more reliably repeatable than `bce` or manual character-level edits',
      '`A` (append to EOL) and `I` (insert at first non-blank) make great dot targets',
      'The `/pattern` + `n` + `.` workflow is a manual, precise find-and-replace',
    },
    next_lesson = '12.3',
  },
}
