-- stone/data/belts/blue/lesson_02.lua
-- Lesson 5.2: Word Under Cursor — * # g* g#

return {
  id = '5.2',
  belt = 5,
  lesson = 2,
  title = 'Word Under Cursor',
  belt_name = 'blue',
  estimated_minutes = 4,
  concepts = { 'star-search', 'hash-search', 'partial-word-search' },

  intro = {
    text = 'When your cursor is on a word, you can instantly search for all occurrences of that '
      .. 'exact word. Press `*` to search forward for the word under the cursor, or `#` to '
      .. 'search backward. These perform a whole-word search — `*` on `get` will not match '
      .. '`get_name`. For partial matches, use `g*` and `g#`, which match the word as a '
      .. 'substring. These commands are the fastest way to find all usages of a variable or '
      .. 'function name.',
    key_takeaways = {
      '`*` searches forward for the exact whole word under the cursor',
      '`#` searches backward for the exact whole word under the cursor',
      '`g*` searches forward for a partial match (word as substring)',
      '`g#` searches backward for a partial match (word as substring)',
    },
    demo = {
      description = 'Watch how `*` instantly jumps to the next occurrence of the word under the cursor.',
      keystrokes = { '*', '*', '#' },
      initial_content = {
        'local count = 0',
        'for i = 1, 10 do',
        '  count = count + 1',
        'end',
        'print(count)',
      },
      initial_cursor = { 1, 6 },
    },
  },

  exercises = {
    {
      instruction = 'Your cursor is on the word `name` on line 1. Press `*` to jump to the '
        .. 'next occurrence of `name`. Your cursor should land on line 3.',
      initial_content = {
        'local name = get_input()',
        'local age = parse_age(input)',
        'if name ~= "" then',
        '  greet(name)',
        'end',
      },
      initial_cursor = { 1, 6 },
      par = 1,
      hints = {
        '`*` searches forward for the whole word under the cursor.',
        'With the cursor on `name`, press `*` once to jump to the next `name`.',
        'Optimal: `*` (1 keystroke) — lands on `name` at line 3.',
      },
      validation = {
        { type = 'cursor_position', target = { 3, 3 } },
      },
      expected_keystrokes = {
        {'shift','8'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Your cursor is on `result` on line 5. Press `#` to jump backward to '
        .. 'the previous occurrence of `result`. Your cursor should land on line 3.',
      initial_content = {
        'function transform(data)',
        '  local temp = preprocess(data)',
        '  local result = compute(temp)',
        '  log("computed")',
        '  return result',
        'end',
      },
      initial_cursor = { 5, 9 },
      par = 1,
      hints = {
        '`#` is like `*` but searches backward instead of forward.',
        'Press `#` once while on `result` to jump to the previous occurrence.',
        'Optimal: `#` (1 keystroke) — lands on `result` at line 3.',
      },
      validation = {
        { type = 'cursor_position', target = { 3, 8 } },
      },
      expected_keystrokes = {
        {'shift','3'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Your cursor is on `get` at line 1. Use `*` to search for the whole '
        .. 'word `get`. Notice that `*` skips `get_name` and `get_value` because they are '
        .. 'not exact matches. You should land on the standalone `get` on line 6.',
      initial_content = {
        'local get = require("cache").get',
        '',
        'local function get_name(id)',
        '  return names[id]',
        'end',
        '',
        'local function get_value(key)',
        '  return get(key)',
        'end',
      },
      initial_cursor = { 1, 6 },
      par = 1,
      hints = {
        '`*` performs a whole-word search, matching only the exact word boundaries.',
        'Press `*` once — it will skip `get_name` and `get_value` since they are different words.',
        'Optimal: `*` (1 keystroke) — lands on the standalone `get` at line 1 col 29 '
          .. 'or wraps to the next whole-word match.',
      },
      validation = {
        { type = 'cursor_position', target = { 1, 29 } },
      },
      expected_keystrokes = {
        {'shift','8'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Your cursor is on `log` at line 1. Use `g*` to do a partial search '
        .. 'that also matches `logger` and `log_error`. You should land on `logger` at line 3.',
      initial_content = {
        'local log = require("logging")',
        '',
        'local logger = log.create("app")',
        'logger:info("started")',
        '',
        'local function log_error(msg)',
        '  logger:error(msg)',
        'end',
      },
      initial_cursor = { 1, 6 },
      par = 2,
      hints = {
        '`g*` searches forward like `*` but does not require whole-word boundaries.',
        'Press `g*` while on `log` — it matches `log`, `logger`, and `log_error` as substrings.',
        'Optimal: `g*` (2 keystrokes) — lands on `log` within `logger` at line 3.',
      },
      validation = {
        { type = 'cursor_position', target = { 3, 6 } },
      },
      expected_keystrokes = {
        {'g'}, {'shift','8'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Your cursor is on `item` at line 7. Use `g#` to search backward for '
        .. 'partial matches of `item`, landing on `items` at line 4.',
      initial_content = {
        'function process_items(input)',
        '  local items = parse(input)',
        '  local total = 0',
        '  for _, entry in ipairs(items) do',
        '    total = total + entry.value',
        '  end',
        '  local item = items[1]',
        '  return total, item',
        'end',
      },
      initial_cursor = { 7, 8 },
      par = 2,
      hints = {
        '`g#` searches backward for a partial match — the word as a substring.',
        'Press `g#` while on `item` to match `items` on line 4 inside `ipairs(items)`.',
        'Optimal: `g#` (2 keystrokes) — lands on `item` within `items` on a previous line.',
      },
      validation = {
        { type = 'cursor_position', target = { 4, 25 } },
      },
      expected_keystrokes = {
        {'g'}, {'shift','3'},
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { '*', '#', 'g*', 'g#' },
  xp_base = 100,

  summary = {
    text = 'The `*` and `#` commands are the fastest way to search for the word under your cursor — '
      .. 'no need to type the search pattern. Use `*`/`#` for exact whole-word matches when '
      .. 'tracking a specific variable, and `g*`/`g#` when you want partial matches to catch '
      .. 'related names like prefixed or suffixed variants.',
    key_takeaways = {
      '`*` and `#` search for the exact whole word — great for variable tracking',
      '`g*` and `g#` search for partial matches — catches related names',
      'Combine with `n`/`N` from lesson 5.1 to keep cycling through matches',
    },
    next_lesson = '5.3',
  },
}
