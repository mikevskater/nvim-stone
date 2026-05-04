-- stone/data/belts/yellow/lesson_08.lua
-- Lesson 2.8: Case Changing — ~ g~{motion} gU{motion} gu{motion} gUU guu

local C = {
  py_bool = {
    'config = {',
    '  enabled = True,',
    '  verbose = False,',
    '}',
  },
  py_caps = {
    'status = "LOADING"',
    'mode = "ACTIVE"',
  },
  lua_const = {
    'local max_retries = 3',
    'local request_timeout = 5000',
    'local base_url = "https://api.example.com"',
  },
  js_method = {
    'const query = db',
    '  .SELECT("id", "name")',
    '  .from("users")',
    '  .where("active", true);',
  },
  sql_lower = {
    'select id, name, email from users where active = true;',
  },
  yaml_header = {
    'TITLE: My Project Config',
    'version: 1.0.0',
  },
  ts_enum = {
    'enum Color {',
    '  RED = "red",',
    '  green = "green",',
    '  BLUE = "blue",',
    '}',
  },
}

return {
  id = '2.8',
  belt = 2,
  lesson = 8,
  title = 'Case Changing',
  belt_name = 'yellow',
  estimated_minutes = 4,
  concepts = { 'toggle-case', 'uppercase', 'lowercase' },

  intro = {
    text = 'Vim provides several ways to change letter case without retyping. '
      .. '`~` toggles the case of the character under the cursor and advances. '
      .. '`gU{motion}` uppercases over a motion (e.g., `gUiw` for the current word, `gUU` for the whole line). '
      .. '`gu{motion}` lowercases over a motion. These are essential for renaming variables '
      .. 'and fixing case conventions.',
    key_takeaways = {
      '`~` toggles case of a single character and moves right',
      '`gUiw` or `gUw` uppercases a word, `gUU` uppercases the whole line',
      '`guiw` or `guw` lowercases a word, `guu` lowercases the whole line',
    },
  },

  exercises = {
    -- 1. ~ — toggle single char
    {
      instruction = 'The boolean `True` should be lowercase `true`. Your cursor is on the `T`. '
        .. 'Use `~` to toggle the `T` to `t`.',
      initial_content = C.py_bool,
      -- '  enabled = True,'
      --  T(12)
      initial_cursor = { 2, 12 },
      par = 1,
      hints = {
        'Press `~` once — it toggles the character under the cursor.',
        'Uppercase becomes lowercase, lowercase becomes uppercase.',
        'Optimal: `~`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'config = {',
          '  enabled = true,',
          '  verbose = False,',
          '}',
        } },
      },
      expected_keystrokes = {
        {'shift','`'},
      },
      filetype = 'python',
    },
    -- 2. 3~ — toggle multiple chars
    {
      instruction = 'The status "LOADING" should be "loading". Your cursor is on the "L". '
        .. 'Use `7~` to toggle all 7 characters.',
      initial_content = C.py_caps,
      -- 'status = "LOADING"'
      --  L(10)
      initial_cursor = { 1, 10 },
      par = 2,
      hints = {
        'A count before `~` toggles that many characters.',
        '`7~` toggles 7 characters: L→l, O→o, A→a, D→d, I→i, N→n, G→g.',
        'Optimal: `7~`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'status = "loading"',
          'mode = "ACTIVE"',
        } },
      },
      expected_keystrokes = {
        {'7'}, {'shift','`'},
      },
      filetype = 'python',
    },
    -- 3. gUiw — uppercase word
    {
      instruction = 'The constant `max_retries` should be `MAX_RETRIES` (screaming snake case). '
        .. 'Your cursor is on the `m`. Use `gUiw` to uppercase the entire word.',
      initial_content = C.lua_const,
      -- 'local max_retries = 3'
      --  m(6)
      initial_cursor = { 1, 6 },
      par = 4,
      hints = {
        '`gU` starts an uppercase operation. `iw` targets the inner word.',
        '`gUiw` uppercases the whole word under the cursor.',
        'Optimal: `gUiw`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local MAX_RETRIES = 3',
          'local request_timeout = 5000',
          'local base_url = "https://api.example.com"',
        } },
      },
      expected_keystrokes = {
        {'g'}, {'shift','u'}, {'i'}, {'w'},
      },
      filetype = 'lua',
    },
    -- 4. gUiw — uppercase word (reinforce)
    {
      instruction = 'The enum value `green` on line 3 should be `GREEN` to match the others. '
        .. 'Your cursor is on the "g". Use `gUiw`.',
      initial_content = C.ts_enum,
      -- '  green = "green",'
      --  g(2)
      initial_cursor = { 3, 2 },
      par = 4,
      hints = {
        '`gUiw` uppercases the inner word under the cursor.',
        'The word "green" becomes "GREEN" to match RED and BLUE.',
        'Optimal: `gUiw`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'enum Color {',
          '  RED = "red",',
          '  GREEN = "green",',
          '  BLUE = "blue",',
          '}',
        } },
      },
      expected_keystrokes = {
        {'g'}, {'shift','u'}, {'i'}, {'w'},
      },
      filetype = 'typescript',
    },
    -- 5. guiw — lowercase word
    {
      instruction = 'The SQL keyword `SELECT` should be lowercase `select` for this project style. '
        .. 'Your cursor is on the `S`. Use `guiw` to lowercase the word.',
      initial_content = C.js_method,
      -- '  .SELECT("id", "name")'
      --  S(3)
      initial_cursor = { 2, 3 },
      par = 4,
      hints = {
        '`gu` starts a lowercase operation. `iw` targets the inner word.',
        '`guiw` lowercases the entire word under the cursor.',
        'Optimal: `guiw`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'const query = db',
          '  .select("id", "name")',
          '  .from("users")',
          '  .where("active", true);',
        } },
      },
      expected_keystrokes = {
        {'g'}, {'u'}, {'i'}, {'w'},
      },
      filetype = 'javascript',
    },
    -- 6. gUU — uppercase entire line
    {
      instruction = 'Uppercase the entire SQL query to follow SQL conventions. '
        .. 'Your cursor is on line 1. Use `gUU` to uppercase the whole line.',
      initial_content = C.sql_lower,
      initial_cursor = { 1, 0 },
      par = 3,
      hints = {
        '`gUU` uppercases every character on the current line.',
        'It works like `gU` applied to the whole line (similar to `dd` being `d` on a line).',
        'Optimal: `gUU`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'SELECT ID, NAME, EMAIL FROM USERS WHERE ACTIVE = TRUE;',
        } },
      },
      expected_keystrokes = {
        {'g'}, {'shift','u'}, {'shift','u'},
      },
      filetype = 'sql',
    },
    -- 7. guu — lowercase entire line
    {
      instruction = 'The title line is inconsistently capitalized. Your cursor is on line 1. Use `guu` to lowercase the whole line.',
      initial_content = C.yaml_header,
      initial_cursor = { 1, 0 },
      par = 3,
      hints = {
        '`guu` lowercases every character on the current line.',
        'This is the counterpart to `gUU`.',
        'Optimal: `guu`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'title: my project config',
          'version: 1.0.0',
        } },
      },
      expected_keystrokes = {
        {'g'}, {'u'}, {'u'},
      },
      filetype = 'yaml',
    },
  },

  keys_introduced = { '~', 'gUiw', 'guiw', 'gUU', 'guu' },
  xp_base = 100,

  summary = {
    text = 'Case-changing operators let you fix naming conventions without retyping. '
      .. '`~` is quick for single characters, while `gU` and `gu` with motions handle '
      .. 'words, lines, or any text object in one stroke.',
    key_takeaways = {
      '`~` toggles a single character, `gU`/`gu` + motion for bulk changes',
      'Combine with text objects: `gUiw`, `guap`, `gU$`, etc.',
    },
    next_lesson = '2.9',
  },
}
