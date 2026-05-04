-- stone/data/belts/yellow/lesson_13.lua
-- Lesson 2.13: Real Scenario: Refactor Names — cw . n *

local C = {
  lua_tmp = {
    'function parse_response(raw)',
    '  local tmp = json.decode(raw)',
    '  tmp.timestamp = os.time()',
    '  tmp.parsed = true',
    '  if tmp.error then',
    '    log.warn("Parse error: " .. tmp.error)',
    '    return nil',
    '  end',
    '  return tmp',
    'end',
  },
  js_getData = {
    'const api = require("./api");',
    '',
    'async function loadDashboard() {',
    '  const users = await api.getData("/users");',
    '  const posts = await api.getData("/posts");',
    '  const stats = await api.getData("/stats");',
    '  return { users, posts, stats };',
    '}',
  },
  lua_cb = {
    'function retry(fn, attempts, cb)',
    '  for i = 1, attempts do',
    '    local ok, err = pcall(fn)',
    '    if ok then',
    '      cb(nil, true)',
    '      return',
    '    end',
    '  end',
    '  cb("max retries exceeded")',
    'end',
  },
  py_widget = {
    'class Widget:',
    '    def __init__(self, name, width, height):',
    '        self.name = name',
    '        self.width = width',
    '        self.height = height',
    '',
    '    def render(self):',
    '        title = self.name.upper()',
    '        border = "-" * len(self.name)',
    '        return f"{border}\\n{title}\\n{border}"',
  },
  lua_config = {
    'local config = {',
    '  host = "localhost",',
    '  port = 8080,',
    '}',
    '',
    'function connect()',
    '  local url = config.host .. ":" .. config.port',
    '  return http.get(url)',
    'end',
  },
  js_items = {
    'function render(items) {',
    '  const sorted = items.sort();',
    '  const filtered = items.filter(x => x.active);',
    '  return items.map(x => x.name);',
    '}',
  },
  py_ctx = {
    'def process(ctx):',
    '    validate(ctx)',
    '    transform(ctx)',
    '    if ctx.ready:',
    '        execute(ctx)',
    '    save(ctx)',
  },
}

return {
  id = '2.13',
  belt = 2,
  lesson = 13,
  title = 'Real Scenario: Refactor Names',
  belt_name = 'yellow',
  estimated_minutes = 6,
  concepts = { 'rename-variable', 'dot-repeat-applied', 'search-and-change' },

  intro = {
    text = 'Renaming variables and functions is one of the most common editing tasks. Vim makes this '
      .. 'fast with a powerful workflow: place your cursor on the word, press `*` to search for it, '
      .. 'then `cw` to change the first occurrence. Now `n` finds the next match and `.` repeats the '
      .. 'change. You get `n.n.n.` — a rapid-fire rename across the file with full control over which '
      .. 'occurrences to change. This is faster than search-and-replace for small, targeted renames.',
    key_takeaways = {
      '`*` searches for the word under the cursor',
      '`cw` changes a word — type the new name and press Escape',
      '`n` jumps to the next match, `.` repeats the last change',
      '`n.n.n.` gives you interactive, controlled renaming',
    },
  },

  exercises = {
    -- 1. *N + cw + n. — simple rename (6 occurrences)
    {
      instruction = 'Rename `tmp` to `result` throughout this function. Your cursor is on the first `tmp` '
        .. '(line 2). Press `*` to search for the word (this also sets the search pattern), `N` to return '
        .. 'to the first match, `cw` to change it, then `n.` to apply the change at each remaining occurrence.',
      initial_content = C.lua_tmp,
      initial_cursor = { 2, 8 },
      par = 22,
      hints = {
        '`*` searches for the word under the cursor and jumps to the next match. `N` takes you back to the first.',
        'Use `cw` to delete "tmp" and enter insert mode, type `result`, then Escape.',
        'Press `n.` to jump to each remaining occurrence and repeat the change — there are 5 more after the first.',
        'Optimal: `*Ncwresult<Esc>n.n.n.n.n.`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'function parse_response(raw)',
          '  local result = json.decode(raw)',
          '  result.timestamp = os.time()',
          '  result.parsed = true',
          '  if result.error then',
          '    log.warn("Parse error: " .. result.error)',
          '    return nil',
          '  end',
          '  return result',
          'end',
        } },
      },
      expected_keystrokes = {
        {'shift','8'}, {'shift','n'},
        {'c'}, {'w'},
        {'r'}, {'e'}, {'s'}, {'u'}, {'l'}, {'t'},
        {'escape'},
        {'n'}, {'.'},
        {'n'}, {'.'},
        {'n'}, {'.'},
        {'n'}, {'.'},
        {'n'}, {'.'},
      },
      filetype = 'lua',
    },
    -- 2. *N + cw + n. — using star search (3 occurrences)
    {
      instruction = 'Rename `getData` to `fetchData` at all three call sites. Your cursor is on "getData" (line 4). '
        .. 'Press `*` to search (jumps to next match), `N` to return to the first, then `cw` to change it, '
        .. 'then `n.` for the rest.',
      initial_content = C.js_getData,
      initial_cursor = { 4, 30 },
      par = 20,
      hints = {
        '`*` searches for "getData" and jumps to the next match; `N` brings you back to the first.',
        'Use `cwfetchData<Esc>` to change the first match.',
        'Use `n.` for each remaining match — there are 2 more.',
        'Optimal: `*NcwfetchData<Esc>n.n.`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'const api = require("./api");',
          '',
          'async function loadDashboard() {',
          '  const users = await api.fetchData("/users");',
          '  const posts = await api.fetchData("/posts");',
          '  const stats = await api.fetchData("/stats");',
          '  return { users, posts, stats };',
          '}',
        } },
      },
      expected_keystrokes = {
        {'shift','8'}, {'shift','n'},
        {'c'}, {'w'},
        {'f'}, {'e'}, {'t'}, {'c'}, {'h'},
        {'shift','d'}, {'a'}, {'t'}, {'a'},
        {'escape'},
        {'n'}, {'.'},
        {'n'}, {'.'},
      },
      filetype = 'javascript',
    },
    -- 3. *N + cw + n. with checkpoint — rename parameter
    {
      instruction = 'Rename `cb` to `callback` in this function. Your cursor is on the `c` of `cb` in the signature '
        .. '(line 1). Press `*` then `N` to set the search pattern and return, then `cw` + `n.` to rename all 3.',
      initial_content = C.lua_cb,
      -- 'function retry(fn, attempts, cb)'
      --  c(29)b(30)
      initial_cursor = { 1, 29 },
      par = 16,
      hints = {
        '`*N` searches for "cb" and returns to the first match (the parameter).',
        'Use `cwcallback<Esc>` to change it.',
        'Press `n.` twice — there are 2 more `cb` occurrences after the first.',
        'Optimal: `*Ncwcallback<Esc>n.n.`',
      },
      checkpoints = {
        { validation = {
          { type = 'buffer_match', expected = {
            'function retry(fn, attempts, callback)',
            '  for i = 1, attempts do',
            '    local ok, err = pcall(fn)',
            '    if ok then',
            '      cb(nil, true)',
            '      return',
            '    end',
            '  end',
            '  cb("max retries exceeded")',
            'end',
          } },
        } },
      },
      validation = {
        { type = 'buffer_match', expected = {
          'function retry(fn, attempts, callback)',
          '  for i = 1, attempts do',
          '    local ok, err = pcall(fn)',
          '    if ok then',
          '      callback(nil, true)',
          '      return',
          '    end',
          '  end',
          '  callback("max retries exceeded")',
          'end',
        } },
      },
      expected_keystrokes = {
        {'shift','8'}, {'shift','n'},
        {'c'}, {'w'},
        {'c'}, {'a'}, {'l'}, {'l'}, {'b'}, {'a'}, {'c'}, {'k'},
        {'escape'},
        {'n'}, {'.'},
        {'n'}, {'.'},
      },
      filetype = 'lua',
    },
    -- 4. Selective rename — skip some with n
    {
      instruction = 'Rename `self.name` to `self.label` (three occurrences on lines 3, 8, 9) but do NOT change '
        .. 'the `name` parameter or `self.name`\'s plain occurrences. Your cursor is on `name` of `self.name` at line 3, col 13. '
        .. 'Press `*` then `N` to search and return, then `cwlabel<Esc>`, then `n.` selectively — use plain `n` to skip.',
      initial_content = C.py_widget,
      initial_cursor = { 3, 13 },
      par = 18,
      hints = {
        '`*N` sets the search pattern for "name" and returns to the first `self.name`.',
        'Use `cwlabel<Esc>` to change the first occurrence.',
        'Press `n` to find each match. Skip unwanted matches with `n` alone; apply with `.` when it is `self.name`.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'class Widget:',
          '    def __init__(self, name, width, height):',
          '        self.label = name',
          '        self.width = width',
          '        self.height = height',
          '',
          '    def render(self):',
          '        title = self.label.upper()',
          '        border = "-" * len(self.label)',
          '        return f"{border}\\n{title}\\n{border}"',
        } },
      },
      expected_keystrokes = {
        {'shift','8'}, {'shift','n'},
        {'c'}, {'w'},
        {'l'}, {'a'}, {'b'}, {'e'}, {'l'},
        {'escape'},
        {'n'},
        {'n'}, {'.'},
        {'n'}, {'.'},
      },
      filetype = 'python',
    },
    -- 5. Rename config key
    {
      instruction = 'Rename `host` to `hostname` in both occurrences. Your cursor is on "host" at line 2, col 2. '
        .. 'Use `*N` to set the search pattern and return, `cwhostname<Esc>` to change it, then `n.` for the second occurrence.',
      initial_content = C.lua_config,
      initial_cursor = { 2, 2 },
      par = 16,
      hints = {
        '`*N` searches for "host" and returns to the first match.',
        'Use `cwhostname<Esc>` to change the first occurrence on line 2.',
        'Press `n.` to jump to line 7 and apply the same change.',
        'Optimal: `*Ncwhostname<Esc>n.`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local config = {',
          '  hostname = "localhost",',
          '  port = 8080,',
          '}',
          '',
          'function connect()',
          '  local url = config.hostname .. ":" .. config.port',
          '  return http.get(url)',
          'end',
        } },
      },
      expected_keystrokes = {
        {'shift','8'}, {'shift','n'},
        {'c'}, {'w'},
        {'h'}, {'o'}, {'s'}, {'t'}, {'n'}, {'a'}, {'m'}, {'e'},
        {'escape'},
        {'n'}, {'.'},
      },
      filetype = 'lua',
    },
    -- 6. Rename across function (6 occurrences)
    {
      instruction = 'Rename `ctx` to `context` everywhere in this function. Your cursor is on the first '
        .. '`ctx` at line 1, col 12. Use `*N` to set the search, then `cw` + `n.` to change all 6 occurrences.',
      initial_content = C.py_ctx,
      initial_cursor = { 1, 12 },
      par = 22,
      hints = {
        '`*N` searches for "ctx" and returns cursor to the first match.',
        'Use `cwcontext<Esc>` to change the first occurrence.',
        'Press `n.` five times — there are 5 more `ctx` references after the first.',
        'Optimal: `*Ncwcontext<Esc>n.n.n.n.n.`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'def process(context):',
          '    validate(context)',
          '    transform(context)',
          '    if context.ready:',
          '        execute(context)',
          '    save(context)',
        } },
      },
      expected_keystrokes = {
        {'shift','8'}, {'shift','n'},
        {'c'}, {'w'},
        {'c'}, {'o'}, {'n'}, {'t'}, {'e'}, {'x'}, {'t'},
        {'escape'},
        {'n'}, {'.'},
        {'n'}, {'.'},
        {'n'}, {'.'},
        {'n'}, {'.'},
        {'n'}, {'.'},
      },
      filetype = 'python',
    },
    -- 7. Rename with items (selective skip)
    {
      instruction = 'Clean up a broken pipeline. Lines 3 and 4 incorrectly use "items" instead of the intermediate '
        .. 'variables "sorted" and "filtered". The `items` parameter on line 1 and the `items.sort()` call on '
        .. 'line 2 should stay. Your cursor is at the start of line 1. Use `/items<CR>` then navigate '
        .. 'matches with `n` and apply `cw` with different replacements where needed.',
      initial_content = C.js_items,
      initial_cursor = { 1, 0 },
      par = 25,
      hints = {
        '`/items<CR>` starts at line 1 and jumps to the first match (the parameter on line 1). Press `n` to skip it.',
        '`n` again lands on line 2 `items.sort()` — this one is correct, skip with another `n`.',
        'Next `n` lands on line 3 `items.filter` — use `cwsorted<Esc>` to replace with "sorted".',
        'Press `n` to find line 4 `items.map` — use `cwfiltered<Esc>`. Two separate `cw` commands, not dot-repeat.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'function render(items) {',
          '  const sorted = items.sort();',
          '  const filtered = sorted.filter(x => x.active);',
          '  return filtered.map(x => x.name);',
          '}',
        } },
      },
      expected_keystrokes = {
        {'/'},
        {'i'}, {'t'}, {'e'}, {'m'}, {'s'},
        {'enter'},
        {'n'},
        {'n'},
        {'c'}, {'w'},
        {'s'}, {'o'}, {'r'}, {'t'}, {'e'}, {'d'},
        {'escape'},
        {'n'},
        {'c'}, {'w'},
        {'f'}, {'i'}, {'l'}, {'t'}, {'e'}, {'r'}, {'e'}, {'d'},
        {'escape'},
      },
      filetype = 'javascript',
    },
  },

  keys_introduced = { 'cw', '.', 'n', '*' },
  xp_base = 100,

  summary = {
    text = 'The `*` then `cw` then `n.n.n.` workflow is one of the most practical patterns in Vim. '
      .. 'It gives you the speed of search-and-replace with the precision of manual editing — you '
      .. 'decide at each match whether to apply the change or skip it.',
    key_takeaways = {
      '`*` + `cw` + `n.` is the interactive rename workflow',
      'Skip unwanted matches with `n` alone; apply with `.`',
      'This works for any word-level renaming across a file',
    },
    next_lesson = '2.14',
  },
}
