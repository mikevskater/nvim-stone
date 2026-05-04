-- stone/data/belts/yellow/lesson_10.lua
-- Lesson 2.10: Increment & Decrement — Ctrl-a Ctrl-x

local C = {
  yaml_port = {
    'server:',
    '  host: "0.0.0.0"',
    '  port: 8080',
    '  workers: 4',
  },
  lua_retries = {
    'local config = {',
    '  max_retries = 5,',
    '  timeout_ms = 3000,',
    '  batch_size = 100,',
    '}',
  },
  env_timeout = {
    '# Database connection settings',
    'DB_HOST=localhost',
    'DB_PORT=5432',
    'DB_TIMEOUT=3000',
    'DB_POOL_SIZE=10',
  },
  js_index = {
    'const colors = ["red", "green", "blue"];',
    'const selected = colors[3];',
    'console.log(selected);',
  },
  py_version = {
    'VERSION_MAJOR = 2',
    'VERSION_MINOR = 4',
    'VERSION_PATCH = 0',
  },
  lua_timeout = {
    'local settings = {',
    '  connect_timeout = 500,',
    '  read_timeout = 1000,',
    '  write_timeout = 1000,',
    '}',
  },
}

return {
  id = '2.10',
  belt = 2,
  lesson = 10,
  title = 'Increment & Decrement',
  belt_name = 'yellow',
  estimated_minutes = 4,
  concepts = { 'increment', 'decrement', 'number-editing' },

  intro = {
    text = 'Vim can increment and decrement numbers directly in Normal mode. '
      .. '`Ctrl-a` adds 1 to the number at or after the cursor, and `Ctrl-x` subtracts 1. '
      .. 'You can prefix with a count: `5Ctrl-a` adds 5. The cursor does not need to be on '
      .. 'the number — Vim searches forward on the current line to find one. '
      .. 'This is invaluable for adjusting port numbers, indices, timeouts, and constants.',
    key_takeaways = {
      '`Ctrl-a` increments the number at or after cursor',
      '`Ctrl-x` decrements the number at or after cursor',
      'Use a count prefix: `10Ctrl-a` adds 10',
    },
  },

  exercises = {
    -- 1. Ctrl-a — simple increment (KEEP)
    {
      instruction = 'The server port should be 8081 instead of 8080. '
        .. 'Use `Ctrl-a` to increment the port number by 1.',
      initial_content = C.yaml_port,
      initial_cursor = { 3, 8 },
      par = 1,
      hints = {
        'Place your cursor anywhere on or before the number 8080 on the line.',
        'Press `Ctrl-a` to increment it by 1.',
        'Optimal: `<C-a>`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'server:',
          '  host: "0.0.0.0"',
          '  port: 8081',
          '  workers: 4',
        } },
      },
      expected_keystrokes = {
        {'ctrl','a'},
      },
      filetype = 'yaml',
    },
    -- 2. Ctrl-x twice — decrement (KEEP, cursor fixed)
    {
      instruction = 'The retry count of 5 is too high. Use `Ctrl-x` twice to change it to 3.',
      initial_content = C.lua_retries,
      initial_cursor = { 2, 2 },
      par = 2,
      hints = {
        'Press `Ctrl-x` to decrement the number by 1. Press it again to decrement once more.',
        '5 - 1 - 1 = 3.',
        'Optimal: `<C-x><C-x>`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local config = {',
          '  max_retries = 3,',
          '  timeout_ms = 3000,',
          '  batch_size = 100,',
          '}',
        } },
      },
      expected_keystrokes = {
        {'ctrl','x'}, {'ctrl','x'},
      },
      filetype = 'lua',
    },
    -- 3. 5000<C-a> — counted increment (KEEP)
    {
      instruction = 'The timeout needs to increase from 3000 to 8000. '
        .. 'Use `5000Ctrl-a` to add 5000 at once.',
      initial_content = C.env_timeout,
      initial_cursor = { 4, 11 },
      par = 1,
      hints = {
        'Type the count first: `5000`, then press `Ctrl-a`.',
        'Vim adds the count to the number: 3000 + 5000 = 8000.',
        'Optimal: `5000<C-a>`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '# Database connection settings',
          'DB_HOST=localhost',
          'DB_PORT=5432',
          'DB_TIMEOUT=8000',
          'DB_POOL_SIZE=10',
        } },
      },
      expected_keystrokes = {
        {'5'}, {'0'}, {'0'}, {'0'},
        {'ctrl','a'},
      },
      filetype = 'text',
    },
    -- 4. Ctrl-x — simple decrement (NEW)
    {
      instruction = 'The array index `3` is out of bounds (valid: 0-2). '
        .. 'Use `Ctrl-x` to decrement it to 2.',
      initial_content = C.js_index,
      -- 'const selected = colors[3];'
      --  cursor on line 2
      initial_cursor = { 2, 0 },
      par = 1,
      hints = {
        '`Ctrl-x` finds the next number on the line and decrements it.',
        'The cursor does not need to be on the number — Vim searches forward.',
        'Optimal: `<C-x>`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'const colors = ["red", "green", "blue"];',
          'const selected = colors[2];',
          'console.log(selected);',
        } },
      },
      expected_keystrokes = {
        {'ctrl','x'},
      },
      filetype = 'javascript',
    },
    -- 5. 10<C-a> — counted increment (NEW)
    {
      instruction = 'Bump the minor version from 4 to 14. Use `10Ctrl-a` to add 10.',
      initial_content = C.py_version,
      initial_cursor = { 2, 0 },
      par = 1,
      hints = {
        'Type `10` then press `Ctrl-a` to add 10 to the number.',
        '4 + 10 = 14.',
        'Optimal: `10<C-a>`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'VERSION_MAJOR = 2',
          'VERSION_MINOR = 14',
          'VERSION_PATCH = 0',
        } },
      },
      expected_keystrokes = {
        {'1'}, {'0'},
        {'ctrl','a'},
      },
      filetype = 'python',
    },
    -- 6. 100<C-x> — counted decrement (NEW)
    {
      instruction = 'The connect timeout of 500 should be 400. Use `100Ctrl-x` to subtract 100.',
      initial_content = C.lua_timeout,
      initial_cursor = { 2, 2 },
      par = 1,
      hints = {
        'Type `100` then press `Ctrl-x` to subtract 100 from the number.',
        '500 - 100 = 400.',
        'Optimal: `100<C-x>`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local settings = {',
          '  connect_timeout = 400,',
          '  read_timeout = 1000,',
          '  write_timeout = 1000,',
          '}',
        } },
      },
      expected_keystrokes = {
        {'1'}, {'0'}, {'0'},
        {'ctrl','x'},
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { '<C-a>', '<C-x>' },
  xp_base = 100,

  summary = {
    text = 'Incrementing and decrementing numbers in-place is a small feature with outsized utility. '
      .. 'No need to enter Insert mode, delete digits, and retype — just `Ctrl-a` or `Ctrl-x` with an '
      .. 'optional count. It even works with negative numbers and hex values.',
    key_takeaways = {
      '`Ctrl-a` increments, `Ctrl-x` decrements — with optional count prefix',
      'Vim finds the next number on the line if cursor is not on one',
    },
    next_lesson = '2.11',
  },
}
