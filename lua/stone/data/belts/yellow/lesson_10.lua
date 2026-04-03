-- stone/data/belts/yellow/lesson_10.lua
-- Lesson 2.10: Increment & Decrement — Ctrl-a Ctrl-x

return {
  id = '2.10',
  belt = 2,
  lesson = 10,
  title = 'Increment & Decrement',
  belt_name = 'yellow',
  estimated_minutes = 3,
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
    {
      instruction = 'The server port should be 8081 instead of 8080. '
        .. 'Use `Ctrl-a` to increment the port number by 1.',
      initial_content = {
        'server:',
        '  host: "0.0.0.0"',
        '  port: 8080',
        '  workers: 4',
      },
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
      filetype = 'yaml',
    },
    {
      instruction = 'The retry count of 5 is too high. Use `Ctrl-x` twice to change it to 3.',
      initial_content = {
        'local config = {',
        '  max_retries = 5,',
        '  timeout_ms = 3000,',
        '  batch_size = 100,',
        '}',
      },
      initial_cursor = { 2, 17 },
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
      filetype = 'lua',
    },
    {
      instruction = 'The timeout needs to increase from 3000 to 8000. '
        .. 'Use `5Ctrl-a` to add 5 in one shot... wait, that adds 5 to 3000 giving 3005. '
        .. 'Instead, use `5000Ctrl-a` to add 5000 at once.',
      initial_content = {
        '# Database connection settings',
        'DB_HOST=localhost',
        'DB_PORT=5432',
        'DB_TIMEOUT=3000',
        'DB_POOL_SIZE=10',
      },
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
      filetype = 'text',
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
