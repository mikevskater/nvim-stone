-- stone/data/belts/master/lesson_04.lua
-- Lesson 12.4: VimGolf Challenge: Hard

return {
  id = '12.4',
  belt = 12,
  lesson = 4,
  title = 'VimGolf Challenge: Hard',
  belt_name = 'master',
  estimated_minutes = 15,
  concepts = { 'vimgolf-hard', 'macro-optimization', 'substitution-chains', 'visual-block-transforms' },

  intro = {
    text = 'These advanced VimGolf challenges demand creative combinations of macros, substitutions, '
      .. 'visual block mode, and operator chains. Each puzzle has a tight par score — you will need '
      .. 'to think carefully about the most efficient sequence of keystrokes. Avoid brute-force '
      .. 'approaches; instead, look for patterns you can exploit with a single command or a short macro.',
    key_takeaways = {
      'Combine `:s` with `\\=` sub-replace expressions for computed replacements',
      'Visual block mode (`Ctrl-v`) can transform columnar data in one operation',
      'Short macros recorded with `qq` and replayed with `@q` beat repetitive editing',
      'Chaining operators like `gU`, `gq`, `g~` with motions saves keystrokes',
    },
    demo = {
      description = 'Watch a substitution transform a list of constants into an enum in minimal keystrokes.',
      keystrokes = { ':', '%', 's', '/', '^', '/', '  ', '<CR>' },
      initial_content = {
        'STATUS_OK',
        'STATUS_ERROR',
        'STATUS_PENDING',
        'STATUS_TIMEOUT',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'Transform this CSV header row into a SQL CREATE TABLE column list. Each comma-separated '
        .. 'name should become its own line with `  name TEXT,` format. The last line should not have a '
        .. 'trailing comma. Use substitution and careful editing to achieve this in minimal keystrokes.',
      initial_content = {
        'user_id,username,email,created_at',
      },
      initial_cursor = { 1, 0 },
      par = 28,
      hints = {
        'Use `:s/,/\\r/g` to split the comma-separated values onto separate lines.',
        'Then use a substitution like `:%s/.*$/  \\0 TEXT,/` to wrap each line.',
        'Finally, remove the trailing comma from the last line with `$x` on that line.',
      },
      validation = {
        {
          type = 'buffer_match',
          expected = {
            '  user_id TEXT,',
            '  username TEXT,',
            '  email TEXT,',
            '  created_at TEXT',
          },
        },
      },
      filetype = 'sql',
    },
    {
      instruction = 'Reverse the order of arguments in each function call. Every line has a two-argument '
        .. 'call like `func(a, b)` — swap so it reads `func(b, a)`. Do all four lines efficiently, '
        .. 'perhaps with a macro or a single substitution.',
      initial_content = {
        'assertEqual(expected, actual)',
        'assertClose(tolerance, value)',
        'copyFile(source, destination)',
        'sendMessage(recipient, payload)',
      },
      initial_cursor = { 1, 0 },
      par = 22,
      hints = {
        'A substitution can capture both arguments: `:%s/\\(\\w\\+\\)(\\(\\w\\+\\), \\(\\w\\+\\))/\\1(\\3, \\2)/`.',
        'Shorter with very-magic: `:%s/\\v(\\w+)\\((\\w+), (\\w+)\\)/\\1(\\3, \\2)/`.',
        'A macro approach: record a swap on line 1 with `qq`, then `@q` on the rest.',
      },
      validation = {
        {
          type = 'buffer_match',
          expected = {
            'assertEqual(actual, expected)',
            'assertClose(value, tolerance)',
            'copyFile(destination, source)',
            'sendMessage(payload, recipient)',
          },
        },
      },
      filetype = 'python',
    },
    {
      instruction = 'Convert this block of environment variable assignments into a JSON object. '
        .. 'Transform `KEY=value` lines into `"KEY": "value",` format, add opening `{` and closing '
        .. '`}`, and remove the trailing comma from the last entry.',
      initial_content = {
        'DB_HOST=localhost',
        'DB_PORT=5432',
        'DB_NAME=production',
        'DB_USER=admin',
      },
      initial_cursor = { 1, 0 },
      par = 38,
      hints = {
        'Use `:%s/\\(.*\\)=\\(.*\\)/  "\\1": "\\2",/` to transform all lines at once.',
        'Then `O{<Esc>` to add the opening brace above, and `Go}<Esc>` for the closing brace.',
        'Remove the trailing comma from the last entry before the closing brace.',
      },
      validation = {
        {
          type = 'buffer_match',
          expected = {
            '{',
            '  "DB_HOST": "localhost",',
            '  "DB_PORT": "5432",',
            '  "DB_NAME": "production",',
            '  "DB_USER": "admin"',
            '}',
          },
        },
      },
      filetype = 'json',
    },
    {
      instruction = 'Add line numbers to each line of this poem. Transform each line from `text` to '
        .. '`N. text` where N starts at 1. Use a macro with a counter, or a clever substitution '
        .. 'with `\\=line(".")` to number all lines efficiently.',
      initial_content = {
        'Two roads diverged in a yellow wood,',
        'And sorry I could not travel both',
        'And be one traveler, long I stood',
        'And looked down one as far as I could',
        'To where it bent in the undergrowth;',
      },
      initial_cursor = { 1, 0 },
      par = 25,
      hints = {
        'The expression `:%s/^/\\=line(".") . ". "/` inserts the line number at the start of each line.',
        'Alternatively, record a macro: `qqI1. <Esc>j0q` then modify the number on each subsequent line.',
        'The substitution approach is far more efficient for this task.',
      },
      validation = {
        {
          type = 'buffer_match',
          expected = {
            '1. Two roads diverged in a yellow wood,',
            '2. And sorry I could not travel both',
            '3. And be one traveler, long I stood',
            '4. And looked down one as far as I could',
            '5. To where it bent in the undergrowth;',
          },
        },
      },
      filetype = 'text',
    },
  },

  keys_introduced = { ':%s/\\=', 'Ctrl-v', 'qq', '@q', 'g~', 'gU' },
  xp_base = 155,

  summary = {
    text = 'Hard VimGolf challenges push you to think in terms of patterns rather than individual '
      .. 'edits. Substitutions with `\\=` let you inject computed values like line numbers. '
      .. 'Visual block mode handles columnar transformations in a single operation. Macros turn '
      .. 'repetitive multi-step edits into a single replay. The best Vim users combine all of '
      .. 'these techniques fluidly, choosing the right tool for each transformation.',
    key_takeaways = {
      'Use `:%s/pattern/\\=expression/` to compute replacement text dynamically',
      'Visual block insertions and appends transform columns efficiently',
      'Record short macros for repetitive multi-line transformations',
      'Look for patterns in the data before choosing your editing strategy',
    },
    next_lesson = '12.5',
  },
}
