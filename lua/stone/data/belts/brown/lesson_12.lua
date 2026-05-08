-- stone/data/belts/brown/lesson_12.lua
-- Lesson 8.12: Real Scenario — Boilerplate Generation

return {
  id = '8.12',
  belt = 8,
  lesson = 12,
  title = 'Real Scenario: Boilerplate Generation',
  belt_name = 'brown',
  estimated_minutes = 10,
  concepts = { 'macro-boilerplate', 'macro-generation', 'macro-capstone', 'automation-workflow' },

  intro = {
    text = 'This capstone lesson combines everything from the Brown Belt: recording, replaying, '
      .. 'counted macros, the global command, and batch operations. The scenario: generate '
      .. 'repetitive boilerplate code from a list of names. This is something macros excel at '
      .. '— turning a simple list into structured code without writing a script.',
    key_takeaways = {
      'Macros can generate repetitive code from simple input lists',
      'Combine `:s`, macros, and `:g` for multi-step transformations',
      'Complex transforms are built from simple, composable steps',
      'Capstone: record-replay-global is the Brown Belt trifecta',
    },
    demo = {
      description = 'Watch a list of names being transformed into function stubs.',
      keystrokes = { 'I', 'f', 'u', 'n', 'c', 't', 'i', 'o', 'n', ' ', '<Esc>', 'A', '(', ')', ' ', '{', '}', '<Esc>' },
      initial_content = {
        'create',
        'read',
        'update',
        'delete',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'Convert this list of field names into Python class attributes. Use '
        .. '`:%s/^/        self./` to prepend, then `:%s/$/ = None/` to append, turning each '
        .. 'name into `        self.name = None`.',
      initial_content = {
        'username',
        'email',
        'password',
        'created_at',
        'is_active',
      },
      initial_cursor = { 1, 0 },
      par = 30,
      hints = {
        'Step 1: `:%s/^/        self./` prepends 8 spaces and `self.`.',
        'Step 2: `:%s/$/ = None/` appends ` = None` to each line.',
        'The result is Python class __init__ body code.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '        self.username = None',
          '        self.email = None',
          '        self.password = None',
          '        self.created_at = None',
          '        self.is_active = None',
        } },
      },
      expected_keystrokes = {
        {'shift', ';'},
        {'shift', '5'},
        {'s'},
        {'/'},
        {'shift', '6'},
        {'/'},
        {'space'}, {'space'}, {'space'}, {'space'}, {'space'}, {'space'}, {'space'}, {'space'},
        {'s'}, {'e'}, {'l'}, {'f'},
        {'.'},
        {'/'},
        {'enter'},
        {'shift', ';'},
        {'shift', '5'},
        {'s'},
        {'/'},
        {'shift', '4'},
        {'/'},
        {'space'},
        {'='},
        {'space'},
        {'shift', 'n'},
        {'o'}, {'n'}, {'e'},
        {'/'},
        {'enter'},
      },
      filetype = 'python',
    },
    {
      instruction = 'Convert these route names into Express.js route handler stubs. The macro in '
        .. 'register `a` transforms a name into `app.get("/name", (req, res) => {});`. '
        .. 'Use `:%normal @a` to apply it to all lines.',
      initial_content = {
        'users',
        'products',
        'orders',
        'settings',
      },
      initial_cursor = { 1, 0 },
      par = 14,
      hints = {
        'The macro in register `a` is pre-loaded. Apply it to all lines.',
        'Type `:%normal @a` and press Enter.',
        'Each name becomes a route handler stub.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'app.get("/users", (req, res) => {});',
          'app.get("/products", (req, res) => {});',
          'app.get("/orders", (req, res) => {});',
          'app.get("/settings", (req, res) => {});',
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
      filetype = 'javascript',
      setup = function()
        vim.fn.setreg('a', 'Iapp.get("/\x1bA", (req, res) => {});\x1b')
      end,
    },
    {
      instruction = 'Convert these enum values into TypeScript enum members. Use `:%s/^/  /` to '
        .. 'indent, then `:%s/$/ = "",/` to add assignment syntax. The result should look like '
        .. 'TypeScript enum entries.',
      initial_content = {
        'PENDING',
        'ACTIVE',
        'SUSPENDED',
        'DELETED',
      },
      initial_cursor = { 1, 0 },
      par = 24,
      hints = {
        'Step 1: `:%s/^/  /` adds 2-space indentation.',
        'Step 2: `:%s/$/ = "",/` appends the assignment with empty string and comma.',
        'Each line becomes `  STATUS = ""`.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '  PENDING = "",',
          '  ACTIVE = "",',
          '  SUSPENDED = "",',
          '  DELETED = "",',
        } },
      },
      expected_keystrokes = {
        {'shift', ';'},
        {'shift', '5'},
        {'s'},
        {'/'},
        {'shift', '6'},
        {'/'},
        {'space'}, {'space'},
        {'/'},
        {'enter'},
        {'shift', ';'},
        {'shift', '5'},
        {'s'},
        {'/'},
        {'shift', '4'},
        {'/'},
        {'space'},
        {'='},
        {'space'},
        {'shift', "'"}, {'shift', "'"},
        {','},
        {'/'},
        {'enter'},
      },
      filetype = 'typescript',
    },
    {
      instruction = 'This is the capstone exercise. Transform these table names into a complete '
        .. 'SQL migration script. Use `:g/./normal ICREATE TABLE ` to prepend, then '
        .. '`:%s/$/ (\\r  id SERIAL PRIMARY KEY\\r);/` to add the body. '
        .. 'Alternatively, use simpler substitutions — any approach that produces the expected output.',
      initial_content = {
        'users',
        'posts',
        'comments',
      },
      initial_cursor = { 1, 0 },
      par = 45,
      hints = {
        'Break it into steps. First add the CREATE TABLE prefix to each line.',
        'Use `:%s/^/CREATE TABLE /` then `:%s/$/ (\\r  id SERIAL PRIMARY KEY\\r);/`.',
        'The `\\r` in substitution inserts a newline.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'CREATE TABLE users (',
          '  id SERIAL PRIMARY KEY',
          ');',
          'CREATE TABLE posts (',
          '  id SERIAL PRIMARY KEY',
          ');',
          'CREATE TABLE comments (',
          '  id SERIAL PRIMARY KEY',
          ');',
        } },
      },
      expected_keystrokes = {
        {'shift', ';'},
        {'shift', '5'},
        {'s'},
        {'/'},
        {'shift', '6'},
        {'/'},
        {'shift', 'c'}, {'shift', 'r'}, {'shift', 'e'}, {'shift', 'a'}, {'shift', 't'}, {'shift', 'e'},
        {'space'},
        {'shift', 't'}, {'shift', 'a'}, {'shift', 'b'}, {'shift', 'l'}, {'shift', 'e'},
        {'space'},
        {'/'},
        {'enter'},
        {'shift', ';'},
        {'shift', '5'},
        {'s'},
        {'/'},
        {'shift', '4'},
        {'/'},
        {'space'},
        {'shift', '9'},
        {'\\'}, {'r'},
        {'space'}, {'space'},
        {'i'}, {'d'},
        {'space'},
        {'shift', 's'}, {'shift', 'e'}, {'shift', 'r'}, {'shift', 'i'}, {'shift', 'a'}, {'shift', 'l'},
        {'space'},
        {'shift', 'p'}, {'shift', 'r'}, {'shift', 'i'}, {'shift', 'm'}, {'shift', 'a'}, {'shift', 'r'}, {'shift', 'y'},
        {'space'},
        {'shift', 'k'}, {'shift', 'e'}, {'shift', 'y'},
        {'\\'}, {'r'},
        {'shift', '0'},
        {';'},
        {'/'},
        {'enter'},
      },
      filetype = 'sql',
    },
  },

  keys_introduced = {},
  xp_base = 160,

  summary = {
    text = 'Boilerplate generation showcases the full power of macros and automation. From a simple '
      .. 'list of names, you can generate function stubs, route handlers, class attributes, enum '
      .. 'members, or SQL schemas. The technique is always the same: substitutions for prefix/suffix, '
      .. 'macros for complex per-line transforms, and `:g` or `:%normal` for batch application. '
      .. 'This capstone brings together everything from the Brown Belt.',
    key_takeaways = {
      'Simple substitutions (`:%s/^/prefix/`, `:%s/$/suffix/`) handle most boilerplate',
      '`:%normal @a` applies complex macros to generate structured output',
      '`\\r` in substitutions creates multi-line output from single lines',
      'Brown Belt mastery: record → replay → batch → automate',
    },
    next_lesson = '9.1',
  },
}
