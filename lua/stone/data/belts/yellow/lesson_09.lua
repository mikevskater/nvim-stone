-- stone/data/belts/yellow/lesson_09.lua
-- Lesson 2.9: Join, Indent & Format — J gJ >> << gq

local C = {
  html_split = {
    '<div',
    '  class="container"',
    '  id="main">',
    '  <p>Hello</p>',
    '</div>',
  },
  lua_indent = {
    'function get_name(user)',
    '  if user ~= nil then',
    'return user.name',
    '  end',
    '  return "anonymous"',
    'end',
  },
  py_dedent = {
    'def process(data):',
    '    if data:',
    '            result = transform(data)',
    '        return result',
    '    return None',
  },
  lua_gj = {
    'function build_path(base)',
    '  local sep = "/"',
    '  return base .. sep .. "sub',
    'dir"',
    'end',
  },
  js_split = {
    'const config = {',
    '  timeout:',
    '  5000,',
    '  retries: 3,',
    '}',
  },
  py_flat = {
    'def handler(request):',
    'status = 200',
    'body = process(request)',
    'headers = get_headers()',
    '    return Response(status, headers, body)',
  },
  lua_combo = {
    'local result',
    '=',
    'compute()',
    'log.info(result)',
    'end',
  },
}

return {
  id = '2.9',
  belt = 2,
  lesson = 9,
  title = 'Join, Indent & Format',
  belt_name = 'yellow',
  estimated_minutes = 5,
  concepts = { 'join-lines', 'indent', 'auto-indent', 'format-text' },

  intro = {
    text = 'Vim has built-in commands for joining lines and fixing indentation. '
      .. '`J` joins the current line with the next, inserting a space between them. '
      .. '`gJ` joins without adding a space. '
      .. '`>>` indents the current line one level, `<<` dedents it. '
      .. 'These commands keep your code clean without tedious manual spacing.',
    key_takeaways = {
      '`J` joins current line with next (adds space), `gJ` joins without space',
      '`>>` indents, `<<` dedents',
      'All work with counts: `3>>` indents 3 lines',
    },
  },

  exercises = {
    -- 1. J — join two lines
    {
      instruction = 'The HTML attribute was split across two lines by mistake. '
        .. 'Use `J` to join line 2 with line 3 so the tag is on one line.',
      initial_content = C.html_split,
      initial_cursor = { 2, 0 },
      par = 1,
      hints = {
        'Press `J` to join the current line with the line below it.',
        'Vim inserts a single space between the joined parts.',
        'Optimal: `J`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '<div',
          '  class="container" id="main">',
          '  <p>Hello</p>',
          '</div>',
        } },
      },
      expected_keystrokes = {
        {'shift','j'},
      },
      filetype = 'html',
    },
    -- 2. J — join (reinforce, different context)
    {
      instruction = 'The assignment is split across two lines. Your cursor is on line 2. '
        .. 'Use `J` to join line 2 and line 3 together.',
      initial_content = C.js_split,
      initial_cursor = { 2, 0 },
      par = 1,
      hints = {
        '`J` merges the next line onto the current one with a space.',
        'The result: `  timeout: 5000,` on one line.',
        'Optimal: `J`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'const config = {',
          '  timeout: 5000,',
          '  retries: 3,',
          '}',
        } },
      },
      expected_keystrokes = {
        {'shift','j'},
      },
      filetype = 'javascript',
    },
    -- 3. >> — indent
    {
      instruction = 'The `return` statement on line 3 is not indented. Use `>>` to indent it one level.',
      initial_content = C.lua_indent,
      initial_cursor = { 3, 0 },
      par = 2,
      hints = {
        'Press `>>` to shift the current line one indent level to the right.',
        'The line will gain leading whitespace matching your shiftwidth setting.',
        'Optimal: `>>`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'function get_name(user)',
          '  if user ~= nil then',
          '    return user.name',
          '  end',
          '  return "anonymous"',
          'end',
        } },
      },
      expected_keystrokes = {
        {'shift','.'}, {'shift','.'},
      },
      filetype = 'lua',
    },
    -- 4. << — dedent
    {
      instruction = 'Line 3 has too much indentation. Use `<<` to dedent it one level.',
      initial_content = C.py_dedent,
      initial_cursor = { 3, 0 },
      par = 2,
      hints = {
        'Press `<<` to shift the current line one indent level to the left.',
        'This removes one level of leading whitespace.',
        'Optimal: `<<`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'def process(data):',
          '    if data:',
          '        result = transform(data)',
          '        return result',
          '    return None',
        } },
      },
      expected_keystrokes = {
        {'shift',','}, {'shift',','},
      },
      filetype = 'python',
    },
    -- 5. gJ — join without space (KEEP from fix)
    {
      instruction = 'The string on line 3 was accidentally split across two lines. '
        .. 'Use `gJ` to join line 3 with line 4 without adding a space.',
      initial_content = C.lua_gj,
      initial_cursor = { 3, 0 },
      par = 2,
      hints = {
        '`gJ` joins the current line with the next without inserting a space.',
        'Unlike `J` which adds a space, `gJ` glues the lines directly together.',
        'Optimal: `gJ`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'function build_path(base)',
          '  local sep = "/"',
          '  return base .. sep .. "subdir"',
          'end',
        } },
      },
      expected_keystrokes = {
        {'g'}, {'shift','j'},
      },
      filetype = 'lua',
    },
    -- 6. 3>> — indent 3 lines at once
    {
      instruction = 'Lines 2-4 need to be indented one level. Your cursor is on line 2. Use `3>>` to indent all three at once.',
      initial_content = C.py_flat,
      initial_cursor = { 2, 0 },
      par = 3,
      hints = {
        '`3>>` indents the current line and the next 2 lines (3 total).',
        'The count before `>>` specifies how many lines to indent.',
        'Optimal: `3>>`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'def handler(request):',
          '    status = 200',
          '    body = process(request)',
          '    headers = get_headers()',
          '    return Response(status, headers, body)',
        } },
      },
      expected_keystrokes = {
        {'3'}, {'shift','.'}, {'shift','.'},
      },
      filetype = 'python',
    },
    -- 7. J + >> combo with checkpoint
    {
      instruction = 'First, join lines 1-3 into one line using `J` twice (or `J.`). '
        .. 'Then indent line 2 with `>>`.',
      initial_content = C.lua_combo,
      initial_cursor = { 1, 0 },
      par = 5,
      hints = {
        'Press `J` to join line 1 with line 2, then `.` to join with the next line.',
        'Then `j` to move to line 2 (the log line), then `>>` to indent it.',
        'Optimal: `J.j>>`',
      },
      checkpoints = {
        { validation = {
          { type = 'buffer_match', expected = {
            'local result = compute()',
            'log.info(result)',
            'end',
          } },
        } },
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local result = compute()',
          '    log.info(result)',
          'end',
        } },
      },
      expected_keystrokes = {
        {'shift','j'},
        {'.'},
        {'j'},
        {'shift','.'}, {'shift','.'},
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { 'J', 'gJ', '>>', '<<', 'gq' },
  xp_base = 100,

  summary = {
    text = 'Joining lines, indenting, and auto-formatting are everyday operations that keep code clean. '
      .. '`J` merges lines, `>>` and `<<` adjust indentation manually, and `gJ` joins without spaces.',
    key_takeaways = {
      '`J` joins lines with a space, `gJ` without, `>>` / `<<` shift indent',
      'Use counts for multiple lines: `3J`, `3>>`, `3<<`',
    },
    next_lesson = '2.10',
  },
}
