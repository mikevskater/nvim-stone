-- stone/data/belts/orange/lesson_13.lua
-- Lesson 3.13: Real Scenario: Edit JSON — ci" da{ di[ visual line

local C = {
  pkg_json = {
    '{',
    '  "name": "my-old-app",',
    '  "version": "2.1.0",',
    '  "description": "Backend API service",',
    '  "main": "index.js"',
    '}',
  },
  env_json = {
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
  tags_json = {
    '{',
    '  "id": 42,',
    '  "tags": ["draft", "deprecated", "internal"],',
    '  "active": true',
    '}',
  },
  log_json = {
    '{',
    '  "logLevel": "info",',
    '  "maxRetries": 3,',
    '  "verbose": false,',
    '  "debug": true',
    '}',
  },
  deps_json = {
    '{',
    '  "dependencies": {',
    '    "lodash": "^4.17.0",',
    '    "moment": "^2.29.0",',
    '    "axios": "^0.24.0"',
    '  }',
    '}',
  },
  feature_json = {
    '{',
    '  "features": {',
    '    "darkMode": true,',
    '    "betaUi": false,',
    '    "analytics": true',
    '  }',
    '}',
  },
  server_json = {
    '{',
    '  "host": "localhost",',
    '  "port": 8080,',
    '  "protocol": "http"',
    '}',
  },
  user_json = {
    '{',
    '  "user": "admin",',
    '  "token": "xxx-xxx-xxx",',
    '  "expires": 3600',
    '}',
  },
}

return {
  id = '3.13',
  belt = 3,
  lesson = 13,
  title = 'Real Scenario: Edit JSON',
  belt_name = 'orange',
  estimated_minutes = 6,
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
    -- 1. ci" — change string value
    {
      instruction = 'The application name needs updating. Your cursor is inside the value string on '
        .. 'line 2. Use `ci"` to change "my-old-app" to "dashboard-service".',
      initial_content = C.pkg_json,
      -- '  "name": "my-old-app",'
      --             m(12) ... o(15)
      initial_cursor = { 2, 14 },
      par = 21,
      hints = {
        '`ci"` changes the text inside the nearest pair of double quotes.',
        'It deletes "my-old-app" and puts you in Insert mode to type the new name.',
        'Optimal: `ci"dashboard-service<Esc>` (21 keystrokes)',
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
      expected_keystrokes = {
        {'c'}, {'i'}, {'shift','\''},
        {'d'}, {'a'}, {'s'}, {'h'}, {'b'}, {'o'}, {'a'}, {'r'}, {'d'},
        {'-'},
        {'s'}, {'e'}, {'r'}, {'v'}, {'i'}, {'c'}, {'e'},
        {'escape'},
      },
      filetype = 'json',
    },
    -- 2. ci" — change hostname
    {
      instruction = 'Change the `host` value from "localhost" to "prod.example.com". Your cursor '
        .. 'is inside the host string on line 2. Use `ci"`.',
      initial_content = C.server_json,
      -- '  "host": "localhost",'
      --             l(11)
      initial_cursor = { 2, 11 },
      par = 20,
      hints = {
        '`ci"` replaces the content between the nearest double quotes.',
        'Type the new hostname and press Esc.',
        'Optimal: `ci"prod.example.com<Esc>` (20 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '{',
          '  "host": "prod.example.com",',
          '  "port": 8080,',
          '  "protocol": "http"',
          '}',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'i'}, {'shift','\''},
        {'p'}, {'r'}, {'o'}, {'d'},
        {'.'},
        {'e'}, {'x'}, {'a'}, {'m'}, {'p'}, {'l'}, {'e'},
        {'.'},
        {'c'}, {'o'}, {'m'},
        {'escape'},
      },
      filetype = 'json',
    },
    -- 3. da{ — delete nested object (checkpointed)
    {
      instruction = 'The "staging" environment block is no longer needed. Your cursor is inside '
        .. 'the staging object on line 8. Use `da{` to delete the entire block, '
        .. 'then fix the trailing comma on the production closing brace.',
      initial_content = C.env_json,
      initial_cursor = { 8, 6 },
      par = 6,
      hints = {
        '`da{` deletes the entire `{ ... }` block including the lines with braces.',
        'After the block is gone, the comma on the production closing brace line is now a trailing comma.',
        'Optimal: `da{` then `k$x` (6 keystrokes total)',
      },
      checkpoints = {
        { validation = {
          { type = 'buffer_match', expected = {
            '{',
            '  "environments": {',
            '    "production": {',
            '      "url": "https://api.example.com",',
            '      "replicas": 3',
            '    },',
            '  }',
            '}',
          } },
        } },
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
      expected_keystrokes = {
        {'d'}, {'a'}, {'shift','['},
        {'k'},
        {'shift','4'},
        {'x'},
      },
      filetype = 'json',
    },
    -- 4. da{ — delete inner object (features)
    {
      instruction = 'Delete the `features` object entirely (lines 2-6). Your cursor is inside the '
        .. 'features object on line 3. Use `da{` to remove the block.',
      initial_content = C.feature_json,
      initial_cursor = { 3, 4 },
      par = 3,
      hints = {
        '`da{` deletes the enclosing brace block linewise when it spans multiple lines.',
        'Result: `{` on line 1, then `}` on line 2.',
        'Optimal: `da{` (3 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '{',
          '}',
        } },
      },
      expected_keystrokes = {
        {'d'}, {'a'}, {'shift','['},
      },
      filetype = 'json',
    },
    -- 5. ci[ — change array contents
    {
      instruction = 'The tags array has wrong values. Your cursor is inside the square brackets on '
        .. 'line 3. Use `ci[` to change the array contents and type the new values.',
      initial_content = C.tags_json,
      initial_cursor = { 3, 12 },
      par = 26,
      hints = {
        '`ci[` deletes everything inside the square brackets and enters Insert mode.',
        'Type the new array contents between the brackets.',
        'Optimal: `ci["stable", "production"<Esc>` (26 keystrokes)',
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
      expected_keystrokes = {
        {'c'}, {'i'}, {'['},
        {'shift','\''},
        {'s'}, {'t'}, {'a'}, {'b'}, {'l'}, {'e'},
        {'shift','\''},
        {','},
        {'space'},
        {'shift','\''},
        {'p'}, {'r'}, {'o'}, {'d'}, {'u'}, {'c'}, {'t'}, {'i'}, {'o'}, {'n'},
        {'shift','\''},
        {'escape'},
      },
      filetype = 'json',
    },
    -- 6. di[ — clear dependencies array (alt: di{ on object)
    {
      instruction = 'Clear the contents of the `dependencies` object, leaving empty braces. '
        .. 'Your cursor is on line 3 inside the dependencies object. Use `di{` to clear it.',
      initial_content = C.deps_json,
      initial_cursor = { 3, 4 },
      par = 3,
      hints = {
        '`di{` deletes the content between braces but keeps the braces.',
        'Because the braces span multiple lines, deletion is linewise.',
        'Optimal: `di{` (3 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '{',
          '  "dependencies": {',
          '  }',
          '}',
        } },
      },
      expected_keystrokes = {
        {'d'}, {'i'}, {'shift','['},
      },
      filetype = 'json',
    },
    -- 7. dd + kkp — reorder properties
    {
      instruction = 'The "debug" key-value pair on line 5 should be moved above "verbose" on line 4. '
        .. 'Move your cursor to line 5, use `dd` to cut the line, then move to line 3 and press `p` '
        .. 'to paste it below.',
      initial_content = C.log_json,
      initial_cursor = { 5, 2 },
      par = 5,
      hints = {
        '`dd` cuts the current line, storing it in the default register.',
        'After cutting, the cursor is on line 5 (`}`). Move up to line 3 and press `p` to paste below.',
        'Optimal: `ddkkp` (5 keystrokes)',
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
      expected_keystrokes = {
        {'d'}, {'d'}, {'k'}, {'k'}, {'p'},
      },
      filetype = 'json',
    },
    -- 8. ci" — change token value
    {
      instruction = 'Replace the token value with "REDACTED". Your cursor is inside the token string '
        .. 'on line 3. Use `ci"` to change it.',
      initial_content = C.user_json,
      -- '  "token": "xxx-xxx-xxx",'
      --              x(12)
      initial_cursor = { 3, 12 },
      par = 12,
      hints = {
        '`ci"` works from anywhere inside a quoted string.',
        'Type "REDACTED" and press Esc.',
        'Optimal: `ci"REDACTED<Esc>` (12 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '{',
          '  "user": "admin",',
          '  "token": "REDACTED",',
          '  "expires": 3600',
          '}',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'i'}, {'shift','\''},
        {'shift','r'}, {'shift','e'}, {'shift','d'}, {'shift','a'}, {'shift','c'}, {'shift','t'}, {'shift','e'}, {'shift','d'},
        {'escape'},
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
