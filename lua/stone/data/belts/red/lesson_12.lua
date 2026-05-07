-- stone/data/belts/red/lesson_12.lua
-- Lesson 7.12: Real Scenario: Side-by-Side Compare — compare two implementations using vertical splits

return {
  id = '7.12',
  belt = 7,
  lesson = 12,
  title = 'Real Scenario: Side-by-Side Compare',
  belt_name = 'red',
  estimated_minutes = 8,
  concepts = { 'side-by-side-compare', 'implementation-merge', 'diff-resolution', 'code-alignment' },

  intro = {
    text = 'Comparing two implementations side by side is a daily task: reviewing a refactor against the '
      .. 'original, choosing between two approaches, or merging the best parts of competing solutions. '
      .. 'In a real workflow you would use `:vsplit` to view both files and `:diffthis` to highlight '
      .. 'differences. In this lesson you will practice the editing patterns that accompany comparison: '
      .. 'making two code blocks match, resolving differences between implementations, and merging the '
      .. 'stronger parts of each version into a final result. These are the same edits you make after '
      .. 'visually spotting differences in a side-by-side view.',
    key_takeaways = {
      '`:vsplit` opens a vertical split for side-by-side viewing',
      '`:diffthis` highlights differences between two buffers',
      'Comparison work involves aligning, merging, and resolving differences',
      'Pick the best parts of each implementation rather than choosing one wholesale',
    },
    demo = {
      description = 'Watch two function signatures being aligned to match each other.',
      keystrokes = { 'c', 'i', 'w', 'r', 'e', 's', 'u', 'l', 't', '<Esc>' },
      initial_content = {
        '-- Version A:',
        'function parse(input)',
        '-- Version B:',
        'function parse(data)',
      },
      initial_cursor = { 4, 15 },
    },
  },

  exercises = {
    {
      instruction = 'Make Version B match Version A. Change `data` to `input` on lines 6 and 7, '
        .. 'and `output` to `result` on lines 7 and 8 (4 changes total).',
      initial_content = {
        '-- Version A (original):',
        'function transform(input)',
        '  local result = process(input)',
        '  return result',
        '-- Version B (refactored):',
        'function transform(data)',
        '  local output = process(data)',
        '  return output',
      },
      initial_cursor = { 6, 0 },
      par = 40,
      hints = {
        'Four word changes total: `data`->`input` twice, `output`->`result` twice.',
        'Use `/data<cr>` to find the first `data`, `ciw` to change it. Then `n` to find next.',
        'After fixing both `data`, use `/output<cr>` to find and fix both `output` with `ciw`.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- Version A (original):',
          'function transform(input)',
          '  local result = process(input)',
          '  return result',
          '-- Version B (refactored):',
          'function transform(input)',
          '  local result = process(input)',
          '  return result',
        } },
      },
      expected_keystrokes = {
        {'/'}, {'d'}, {'a'}, {'t'}, {'a'}, {'enter'},
        {'c'}, {'i'}, {'w'},
        {'i'}, {'n'}, {'p'}, {'u'}, {'t'},
        {'escape'},
        {'n'},
        {'c'}, {'i'}, {'w'},
        {'i'}, {'n'}, {'p'}, {'u'}, {'t'},
        {'escape'},
        {'/'}, {'o'}, {'u'}, {'t'}, {'p'}, {'u'}, {'t'}, {'enter'},
        {'c'}, {'i'}, {'w'},
        {'r'}, {'e'}, {'s'}, {'u'}, {'l'}, {'t'},
        {'escape'},
        {'n'},
        {'c'}, {'i'}, {'w'},
        {'r'}, {'e'}, {'s'}, {'u'}, {'l'}, {'t'},
        {'escape'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Merge the best parts of two implementations. Version A has better error handling '
        .. '(line 3) but Version B has a better return value (line 8). Delete line 3 from Version B '
        .. '(the weaker error handling) and delete line 4 from Version A (the weaker return). '
        .. 'The remaining lines show the best of both.',
      initial_content = {
        '-- Version A:',
        'function connect(host, port)',
        '  if not host then error("host required") end',
        '  return socket.connect(host, port)',
        '',
        '-- Version B:',
        'function connect(host, port)',
        '  if not host then return nil end',
        '  return socket.connect(host, port), nil',
      },
      initial_cursor = { 4, 0 },
      par = 6,
      hints = {
        'Delete line 4 from Version A and line 8 from Version B.',
        'With cursor on line 4: `dd` removes it. Then navigate to what is now line 7 and `dd` again.',
        'Optimal: `dd` `3j` `dd` (6 keystrokes — after first dd, the target line shifts up by 1)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- Version A:',
          'function connect(host, port)',
          '  if not host then error("host required") end',
          '',
          '-- Version B:',
          'function connect(host, port)',
          '  return socket.connect(host, port), nil',
        } },
      },
      expected_keystrokes = {
        {'d'}, {'d'},
        {'3'}, {'j'},
        {'d'}, {'d'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'These two config tables should be identical but have three differences. '
        .. 'Fix Version B (lines 7-10) to match Version A: change `false` to `true` on the '
        .. 'debug line, `4` to `8` on the workers line, and `3000` to `5000` on the timeout line.',
      initial_content = {
        '-- Version A (production):',
        'local config_a = {',
        '  debug = true,',
        '  workers = 8,',
        '  timeout = 5000,',
        '}',
        '-- Version B (staging):',
        'local config_b = {',
        '  debug = false,',
        '  workers = 4,',
        '  timeout = 3000,',
        '}',
      },
      initial_cursor = { 9, 0 },
      par = 20,
      hints = {
        'Three values need changing on lines 9, 10, and 11.',
        'On line 9: change `false` to `true`. On line 10: change `4` to `8`. On line 11: change `3` to `5`.',
        'Line 9: `ff` `ciw` `true` `<Esc>`. Line 10: `j` `f4` `r8`. Line 11: `j` `f3` `r5` (20 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- Version A (production):',
          'local config_a = {',
          '  debug = true,',
          '  workers = 8,',
          '  timeout = 5000,',
          '}',
          '-- Version B (staging):',
          'local config_b = {',
          '  debug = true,',
          '  workers = 8,',
          '  timeout = 5000,',
          '}',
        } },
      },
      expected_keystrokes = {
        {'f'}, {'f'},
        {'c'}, {'i'}, {'w'},
        {'t'}, {'r'}, {'u'}, {'e'},
        {'escape'},
        {'j'},
        {'f'}, {'4'},
        {'r'}, {'8'},
        {'j'},
        {'f'}, {'3'},
        {'r'}, {'5'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Create a merged version from two implementations. Copy lines 3-4 (the function body '
        .. 'from Version A) and paste them to replace the placeholder comment on line 9.',
      initial_content = {
        '-- Version A:',
        'local function validate(input)',
        '  if type(input) ~= "string" then return false end',
        '  return #input > 0 and #input < 256',
        'end',
        '',
        '-- Merged Version:',
        'local function validate(input)',
        '  -- placeholder',
        'end',
      },
      initial_cursor = { 3, 0 },
      par = 8,
      hints = {
        'Yank the two body lines (3-4), then paste them over the placeholder.',
        '`2yy` on line 3 yanks two lines. Navigate to line 9, `V` `p` replaces it.',
        'Optimal: `2yy` `6j` `Vp` (8 keystrokes — visual line paste replaces the selected line)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- Version A:',
          'local function validate(input)',
          '  if type(input) ~= "string" then return false end',
          '  return #input > 0 and #input < 256',
          'end',
          '',
          '-- Merged Version:',
          'local function validate(input)',
          '  if type(input) ~= "string" then return false end',
          '  return #input > 0 and #input < 256',
          'end',
        } },
      },
      expected_keystrokes = {
        {'2'}, {'y'}, {'y'},
        {'6'}, {'j'},
        {'shift', 'v'},
        {'p'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'This merged result has a conflict marker left over from a comparison. '
        .. 'Delete the three conflict marker lines (`<<<<<<< A`, `=======`, `>>>>>>> B`) on '
        .. 'lines 2, 4, and 6, keeping only the two code lines.',
      initial_content = {
        'local function get_name(user)',
        '<<<<<<< A',
        '  return user.display_name or user.login',
        '=======',
        '  return user.name or "anonymous"',
        '>>>>>>> B',
        'end',
      },
      initial_cursor = { 2, 0 },
      par = 8,
      hints = {
        'Delete the three marker lines: lines 2, 4, and 6.',
        'On line 2: `dd`. The `=======` is now on line 3: `j` `dd`. The `>>>>>>>` is now on line 4: `j` `dd`.',
        'Optimal: `dd` `j` `dd` `j` `dd` (8 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local function get_name(user)',
          '  return user.display_name or user.login',
          '  return user.name or "anonymous"',
          'end',
        } },
      },
      expected_keystrokes = {
        {'d'}, {'d'},
        {'j'},
        {'d'}, {'d'},
        {'j'},
        {'d'}, {'d'},
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { ':vsplit', ':diffthis' },
  xp_base = 150,

  summary = {
    text = 'Side-by-side comparison is fundamental to code quality work: reviewing refactors, resolving '
      .. 'merge conflicts, choosing between implementations, and aligning configurations. In real use '
      .. 'you open a vertical split with `:vsplit`, enable diff highlighting with `:diffthis`, and then '
      .. 'apply the editing patterns you practiced here — matching variable names, merging the best parts '
      .. 'of each version, fixing value differences, and cleaning up conflict markers. These skills tie '
      .. 'together everything from the Red Belt: buffers, windows, tabs, and navigation.',
    key_takeaways = {
      'Use `:vsplit` + `:diffthis` to visually compare two buffers side by side',
      'Align implementations by changing variable names and values to match',
      'Merge the strongest parts of each version rather than choosing one entirely',
      'Clean up conflict markers by deleting the `<<<<<<<`, `=======`, `>>>>>>>` lines',
    },
    next_lesson = '8.1',
  },
}
