-- stone/data/belts/orange/lesson_10.lua
-- Lesson 3.10: Search + Visual: gn & gN — search-driven editing

local C = {
  js_handler = {
    'function handleResponse(status) {',
    '  if (status === "error") {',
    '    logMessage("Request returned error");',
    '  }',
    '}',
  },
  lua_cnt = {
    'local cnt = 0',
    'for _, item in ipairs(items) do',
    '  if item.active then',
    '    cnt = cnt + 1',
    '  end',
    'end',
    'print("Total: " .. cnt)',
  },
  md_todos = {
    '# Project Setup',
    '- TODO Install dependencies',
    '- Configure database',
    '- TODO Write migration scripts',
    '- Set up CI pipeline',
    '- TODO Add monitoring alerts',
  },
  js_getdata = {
    'async function getData(url) {',
    '  const response = await fetch(url);',
    '  return response.json();',
    '}',
    '',
    '// Usage',
    'const users = await getData("/api/users");',
    'const posts = await getData("/api/posts");',
    'console.log("getData loaded:", users.length, "users");',
  },
  c_todo = {
    '-- TODO fix login',
    '-- TODO remove debug',
    '-- TODO add tests',
  },
  rust_unwrap = {
    'fn parse(line: &str) -> i32 {',
    '    let parts = line.split(",").collect::<Vec<_>>();',
    '    let first = parts[0].parse().unwrap();',
    '    let second = parts[1].parse().unwrap();',
    '    first + second',
    '}',
  },
  sql_tbl = {
    'SELECT user_id, user_name, user_email',
    'FROM users',
    'WHERE user_id > 10',
    'ORDER BY user_name;',
  },
  html_class = {
    '<div class="btn-sm">Save</div>',
    '<div class="btn-sm">Cancel</div>',
    '<div class="btn-sm">Delete</div>',
  },
}

return {
  id = '3.10',
  belt = 3,
  lesson = 10,
  title = 'Search + Visual: gn & gN',
  belt_name = 'orange',
  estimated_minutes = 5,
  concepts = { 'gn-select', 'cgn-pattern', 'search-and-replace-dot' },

  intro = {
    text = '`gn` is a motion that selects the next search match in Visual mode. On its own, `gn` jumps '
      .. 'to the next match of the last `/` search and visually selects it. Combined with operators, '
      .. 'it becomes incredibly powerful: `cgn` changes the next match, and `dgn` deletes it. '
      .. 'The magic happens when you press `.` afterward — it repeats the change on the next match. '
      .. 'This gives you an interactive, one-at-a-time search-and-replace that is faster than `:s` '
      .. 'for small batches and gives you full control to skip matches with `n`.',
    key_takeaways = {
      '`gn` visually selects the next search match; `gN` selects the previous',
      '`cgn` changes the next match — press `.` to repeat on the next one',
      '`dgn` deletes the next match — `.` repeats; `n` skips a match',
    },
  },

  exercises = {
    -- 1. /pattern + gn + d — search then delete
    {
      instruction = 'First search for "error" with `/error` + Enter. Then press `gn` to visually '
        .. 'select the next occurrence. Verify the word is highlighted, then press `d` to delete it.',
      initial_content = C.js_handler,
      initial_cursor = { 1, 0 },
      par = 10,
      hints = {
        'Type `/error` and press Enter to search. The cursor lands on the first match.',
        'Press `gn` to visually select that match, then `d` to delete it.',
        'Optimal: `/error<CR>gnd` (10 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'function handleResponse(status) {',
          '  if (status === "") {',
          '    logMessage("Request returned error");',
          '  }',
          '}',
        } },
      },
      expected_keystrokes = {
        {'/'},
        {'e'}, {'r'}, {'r'}, {'o'}, {'r'},
        {'enter'},
        {'g'}, {'n'},
        {'d'},
      },
      filetype = 'javascript',
    },
    -- 2. cgn + . — rename across occurrences (checkpointed)
    {
      instruction = 'Rename the variable `cnt` to `count` using the `cgn` workflow. '
        .. 'Search for `cnt` with `/cnt` + Enter, then type `cgn`, type `count`, press `Esc`, '
        .. 'and press `.` three times to replace the remaining three occurrences.',
      initial_content = C.lua_cnt,
      initial_cursor = { 1, 0 },
      par = 17,
      hints = {
        'Type `/cnt` + Enter to search, then `cgn` to change the first match.',
        'Type `count` then `Esc`. The first `cnt` is now `count`.',
        'Optimal: `/cnt<CR>cgncount<Esc>...` (17 keystrokes)',
      },
      checkpoints = {
        { validation = {
          { type = 'buffer_match', expected = {
            'local count = 0',
            'for _, item in ipairs(items) do',
            '  if item.active then',
            '    cnt = cnt + 1',
            '  end',
            'end',
            'print("Total: " .. cnt)',
          } },
        } },
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local count = 0',
          'for _, item in ipairs(items) do',
          '  if item.active then',
          '    count = count + 1',
          '  end',
          'end',
          'print("Total: " .. count)',
        } },
      },
      expected_keystrokes = {
        {'/'},
        {'c'}, {'n'}, {'t'},
        {'enter'},
        {'c'}, {'g'}, {'n'},
        {'c'}, {'o'}, {'u'}, {'n'}, {'t'},
        {'escape'},
        {'.'}, {'.'}, {'.'},
      },
      filetype = 'lua',
    },
    -- 3. cgn + . — rename function across file
    {
      instruction = 'Rename the function `getData` to `fetchData` across all four occurrences. '
        .. 'Search for `getData` with `/getData` + Enter, use `cgn` to change the first match '
        .. 'to `fetchData`, press `Esc`, then `.` three times.',
      initial_content = C.js_getdata,
      initial_cursor = { 1, 0 },
      par = 25,
      hints = {
        'Type `/getData` + Enter to find the first match, then `cgn` to change it.',
        'Type `fetchData`, press `Esc`, then press `.` three times for the other occurrences.',
        'Optimal: `/getData<CR>cgnfetchData<Esc>...` (25 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'async function fetchData(url) {',
          '  const response = await fetch(url);',
          '  return response.json();',
          '}',
          '',
          '// Usage',
          'const users = await fetchData("/api/users");',
          'const posts = await fetchData("/api/posts");',
          'console.log("fetchData loaded:", users.length, "users");',
        } },
      },
      expected_keystrokes = {
        {'/'},
        {'g'}, {'e'}, {'t'}, {'shift','d'}, {'a'}, {'t'}, {'a'},
        {'enter'},
        {'c'}, {'g'}, {'n'},
        {'f'}, {'e'}, {'t'}, {'c'}, {'h'}, {'shift','d'}, {'a'}, {'t'}, {'a'},
        {'escape'},
        {'.'}, {'.'}, {'.'},
      },
      filetype = 'javascript',
    },
    -- 4. dgn + . — delete pattern repeatedly
    {
      instruction = 'Delete all occurrences of the word "TODO " (with trailing space). '
        .. 'Search with `/TODO ` + Enter, then `dgn` to delete the first match, '
        .. 'and `.` twice more for the remaining two.',
      initial_content = C.md_todos,
      initial_cursor = { 1, 0 },
      par = 12,
      hints = {
        'Type `/TODO ` (with the trailing space) and press Enter.',
        'Press `dgn` to delete the first "TODO " match, then `.` to repeat.',
        'Optimal: `/TODO <CR>dgn..` (12 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '# Project Setup',
          '- Install dependencies',
          '- Configure database',
          '- Write migration scripts',
          '- Set up CI pipeline',
          '- Add monitoring alerts',
        } },
      },
      expected_keystrokes = {
        {'/'},
        {'shift','t'}, {'shift','o'}, {'shift','d'}, {'shift','o'},
        {'space'},
        {'enter'},
        {'d'}, {'g'}, {'n'},
        {'.'}, {'.'},
      },
      filetype = 'markdown',
    },
    -- 5. dgn + . — remove unwrap() calls
    {
      instruction = 'Delete both `.unwrap()` calls on lines 3-4. Search with `/.unwrap()` + Enter, '
        .. 'then `dgn` to remove the first, and `.` to repeat.',
      initial_content = C.rust_unwrap,
      initial_cursor = { 1, 0 },
      par = 15,
      hints = {
        'The `.` in the pattern matches any char, but literal dot works fine here for search.',
        '`dgn` deletes the next match; `.` repeats the delete.',
        'Optimal: `/.unwrap()<CR>dgn.` (15 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'fn parse(line: &str) -> i32 {',
          '    let parts = line.split(",").collect::<Vec<_>>();',
          '    let first = parts[0].parse();',
          '    let second = parts[1].parse();',
          '    first + second',
          '}',
        } },
      },
      expected_keystrokes = {
        {'/'},
        {'.'},
        {'u'}, {'n'}, {'w'}, {'r'}, {'a'}, {'p'},
        {'shift','9'}, {'shift','0'},
        {'enter'},
        {'d'}, {'g'}, {'n'},
        {'.'},
      },
      filetype = 'rust',
    },
    -- 6. dgn + . — drop a prefix
    {
      instruction = 'Remove the `user_` prefix from all four occurrences. Search `/user_` + Enter, '
        .. 'then `dgn` to delete the first match, and `.` three times for the rest.',
      initial_content = C.sql_tbl,
      initial_cursor = { 1, 0 },
      par = 13,
      hints = {
        '`dgn` deletes the next search match — it is dot-repeatable.',
        'After `dgn`, press `.` three more times to remove the remaining `user_` prefixes.',
        'Optimal: `/user_<CR>dgn...` (13 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'SELECT id, name, email',
          'FROM users',
          'WHERE id > 10',
          'ORDER BY name;',
        } },
      },
      expected_keystrokes = {
        {'/'},
        {'u'}, {'s'}, {'e'}, {'r'},
        {'shift','-'},
        {'enter'},
        {'d'}, {'g'}, {'n'},
        {'.'}, {'.'}, {'.'},
      },
      filetype = 'sql',
    },
    -- 7. cgn — change class name in HTML
    {
      instruction = 'Change `btn-sm` to `btn-lg` on all three lines. Search `/btn-sm` + Enter, '
        .. 'then `cgnbtn-lg<Esc>` and `..` for the other two.',
      initial_content = C.html_class,
      initial_cursor = { 1, 0 },
      par = 19,
      hints = {
        '`cgn` changes the next match; type the replacement and Esc.',
        'Then `.` twice to repeat on the remaining two occurrences.',
        'Optimal: `/btn-sm<CR>cgnbtn-lg<Esc>..` (19 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '<div class="btn-lg">Save</div>',
          '<div class="btn-lg">Cancel</div>',
          '<div class="btn-lg">Delete</div>',
        } },
      },
      expected_keystrokes = {
        {'/'},
        {'b'}, {'t'}, {'n'},
        {'-'},
        {'s'}, {'m'},
        {'enter'},
        {'c'}, {'g'}, {'n'},
        {'b'}, {'t'}, {'n'},
        {'-'},
        {'l'}, {'g'},
        {'escape'},
        {'.'}, {'.'},
      },
      filetype = 'html',
    },
    -- 8. dgn + n — skip a match
    {
      instruction = 'Keep the first TODO, but delete the "TODO " prefix from lines 2 and 3. '
        .. 'Search `/TODO ` + Enter, press `n` to skip the first match, then `dgn` + `.` for the rest.',
      initial_content = C.c_todo,
      initial_cursor = { 1, 0 },
      par = 12,
      hints = {
        '`n` advances to the next match without doing anything — this lets you keep the first match.',
        'After `n`, `dgn` deletes the current (second) match; `.` repeats on the third.',
        'Optimal: `/TODO <CR>ndgn.` (12 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- TODO fix login',
          '-- remove debug',
          '-- add tests',
        } },
      },
      expected_keystrokes = {
        {'/'},
        {'shift','t'}, {'shift','o'}, {'shift','d'}, {'shift','o'},
        {'space'},
        {'enter'},
        {'n'},
        {'d'}, {'g'}, {'n'},
        {'.'},
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { 'gn', 'gN', 'cgn', 'dgn' },
  xp_base = 120,

  summary = {
    text = 'The `gn` motion bridges search and editing. Instead of `:s///g` for bulk replacement, '
      .. '`cgn` + `.` gives you interactive control: change one, press `.` to repeat, press `n` to '
      .. 'skip. It is the Vim way of search-and-replace — composable, repeatable, and precise.',
    key_takeaways = {
      '`gn` selects the next search match; `cgn` changes it, `dgn` deletes it',
      'Press `.` to repeat the change on the next match, `n` to skip one',
      '`cgn` + `.` is often faster and safer than `:%s` for targeted renames',
    },
    next_lesson = '3.11',
  },
}
