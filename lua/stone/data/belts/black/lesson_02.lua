-- stone/data/belts/black/lesson_02.lua
-- Lesson 10.2: Change List Navigation — g;, g,, :changes

return {
  id = '10.2',
  belt = 10,
  lesson = 2,
  title = 'Change List Navigation',
  belt_name = 'black',
  estimated_minutes = 8,
  concepts = { 'change-list', 'g-semicolon', 'g-comma', 'changes-command' },

  intro = {
    text = 'Neovim tracks every position where you made an edit in the change list. After making '
      .. 'changes in several places, `g;` jumps to the position of the previous (older) change '
      .. 'and `g,` jumps to the next (newer) change. This is invaluable when you have been editing '
      .. 'in multiple spots and need to revisit them. Unlike the jump list, the change list only '
      .. 'records positions where text was actually modified. Use `:changes` to view the full list.',
    key_takeaways = {
      '`g;` jumps to the position of the previous (older) change',
      '`g,` jumps to the position of the next (newer) change',
      '`:changes` displays the full change list',
      'The change list only records positions where text was modified, not just where you jumped',
      'Extremely useful for returning to where you just edited after scrolling away',
    },
    demo = {
      description = 'Watch editing in two places and then jumping back to each edit with g;.',
      keystrokes = { 'i', 'x', '<Esc>', 'G', 'A', 'y', '<Esc>', 'g', ';' },
      initial_content = {
        'const API_URL = "https://api.example.com";',
        'const TIMEOUT = 5000;',
        '',
        'async function fetchData(endpoint) {',
        '  const response = await fetch(API_URL + endpoint);',
        '  return response.json();',
        '}',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'Make two edits: on line 2, change `WARNING` to `ERROR`, then on line 5, '
        .. 'change `False` to `True`. After both edits, press `g;` to jump back to your '
        .. 'previous edit location on line 5, then `g;` again to reach line 2.',
      initial_content = {
        'import logging',
        'LOG_LEVEL = "WARNING"',
        '',
        '# Feature flags',
        'ENABLE_CACHE = False',
        'MAX_RETRIES = 3',
      },
      initial_cursor = { 2, 14 },
      par = 20,
      hints = {
        'On line 2, position on `WARNING` and use `ciw` to change it to `ERROR`.',
        'Move to line 5, position on `False`, and use `ciw` to change it to `True`.',
        'After both edits, press `g;` twice to navigate back through your changes to line 2.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'import logging',
          'LOG_LEVEL = "ERROR"',
          '',
          '# Feature flags',
          'ENABLE_CACHE = True',
          'MAX_RETRIES = 3',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'i'}, {'w'},
        {'shift', 'e'}, {'shift', 'r'}, {'shift', 'r'}, {'shift', 'o'}, {'shift', 'r'},
        {'escape'},
        {'3'}, {'j'},
        {'c'}, {'i'}, {'w'},
        {'shift', 't'}, {'shift', 'r'}, {'shift', 'u'}, {'shift', 'e'},
        {'escape'},
        {'g'}, {';'},
        {'g'}, {';'},
      },
      filetype = 'python',
    },
    {
      instruction = 'Edit three locations: on line 1, change `var` to `const`. On line 3, change '
        .. '`var` to `const`. On line 5, change `var` to `const`. Then use `g;` to navigate back '
        .. 'to each edit position. Your final cursor should be on line 1.',
      initial_content = {
        'var name = "server";',
        '',
        'var port = 8080;',
        '',
        'var host = "localhost";',
        '',
        'console.log(`Starting ${name} on ${host}:${port}`);',
      },
      initial_cursor = { 1, 0 },
      par = 24,
      hints = {
        'Use `cw` on the `var` at line 1, type `const`, press `<Esc>`. Repeat for lines 3 and 5.',
        'After all three edits, press `g;` to jump back through each change position.',
        'You need `g;` three times after the edits: first lands near line 5, then line 3, then line 1.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'const name = "server";',
          '',
          'const port = 8080;',
          '',
          'const host = "localhost";',
          '',
          'console.log(`Starting ${name} on ${host}:${port}`);',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'w'},
        {'c'}, {'o'}, {'n'}, {'s'}, {'t'},
        {'escape'},
        {'j'}, {'j'}, {'0'},
        {'c'}, {'w'},
        {'c'}, {'o'}, {'n'}, {'s'}, {'t'},
        {'escape'},
        {'j'}, {'j'}, {'0'},
        {'c'}, {'w'},
        {'c'}, {'o'}, {'n'}, {'s'}, {'t'},
        {'escape'},
        {'g'}, {';'},
        {'g'}, {';'},
        {'g'}, {';'},
      },
      filetype = 'javascript',
    },
    {
      instruction = 'Use `g,` to move forward in the change list. First, change `TODO` to `DONE` '
        .. 'on line 2. Then change `TODO` to `DONE` on line 4. Use `g;` to go back to line 2, '
        .. 'then `g,` to move forward again to line 4.',
      initial_content = {
        '-- Task tracker',
        '-- [TODO] Implement login',
        '-- [DONE] Setup database',
        '-- [TODO] Write unit tests',
        '-- [DONE] Deploy staging',
      },
      initial_cursor = { 2, 5 },
      par = 22,
      hints = {
        'On line 2, position cursor on `TODO` and use `ciw` to replace with `DONE`.',
        'Move to line 4, replace `TODO` with `DONE` the same way.',
        'Press `g;` to jump back to line 2, then `g,` to go forward to line 4.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- Task tracker',
          '-- [DONE] Implement login',
          '-- [DONE] Setup database',
          '-- [DONE] Write unit tests',
          '-- [DONE] Deploy staging',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'i'}, {'w'},
        {'shift', 'd'}, {'shift', 'o'}, {'shift', 'n'}, {'shift', 'e'},
        {'escape'},
        {'2'}, {'j'},
        {'c'}, {'i'}, {'w'},
        {'shift', 'd'}, {'shift', 'o'}, {'shift', 'n'}, {'shift', 'e'},
        {'escape'},
        {'g'}, {';'},
        {'g'}, {','},
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { 'g;', 'g,', ':changes' },
  xp_base = 120,

  summary = {
    text = 'The change list remembers where you made edits, letting you revisit those exact '
      .. 'positions. `g;` moves backward through your edit history and `g,` moves forward. '
      .. 'This is particularly powerful when you are refactoring code — make changes across '
      .. 'several locations, then quickly revisit each one. Use `:changes` to see the full list.',
    key_takeaways = {
      '`g;` jumps to the previous (older) change position',
      '`g,` jumps to the next (newer) change position',
      '`:changes` shows the full list of change positions',
      'The change list tracks where text was modified, not just cursor movements',
    },
    next_lesson = '10.3',
  },
}
