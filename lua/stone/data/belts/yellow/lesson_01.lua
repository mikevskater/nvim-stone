-- stone/data/belts/yellow/lesson_01.lua
-- Lesson 2.1: The Delete Operator — d + motions: dw db d$ d0 dj dk dd D

local C = {
  python_func = {
    'def process_data(records, config):',
    '    DEPRECATED_FLAG = True',
    '    validated = validate(records)',
    '    filtered = filter_inactive(validated)',
    '    return filtered',
  },
  js_handler = {
    'function handleRequest(req, res) {',
    '  const data = req.body;',
    '  console.log("DEBUG:", data);',
    '  const result = processData(data);',
    '  return res.json(result);',
    '}',
  },
  lua_config = {
    'local config = {',
    '  timeout = 5000,',
    '',
    '  retries = 3,',
    '  verbose = false,',
    '}',
  },
  go_imports = {
    'import (',
    '    "fmt"',
    '    "os"',
    '    "pdb"',
    '    "strings"',
    ')',
  },
  ts_component = {
    'interface Props {',
    '  name: string; // TODO remove old comment about naming conventions that is no longer relevant',
    '  age: number;',
    '}',
  },
  yaml_entry = {
    'services:',
    '  web:',
    '    image: nginx:latest DEPRECATED_DO_NOT_USE',
    '    ports:',
    '      - "8080:80"',
  },
  rust_struct = {
    'struct Config {',
    '    unused_field: String,',
    '    name: String,',
    '    timeout: u64,',
    '}',
  },
  lua_cleanup = {
    'function cleanup(buffer)',
    '  local OBSOLETE_temp = get_data()',
    '  local result = process(buffer)',
    '  return result',
    'end',
  },
}

return {
  id = '2.1',
  belt = 2,
  lesson = 1,
  title = 'The Delete Operator',
  belt_name = 'yellow',
  estimated_minutes = 5,
  concepts = { 'delete-operator', 'operator-motion' },

  intro = {
    text = 'The `d` key is Vim\'s delete operator. On its own it does nothing — you combine it '
      .. 'with a motion to tell Vim what to delete. `dw` deletes a word forward, `db` deletes a word '
      .. 'backward, `d$` (or `D`) deletes to end of line, `d0` deletes to start of line. '
      .. '`dd` deletes the entire current line. '
      .. 'This operator + motion pattern is the grammar of Vim — learn it once, and every new motion '
      .. 'you learn multiplies your editing power.',
    key_takeaways = {
      '`d` + motion = delete that range of text',
      '`dw` deletes a word forward, `db` deletes a word backward',
      '`d$` or `D` deletes to end of line, `d0` deletes to start',
      '`dd` deletes the whole line',
    },
  },

  exercises = {
    -- 1. dw — delete a word (simple)
    {
      instruction = 'Delete the word "DEPRECATED_FLAG" on line 2. Your cursor is on the "D". Use `dw` to remove the word.',
      initial_content = C.python_func,
      initial_cursor = { 2, 4 },
      par = 2,
      hints = {
        '`dw` deletes from the cursor forward to the start of the next word.',
        'It removes "DEPRECATED_FLAG" and the trailing space.',
        'Optimal: `dw`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'def process_data(records, config):',
          '    = True',
          '    validated = validate(records)',
          '    filtered = filter_inactive(validated)',
          '    return filtered',
        } },
      },
      expected_keystrokes = {
        {'d'}, {'w'},
      },
      filetype = 'python',
    },
    -- 2. dw — delete a word (reinforce, different context)
    {
      instruction = 'Delete the word "console" from line 3. Your cursor is on the "c" of "console". Use `dw`.',
      initial_content = C.js_handler,
      -- 'function handleRequest(req, res) {'
      -- '  const data = req.body;'
      -- '  console.log("DEBUG:", data);'
      --   c(2)
      initial_cursor = { 3, 2 },
      par = 2,
      hints = {
        '`dw` deletes the word under the cursor up to the next word boundary.',
        'This removes "console" leaving ".log(...)" on the line.',
        'Optimal: `dw`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'function handleRequest(req, res) {',
          '  const data = req.body;',
          '  .log("DEBUG:", data);',
          '  const result = processData(data);',
          '  return res.json(result);',
          '}',
        } },
      },
      expected_keystrokes = {
        {'d'}, {'w'},
      },
      filetype = 'javascript',
    },
    -- 3. dd — delete entire line
    {
      instruction = 'Delete the debug log line (line 3). Your cursor is on line 3. Use `dd` to remove the whole line.',
      initial_content = C.js_handler,
      initial_cursor = { 3, 0 },
      par = 2,
      hints = {
        '`dd` deletes the entire current line — no motion needed.',
        'The lines below shift up to fill the gap.',
        'Optimal: `dd`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'function handleRequest(req, res) {',
          '  const data = req.body;',
          '  const result = processData(data);',
          '  return res.json(result);',
          '}',
        } },
      },
      expected_keystrokes = {
        {'d'}, {'d'},
      },
      filetype = 'javascript',
    },
    -- 4. dd — delete blank line (reinforce)
    {
      instruction = 'Delete the empty line 3 in the config table. Your cursor is on that blank line. Use `dd`.',
      initial_content = C.lua_config,
      initial_cursor = { 3, 0 },
      par = 2,
      hints = {
        '`dd` works on blank lines too — it removes the entire line.',
        'The content below shifts up.',
        'Optimal: `dd`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local config = {',
          '  timeout = 5000,',
          '  retries = 3,',
          '  verbose = false,',
          '}',
        } },
      },
      expected_keystrokes = {
        {'d'}, {'d'},
      },
      filetype = 'lua',
    },
    -- 5. D — delete to end of line
    {
      instruction = 'Remove the trailing comment from line 2. Your cursor is on the semicolon after "string". '
        .. 'Use `D` to delete from cursor to end of line.',
      initial_content = C.ts_component,
      -- '  name: string; // TODO remove old comment about naming conventions that is no longer relevant'
      --  ;(14)
      initial_cursor = { 2, 14 },
      par = 1,
      hints = {
        '`D` deletes from the cursor to the end of the line (same as `d$`).',
        'Everything from the semicolon onward is removed.',
        'Optimal: `D`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'interface Props {',
          '  name: string',
          '  age: number;',
          '}',
        } },
      },
      expected_keystrokes = {
        {'shift','d'},
      },
      filetype = 'typescript',
    },
    -- 6. d$ — delete to end of line (reinforce)
    {
      instruction = 'Remove the deprecated tag from line 3. Your cursor is on the space before "DEPRECATED". '
        .. 'Use `d$` to delete to end of line.',
      initial_content = C.yaml_entry,
      -- '    image: nginx:latest DEPRECATED_DO_NOT_USE'
      --  ' '(23)
      initial_cursor = { 3, 23 },
      par = 2,
      hints = {
        '`d$` deletes from cursor to the end of the line.',
        'It behaves identically to `D` — both remove to end of line.',
        'Optimal: `d$`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'services:',
          '  web:',
          '    image: nginx:latest',
          '    ports:',
          '      - "8080:80"',
        } },
      },
      expected_keystrokes = {
        {'d'}, {'shift','4'},
      },
      filetype = 'yaml',
    },
    -- 7. db — delete word backward
    {
      instruction = 'Delete the word "unused_field" backward. Your cursor is on the colon after "unused_field" on line 2. '
        .. 'Use `db` to delete the word before the cursor.',
      initial_content = C.rust_struct,
      -- '    unused_field: String,'
      --  u(4)...:(16)
      initial_cursor = { 2, 16 },
      par = 2,
      hints = {
        '`db` deletes backward from the cursor to the start of the previous word.',
        'The cursor is just after "unused_field", so `db` removes it.',
        'Optimal: `db`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'struct Config {',
          '    : String,',
          '    name: String,',
          '    timeout: u64,',
          '}',
        } },
      },
      expected_keystrokes = {
        {'d'}, {'b'},
      },
      filetype = 'rust',
    },
    -- 8. df_ + dd combo with checkpoint
    {
      instruction = 'First, delete the "OBSOLETE_" prefix from line 2 using `df_` (delete forward to and including the underscore). '
        .. 'Then delete the entire line 3 with `dd`.',
      initial_content = C.lua_cleanup,
      -- '  local OBSOLETE_temp = get_data()'
      --  O(8)
      initial_cursor = { 2, 8 },
      par = 6,
      hints = {
        'Underscores are part of a Vim word, so `dw` would delete "OBSOLETE_temp" entirely.',
        'Use `df_` to delete from the cursor forward to and including the underscore — that leaves "temp".',
        'Then `j` to move to line 3 and `dd` to delete it.',
        'Optimal: `df_jdd`',
      },
      checkpoints = {
        { validation = {
          { type = 'buffer_match', expected = {
            'function cleanup(buffer)',
            '  local temp = get_data()',
            '  local result = process(buffer)',
            '  return result',
            'end',
          } },
        } },
      },
      validation = {
        { type = 'buffer_match', expected = {
          'function cleanup(buffer)',
          '  local temp = get_data()',
          '  return result',
          'end',
        } },
      },
      expected_keystrokes = {
        {'d'}, {'f'}, {'shift','-'}, {'j'}, {'d'}, {'d'},
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { 'd', 'dw', 'db', 'd$', 'd0', 'dj', 'dk', 'dd', 'D' },
  xp_base = 100,

  summary = {
    text = 'You have learned the delete operator `d`, the first piece of Vim\'s composable grammar. '
      .. 'Every motion you already know — `w`, `b`, `$`, `0`, `j`, `k` — now doubles as a delete target. '
      .. 'This operator + motion pattern is the key to efficient editing.',
    key_takeaways = {
      '`d` + motion deletes the range covered by that motion',
      '`dd` is a shortcut to delete the whole current line',
      '`D` is a shortcut for `d$` (delete to end of line)',
    },
    next_lesson = '2.2',
  },
}
