-- stone/data/belts/steel/lesson_11.lua
-- Lesson 9.11: Real Scenario — Data Munging

return {
  id = '9.11',
  belt = 9,
  lesson = 11,
  title = 'Real Scenario: Data Munging',
  belt_name = 'steel',
  estimated_minutes = 10,
  concepts = { 'data-munging', 'sort-filter', 'global-sort', 'ex-pipeline', 'practical-ranges' },

  intro = {
    text = 'This lesson combines Ex commands for a real data processing task. You will use '
      .. '`:sort`, `:g`, `:s`, ranges, and `:norm` together to clean and transform data — '
      .. 'the kind of task that comes up constantly in daily development. The key insight is '
      .. 'that Vim\'s Ex commands form a pipeline: each command transforms the buffer, and '
      .. 'the next operates on the result.',
    key_takeaways = {
      'Chain Ex commands as a data processing pipeline',
      '`:g/pattern/d` filters unwanted lines',
      '`:sort` reorders, `:sort u` deduplicates',
      '`:%s/old/new/g` transforms content',
      'Ranges + `:norm` handle structural changes',
    },
    demo = {
      description = 'Watch a raw data file being cleaned with a chain of Ex commands.',
      keystrokes = { ':', 'g', '/', '^', '#', '/', 'd', '<CR>' },
      initial_content = {
        '# Comment line',
        'data: 42',
        '# Another comment',
        'data: 99',
        '',
        'data: 7',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'This server log needs cleaning. First, use `:g/DEBUG/d` to remove debug lines. '
        .. 'Then use `:g/^$/d` to remove blank lines.',
      initial_content = {
        '[ERROR] Connection refused: port 5432',
        '[DEBUG] Retry attempt 1',
        '',
        '[WARN] Slow query: 2.3s on users table',
        '[DEBUG] Cache stats: hit=42 miss=3',
        '',
        '[ERROR] Disk usage at 95%',
        '[DEBUG] GC completed in 12ms',
        '[WARN] Certificate expires in 7 days',
      },
      initial_cursor = { 1, 0 },
      par = 20,
      hints = {
        'Step 1: `:g/DEBUG/d` removes all DEBUG lines.',
        'Step 2: `:g/^$/d` removes all blank lines.',
        'Run them as two separate commands.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '[ERROR] Connection refused: port 5432',
          '[WARN] Slow query: 2.3s on users table',
          '[ERROR] Disk usage at 95%',
          '[WARN] Certificate expires in 7 days',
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
        {'shift', ';'},
        {'g'},
        {'/'},
        {'shift', '6'},
        {'shift', '4'},
        {'/'},
        {'d'},
        {'enter'},
      },
      filetype = 'text',
    },
    {
      instruction = 'This dependency list has duplicates and is unsorted. Use `:sort u` to sort '
        .. 'alphabetically and remove duplicates in one command.',
      initial_content = {
        'lodash',
        'express',
        'axios',
        'lodash',
        'react',
        'axios',
        'express',
        'webpack',
        'react',
        'babel',
      },
      initial_cursor = { 1, 0 },
      par = 8,
      hints = {
        'Type `:sort u` and press Enter.',
        'The `u` flag removes duplicate lines while sorting.',
        'You should end up with 6 unique, sorted entries.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'axios',
          'babel',
          'express',
          'lodash',
          'react',
          'webpack',
        } },
      },
      expected_keystrokes = {
        {'shift', ';'},
        {'s'}, {'o'}, {'r'}, {'t'},
        {'space'},
        {'u'},
        {'enter'},
      },
      filetype = 'text',
    },
    {
      instruction = 'Transform this raw key=value data into a clean JSON-like format. '
        .. 'Step 1: `:sort` to alphabetize. Step 2: `:%s/=/: /` to replace `=` with `: `. '
        .. 'Step 3: `:%s/^/  "/` to prepend indentation and quote. '
        .. 'Step 4: `:%s/: /": "/` to add quotes around the separator. '
        .. 'Step 5: `:%s/$/",/` to close the quote and add comma.',
      initial_content = {
        'port=3000',
        'host=localhost',
        'debug=true',
        'name=myapp',
      },
      initial_cursor = { 1, 0 },
      par = 70,
      hints = {
        'Run the 5 substitution commands in order. Start with `:sort`.',
        'Then `:%s/=/: /`, `:%s/^/  "/`, `:%s/: /": "/`, `:%s/$/",/`.',
        'Each command transforms the buffer for the next step.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '  "debug": "true",',
          '  "host": "localhost",',
          '  "name": "myapp",',
          '  "port": "3000",',
        } },
      },
      expected_keystrokes = {
        {'shift', ';'},
        {'s'}, {'o'}, {'r'}, {'t'},
        {'enter'},
        {'shift', ';'},
        {'shift', '5'},
        {'s'},
        {'/'},
        {'='},
        {'/'},
        {'shift', ';'},
        {'space'},
        {'/'},
        {'enter'},
        {'shift', ';'},
        {'shift', '5'},
        {'s'},
        {'/'},
        {'shift', '6'},
        {'/'},
        {'space'}, {'space'},
        {'shift', "'"},
        {'/'},
        {'enter'},
        {'shift', ';'},
        {'shift', '5'},
        {'s'},
        {'/'},
        {'shift', ';'},
        {'space'},
        {'/'},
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
        {','},
        {'/'},
        {'enter'},
      },
      filetype = 'json',
    },
    {
      instruction = 'This access log has mixed-up fields. Use `:v/200/d` to keep only successful '
        .. 'requests (status 200), then `:sort` to alphabetize by path.',
      initial_content = {
        'GET /api/users 200',
        'POST /api/login 401',
        'GET /api/products 200',
        'DELETE /api/users/5 403',
        'GET /api/health 200',
        'PUT /api/settings 500',
        'GET /api/dashboard 200',
      },
      initial_cursor = { 1, 0 },
      par = 14,
      hints = {
        'Step 1: `:v/200/d` keeps only lines containing "200" (deletes the rest).',
        'Step 2: `:sort` sorts the remaining lines alphabetically.',
        'Two commands in sequence.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'GET /api/dashboard 200',
          'GET /api/health 200',
          'GET /api/products 200',
          'GET /api/users 200',
        } },
      },
      expected_keystrokes = {
        {'shift', ';'},
        {'v'},
        {'/'},
        {'2'}, {'0'}, {'0'},
        {'/'},
        {'d'},
        {'enter'},
        {'shift', ';'},
        {'s'}, {'o'}, {'r'}, {'t'},
        {'enter'},
      },
      filetype = 'text',
    },
  },

  keys_introduced = {},
  xp_base = 150,

  summary = {
    text = 'Data munging with Ex commands is about chaining simple operations into a pipeline. '
      .. '`:g` and `:v` filter lines, `:sort` reorders, `:%s` transforms content. Each command '
      .. 'changes the buffer, setting up the next operation. This approach handles most one-off '
      .. 'data cleaning tasks faster than writing a script.',
    key_takeaways = {
      'Chain commands as a pipeline: filter → sort → transform',
      '`:g/pattern/d` removes unwanted lines; `:v/pattern/d` keeps only matches',
      '`:sort u` deduplicates while sorting',
      'Sequential `:%s` commands build up complex transformations step by step',
    },
    next_lesson = '9.12',
  },
}
