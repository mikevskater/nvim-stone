-- stone/data/belts/brown/lesson_11.lua
-- Lesson 8.11: Real Scenario — CSV Transform

return {
  id = '8.11',
  belt = 8,
  lesson = 11,
  title = 'Real Scenario: CSV Transform',
  belt_name = 'brown',
  estimated_minutes = 10,
  concepts = { 'macro-csv', 'macro-practical', 'global-practical', 'data-transform' },

  intro = {
    text = 'This lesson applies macros and global commands to a real-world task: transforming '
      .. 'CSV data. You will convert raw comma-separated values into other formats using the '
      .. 'techniques you have learned. Data munging is one of the most common uses for Vim macros '
      .. '— faster than writing a script for one-off transformations.',
    key_takeaways = {
      'Macros excel at repetitive text transformations like CSV reformatting',
      'Combine `:s` (substitution) with macros for complex transforms',
      '`:g` can filter rows before applying transformations',
      'Real data tasks often combine multiple techniques in sequence',
    },
    demo = {
      description = 'Watch CSV data being transformed into SQL INSERT statements.',
      keystrokes = { 'I', 'I', 'N', 'S', 'E', 'R', 'T', ' ', 'I', 'N', 'T', 'O', ' ', 'u', 's', 'e', 'r', 's', ' ', 'V', 'A', 'L', 'U', 'E', 'S', ' ', '(', '<Esc>', 'A', ')', ';', '<Esc>' },
      initial_content = {
        '"Alice", 30, "admin"',
        '"Bob", 25, "user"',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'Convert this CSV header line into a SQL column list. Replace every comma '
        .. 'with a comma-space, and wrap the result in parentheses. Use `:%s/,/, /g` first, '
        .. 'then `I(` and `A)` to add the parens.',
      initial_content = {
        'id,name,email,role,active',
      },
      initial_cursor = { 1, 0 },
      par = 16,
      hints = {
        'First `:%s/,/, /g` to add spaces after commas.',
        'Then `I(` `<Esc>` `A)` `<Esc>` to wrap in parentheses.',
        'Result: `(id, name, email, role, active)`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '(id, name, email, role, active)',
        } },
      },
      expected_keystrokes = {
        {'shift', ';'},
        {'shift', '5'},
        {'s'},
        {'/'},
        {','},
        {'/'},
        {','}, {'space'},
        {'/'},
        {'g'},
        {'enter'},
        {'shift', 'i'},
        {'shift', '9'},
        {'escape'},
        {'shift', 'a'},
        {'shift', '0'},
        {'escape'},
      },
      filetype = 'sql',
    },
    {
      instruction = 'Convert these CSV rows into Python dictionary literals. Use `:%s/,/": "/g` '
        .. 'to replace commas, then `:%s/^/{"name": "/` to prepend, and `:%s/$/"}/` to append.',
      initial_content = {
        'Alice,30',
        'Bob,25',
        'Carol,35',
      },
      initial_cursor = { 1, 0 },
      par = 50,
      hints = {
        'Step 1: `:%s/,/", "age": "/g` replaces the comma with the middle part.',
        'Step 2: `:%s/^/{"name": "/` prepends the opening.',
        'Step 3: `:%s/$/"}/` appends the closing.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '{"name": "Alice", "age": "30"}',
          '{"name": "Bob", "age": "25"}',
          '{"name": "Carol", "age": "35"}',
        } },
      },
      expected_keystrokes = {
        {'shift', ';'},
        {'shift', '5'},
        {'s'},
        {'/'},
        {','},
        {'/'},
        {'shift', "'"},
        {','}, {'space'},
        {'shift', "'"},
        {'a'}, {'g'}, {'e'},
        {'shift', "'"},
        {'shift', ';'},
        {'space'},
        {'shift', "'"},
        {'/'},
        {'g'},
        {'enter'},
        {'shift', ';'},
        {'shift', '5'},
        {'s'},
        {'/'},
        {'shift', '6'},
        {'/'},
        {'shift', '['},
        {'shift', "'"},
        {'n'}, {'a'}, {'m'}, {'e'},
        {'shift', "'"},
        {'shift', ';'},
        {'space'},
        {'shift', "'"},
        {'/'},
        {'enter'},
        {'shift', ';'},
        {'shift', '5'},
        {'s'},
        {'/'},
        {'shift', '4'},
        {'/'},
        {'shift', "'"},
        {'shift', ']'},
        {'/'},
        {'enter'},
      },
      filetype = 'python',
    },
    {
      instruction = 'This CSV has a header row that needs to be removed, and the data rows need '
        .. 'commas replaced with ` | ` for a Markdown table. First delete line 1 with `dd`, '
        .. 'then use `:%s/,/ | /g` to convert the remaining rows.',
      initial_content = {
        'name,score,grade',
        'Alice,95,A',
        'Bob,82,B',
        'Carol,91,A',
        'Dave,78,C',
      },
      initial_cursor = { 1, 0 },
      par = 16,
      hints = {
        'Delete the header with `dd` on line 1.',
        'Then `:%s/,/ | /g` converts commas to Markdown column separators.',
        'Optimal: `dd` then `:%s/,/ | /g<CR>` (16 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'Alice | 95 | A',
          'Bob | 82 | B',
          'Carol | 91 | A',
          'Dave | 78 | C',
        } },
      },
      expected_keystrokes = {
        {'d'}, {'d'},
        {'shift', ';'},
        {'shift', '5'},
        {'s'},
        {'/'},
        {','},
        {'/'},
        {'space'},
        {'shift', '\\'},
        {'space'},
        {'/'},
        {'g'},
        {'enter'},
      },
      filetype = 'markdown',
    },
    {
      instruction = 'Convert these CSV rows into SQL INSERT statements. The macro in register `a` '
        .. 'wraps each line: it prepends `INSERT INTO users VALUES (` and appends `);`. '
        .. 'Use `:%normal @a` to apply it to all lines.',
      initial_content = {
        "'Alice', 30, 'admin'",
        "'Bob', 25, 'user'",
        "'Carol', 35, 'editor'",
        "'Dave', 28, 'user'",
      },
      initial_cursor = { 1, 0 },
      par = 14,
      hints = {
        'The macro is pre-loaded in register `a`. Apply it to all lines at once.',
        'Type `:%normal @a` and press Enter.',
        'Each line gets wrapped with the SQL INSERT prefix and suffix.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          "INSERT INTO users VALUES ('Alice', 30, 'admin');",
          "INSERT INTO users VALUES ('Bob', 25, 'user');",
          "INSERT INTO users VALUES ('Carol', 35, 'editor');",
          "INSERT INTO users VALUES ('Dave', 28, 'user');",
        } },
      },
      expected_keystrokes = {
        {'shift', ';'},
        {'shift', '5'},
        {'n'}, {'o'}, {'r'}, {'m'}, {'a'}, {'l'},
        {'space'},
        {'shift', '2'}, {'a'},
        {'enter'},
      },
      filetype = 'sql',
      setup = function()
        vim.fn.setreg('a', "IINSERT INTO users VALUES (\x1bA);\x1b")
      end,
    },
  },

  keys_introduced = {},
  xp_base = 150,

  summary = {
    text = 'CSV transformation is a perfect showcase for Vim macros and Ex commands. Substitutions '
      .. 'handle column separator changes, `:g` filters rows, and macros wrap or restructure each '
      .. 'line. For one-off data munging tasks, this is often faster than writing a Python script. '
      .. 'The key technique is breaking the transform into steps: clean the data, restructure each '
      .. 'row, add prefixes/suffixes.',
    key_takeaways = {
      '`:%s/old/new/g` handles bulk separator or value changes',
      '`:%s/^/prefix/` and `:%s/$/suffix/` add wrappers to every line',
      '`:%normal @a` applies a complex macro to every line',
      'Break complex transforms into sequential simple substitutions',
    },
    next_lesson = '8.12',
  },
}
