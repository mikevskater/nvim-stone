-- stone/data/belts/orange/lesson_13.lua
-- Lesson 3.13: Real Scenario: Edit JSON — ci" da{ di[ visual line

return {
  id = '3.13',
  belt = 3,
  lesson = 13,
  title = 'Real Scenario: Edit JSON',
  belt_name = 'orange',
  estimated_minutes = 5,
  concepts = { 'json-editing', 'structured-data-editing' },

  intro = {
    text = 'JSON files are everywhere — API responses, config files, package manifests. Their nested '
      .. 'structure of objects `{}` and arrays `[]` maps perfectly to Vim\'s brace and bracket text '
      .. 'objects. `ci"` changes a string value, `da{` removes an entire object, and `di[` clears '
      .. 'an array\'s contents. Combined with visual line operations for yanking and pasting blocks, '
      .. 'you can restructure JSON faster than any GUI tool.',
    key_takeaways = {
      '`ci"` changes a JSON string value between double quotes',
      '`da{` deletes an entire JSON object including its braces',
      '`di[` clears the contents of a JSON array',
      'Visual line (`V`) + `d` or `y` + `p` moves JSON blocks around',
    },
  },

  exercises = {
    {
      instruction = 'The application name needs updating. Your cursor is inside the value string on '
        .. 'line 2. Use `ci"` to change "my-old-app" to "dashboard-service".',
      initial_content = {
        '{',
        '  "name": "my-old-app",',
        '  "version": "2.1.0",',
        '  "description": "Backend API service",',
        '  "main": "index.js"',
        '}',
      },
      initial_cursor = { 2, 14 },
      par = 21,
      hints = {
        '`ci"` changes the text inside the nearest pair of double quotes.',
        'It deletes "my-old-app" and puts you in Insert mode to type the new name.',
        'Optimal: `ci"dashboard-service<Esc>` (21 keystrokes: c, i, ", 17 chars, Esc)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '{',
          '  "name": "dashboard-service",',
          '  "version": "2.1.0",',
          '  "description": "Backend API service",',
          '  "main": "index.js"',
          '}',
        } },
      },
      filetype = 'json',
    },
    {
      instruction = 'The "staging" environment block is no longer needed. Your cursor is inside '
        .. 'the staging object on line 8. Use `da{` to delete the entire block, '
        .. 'then fix the trailing comma on the production closing brace.',
      initial_content = {
        '{',
        '  "environments": {',
        '    "production": {',
        '      "url": "https://api.example.com",',
        '      "replicas": 3',
        '    },',
        '    "staging": {',
        '      "url": "https://staging.example.com",',
        '      "replicas": 1',
        '    }',
        '  }',
        '}',
      },
      initial_cursor = { 8, 6 },
      par = 6,
      hints = {
        '`da{` deletes the entire `{ ... }` block including the lines with braces.',
        'After the block is gone, the comma on the production closing brace line is now a trailing comma.',
        'Optimal: `da{` to delete the block (linewise), then `k$x` to remove the trailing comma '
          .. '(6 keystrokes: d, a, {, k, $, x)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '{',
          '  "environments": {',
          '    "production": {',
          '      "url": "https://api.example.com",',
          '      "replicas": 3',
          '    }',
          '  }',
          '}',
        } },
      },
      filetype = 'json',
    },
    {
      instruction = 'The tags array has wrong values. Your cursor is inside the square brackets on '
        .. 'line 3. Use `ci[` to change the array contents and type the new values.',
      initial_content = {
        '{',
        '  "id": 42,',
        '  "tags": ["draft", "deprecated", "internal"],',
        '  "active": true',
        '}',
      },
      initial_cursor = { 3, 12 },
      par = 26,
      hints = {
        '`ci[` deletes everything inside the square brackets and enters Insert mode.',
        'Type the new array contents between the brackets.',
        'Optimal: `ci["stable", "production"<Esc>` '
          .. '(26 keystrokes: c, i, [, 22 chars, Esc)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '{',
          '  "id": 42,',
          '  "tags": ["stable", "production"],',
          '  "active": true',
          '}',
        } },
      },
      filetype = 'json',
    },
    {
      instruction = 'The "debug" key-value pair on line 5 should be moved above "verbose" on line 4. '
        .. 'Move your cursor to line 5, use `dd` to cut the line, then move to line 3 and press `p` '
        .. 'to paste it below.',
      initial_content = {
        '{',
        '  "logLevel": "info",',
        '  "maxRetries": 3,',
        '  "verbose": false,',
        '  "debug": true',
        '}',
      },
      initial_cursor = { 5, 2 },
      par = 5,
      hints = {
        '`dd` cuts the current line, storing it in the default register.',
        'After cutting, the cursor is on line 5 (`}`). Move up to line 3 and press `p` to paste below.',
        'Optimal: `ddkkp` (5 keystrokes: d, d, k, k, p)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '{',
          '  "logLevel": "info",',
          '  "maxRetries": 3,',
          '  "debug": true',
          '  "verbose": false,',
          '}',
        } },
      },
      filetype = 'json',
    },
  },

  keys_introduced = { 'ci"', 'da{', 'di[', 'V', 'dd', 'p' },
  xp_base = 130,

  summary = {
    text = 'JSON\'s rigid structure plays to Vim\'s strengths. Brace and bracket text objects map '
      .. 'directly to JSON objects and arrays, while `ci"` handles string values. For restructuring, '
      .. 'line-wise yank and paste moves blocks cleanly. These same patterns work in any structured '
      .. 'data format — YAML, TOML, XML.',
    key_takeaways = {
      '`ci"` is the fastest way to change JSON string values',
      '`da{` removes a JSON object and its braces in one command',
      '`di[` clears array contents while preserving the brackets',
      'Line-wise `dd` + `p` reorders JSON properties efficiently',
    },
    next_lesson = '3.14',
  },
}
