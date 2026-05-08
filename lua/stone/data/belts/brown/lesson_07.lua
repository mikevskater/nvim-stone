-- stone/data/belts/brown/lesson_07.lua
-- Lesson 8.7: The Global Command — :g/pattern/command :g! :v

return {
  id = '8.7',
  belt = 8,
  lesson = 7,
  title = 'The Global Command',
  belt_name = 'brown',
  estimated_minutes = 9,
  concepts = { 'global-command', 'global-delete', 'global-inverse', 'global-normal' },

  intro = {
    text = 'The `:g` (global) command operates on every line matching a pattern. The syntax is '
      .. '`:g/pattern/command` — it finds all lines matching `pattern` and runs `command` on each. '
      .. 'For example, `:g/TODO/d` deletes every line containing "TODO". The inverse is `:g!` or '
      .. '`:v` — these operate on lines that do NOT match. `:v/pattern/d` deletes every line that '
      .. 'does not contain `pattern`. The global command is one of Vim\'s most powerful line-processing tools.',
    key_takeaways = {
      '`:g/pattern/command` runs command on every line matching pattern',
      '`:g/TODO/d` deletes all lines containing "TODO"',
      '`:g!` or `:v` inverts the match — operates on non-matching lines',
      '`:v/keep/d` deletes every line NOT containing "keep"',
      'Common commands after `/pattern/`: `d` (delete), `m` (move), `normal` (normal mode)',
    },
    demo = {
      description = 'Watch the global command delete all lines containing "debug".',
      keystrokes = { ':', 'g', '/', 'd', 'e', 'b', 'u', 'g', '/', 'd', '<CR>' },
      initial_content = {
        'init()',
        'debug("starting")',
        'process(data)',
        'debug("result:", x)',
        'cleanup()',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'This log file has debug lines mixed in. Use `:g/DEBUG/d` to delete '
        .. 'all lines containing "DEBUG", leaving only the INFO and ERROR lines.',
      initial_content = {
        '[INFO] Server started on port 3000',
        '[DEBUG] Loading config from /etc/app.conf',
        '[INFO] Connected to database',
        '[DEBUG] Query plan: sequential scan',
        '[DEBUG] Cache miss for key: user_42',
        '[ERROR] Failed to send email notification',
        '[INFO] Request processed in 42ms',
        '[DEBUG] GC pause: 3ms',
      },
      initial_cursor = { 1, 0 },
      par = 12,
      hints = {
        'Type `:g/DEBUG/d` and press Enter to delete all DEBUG lines.',
        'The `:g` command finds matching lines, `d` deletes them.',
        'Optimal: `:g/DEBUG/d<CR>` (12 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '[INFO] Server started on port 3000',
          '[INFO] Connected to database',
          '[ERROR] Failed to send email notification',
          '[INFO] Request processed in 42ms',
        } },
      },
      expected_keystrokes = {
        {'shift', ';'},
        {'g'},
        {'/'},
        {'shift', 'd'}, {'shift', 'e'}, {'shift', 'b'}, {'shift', 'u'}, {'shift', 'g'},
        {'/'},
        {'d'},
        {'enter'},
      },
      filetype = 'text',
    },
    {
      instruction = 'Use `:v/function/d` to keep only lines that contain the word "function", '
        .. 'deleting everything else. This extracts function signatures from a file.',
      initial_content = {
        '// User management module',
        'function createUser(name, email) {',
        '  const id = generateId()',
        '  return { id, name, email }',
        '}',
        '',
        'function deleteUser(id) {',
        '  return db.remove(id)',
        '}',
        '',
        'function findUser(query) {',
        '  return db.find(query)',
        '}',
      },
      initial_cursor = { 1, 0 },
      par = 14,
      hints = {
        '`:v` is the inverse of `:g` — it matches lines that do NOT contain the pattern.',
        'Type `:v/function/d` and press Enter.',
        'Every line without "function" is deleted, leaving just the function signatures.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'function createUser(name, email) {',
          'function deleteUser(id) {',
          'function findUser(query) {',
        } },
      },
      expected_keystrokes = {
        {'shift', ';'},
        {'v'},
        {'/'},
        {'f'}, {'u'}, {'n'}, {'c'}, {'t'}, {'i'}, {'o'}, {'n'},
        {'/'},
        {'d'},
        {'enter'},
      },
      filetype = 'javascript',
    },
    {
      instruction = 'Use `:g/^$/d` to delete all blank lines from this config file.',
      initial_content = {
        'host = localhost',
        '',
        'port = 5432',
        '',
        '',
        'database = myapp',
        '',
        'user = admin',
      },
      initial_cursor = { 1, 0 },
      par = 9,
      hints = {
        '`^$` is a regex matching empty lines (start of line immediately followed by end).',
        'Type `:g/^$/d` and press Enter.',
        'All blank lines are removed.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'host = localhost',
          'port = 5432',
          'database = myapp',
          'user = admin',
        } },
      },
      expected_keystrokes = {
        {'shift', ';'},
        {'g'},
        {'/'},
        {'shift', '6'},
        {'shift', '4'},
        {'/'},
        {'d'},
        {'enter'},
      },
      filetype = 'conf',
    },
    {
      instruction = 'Use `:g/console\\.log/d` to remove all console.log statements, '
        .. 'cleaning up debug output before a production deploy.',
      initial_content = {
        'function processOrder(order) {',
        '  console.log("Processing:", order.id)',
        '  const total = calculateTotal(order.items)',
        '  console.log("Total:", total)',
        '  const receipt = generateReceipt(order, total)',
        '  console.log("Receipt generated")',
        '  return receipt',
        '}',
      },
      initial_cursor = { 1, 0 },
      par = 19,
      hints = {
        'The `.` in `console.log` is a regex wildcard, so escape it with `\\.`.',
        'Type `:g/console\\.log/d` and press Enter.',
        'All console.log lines are deleted.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'function processOrder(order) {',
          '  const total = calculateTotal(order.items)',
          '  const receipt = generateReceipt(order, total)',
          '  return receipt',
          '}',
        } },
      },
      expected_keystrokes = {
        {'shift', ';'},
        {'g'},
        {'/'},
        {'c'}, {'o'}, {'n'}, {'s'}, {'o'}, {'l'}, {'e'},
        {'\\'},
        {'.'},
        {'l'}, {'o'}, {'g'},
        {'/'},
        {'d'},
        {'enter'},
      },
      filetype = 'javascript',
    },
  },

  keys_introduced = { ':g/pattern/d', ':g!', ':v/pattern/d', ':g/^$/d' },
  xp_base = 140,

  summary = {
    text = 'The global command `:g/pattern/command` is a line-level search-and-act tool. It finds '
      .. 'every line matching a pattern and runs an Ex command on it. The most common use is '
      .. '`:g/pattern/d` to delete matching lines. The inverse `:v/pattern/d` (or `:g!/pattern/d`) '
      .. 'keeps only matching lines. Combined with `:normal`, `:move`, and `:substitute`, the '
      .. 'global command can perform complex file transformations in a single command.',
    key_takeaways = {
      '`:g/pattern/command` acts on every matching line',
      '`:g/pattern/d` deletes matching lines — most common usage',
      '`:v/pattern/d` deletes NON-matching lines (inverse)',
      '`:g/^$/d` removes blank lines — a very common pattern',
    },
    next_lesson = '8.8',
  },
}
