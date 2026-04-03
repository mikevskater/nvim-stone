-- stone/data/belts/orange/lesson_10.lua
-- Lesson 3.10: Search + Visual: gn & gN — search-driven editing

return {
  id = '3.10',
  belt = 3,
  lesson = 10,
  title = 'Search + Visual: gn & gN',
  belt_name = 'orange',
  estimated_minutes = 4,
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
    {
      instruction = 'First search for "error" with `/error` + Enter. Then press `gn` to visually '
        .. 'select the next occurrence. Verify the word is highlighted, then press `d` to delete it.',
      initial_content = {
        'function handleResponse(status) {',
        '  if (status === "error") {',
        '    logMessage("Request returned error");',
        '  }',
        '}',
      },
      initial_cursor = { 1, 0 },
      par = 10,
      hints = {
        'Type `/error` and press Enter to search. The cursor lands on the first match.',
        'Press `gn` to visually select that match, then `d` to delete it.',
        'Optimal: `/error<CR>gnd` (10 keystrokes: /, e, r, r, o, r, Enter, g, n, d)',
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
      filetype = 'javascript',
    },
    {
      instruction = 'Rename the variable `cnt` to `count` using the `cgn` workflow. '
        .. 'Search for `cnt` with `/cnt` + Enter, then type `cgn`, type `count`, press `Esc`, '
        .. 'and press `.` three times to replace the remaining three occurrences.',
      initial_content = {
        'local cnt = 0',
        'for _, item in ipairs(items) do',
        '  if item.active then',
        '    cnt = cnt + 1',
        '  end',
        'end',
        'print("Total: " .. cnt)',
      },
      initial_cursor = { 1, 0 },
      par = 17,
      hints = {
        'Type `/cnt` + Enter to search, then `cgn` to change the first match.',
        'Type `count` then `Esc`. The first `cnt` is now `count`.',
        'Optimal: `/cnt<CR>cgncount<Esc>...` '
          .. '(17 keystrokes: /, c, n, t, Enter, c, g, n, c, o, u, n, t, Esc, ., ., .)',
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
      filetype = 'lua',
    },
    {
      instruction = 'Delete all occurrences of the word "TODO " (with trailing space). '
        .. 'Search with `/TODO ` + Enter, then `dgn` to delete the first match, '
        .. 'and `.` twice more for the remaining two.',
      initial_content = {
        '# Project Setup',
        '- TODO Install dependencies',
        '- Configure database',
        '- TODO Write migration scripts',
        '- Set up CI pipeline',
        '- TODO Add monitoring alerts',
      },
      initial_cursor = { 1, 0 },
      par = 12,
      hints = {
        'Type `/TODO ` (with the trailing space) and press Enter.',
        'Press `dgn` to delete the first "TODO " match, then `.` to repeat.',
        'Optimal: `/TODO <CR>dgn..` (12 keystrokes: /, T, O, D, O, Space, Enter, d, g, n, ., .)',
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
      filetype = 'markdown',
    },
    {
      instruction = 'Rename the function `getData` to `fetchData` across all four occurrences. '
        .. 'Search for `getData` with `/getData` + Enter, use `cgn` to change the first match '
        .. 'to `fetchData`, press `Esc`, then `.` three times.',
      initial_content = {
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
      initial_cursor = { 1, 0 },
      par = 25,
      hints = {
        'Type `/getData` + Enter to find the first match, then `cgn` to change it.',
        'Type `fetchData`, press `Esc`, then press `.` three times for the other occurrences.',
        'Optimal: `/getData<CR>cgnfetchData<Esc>...` '
          .. '(25 keystrokes: /, g,e,t,D,a,t,a, Enter, c,g,n, f,e,t,c,h,D,a,t,a, Esc, .,.,. )',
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
      filetype = 'javascript',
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
