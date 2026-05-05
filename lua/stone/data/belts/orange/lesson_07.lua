-- stone/data/belts/orange/lesson_07.lua
-- Lesson 3.7: Visual Mode: Line — V + motions + operators

local C = {
  js_order = {
    'function processOrder(order) {',
    '  const total = calculateTotal(order.items);',
    '  console.log("DEBUG: order =", order);',
    '  console.log("DEBUG: total =", total);',
    '  return { ...order, total, status: "processed" };',
    '}',
  },
  py_admin = {
    'if user.is_admin:',
    'grant_access(user)',
    'log_admin_login(user)',
    'else:',
    '    show_login_form()',
  },
  lua_render = {
    'local function render(items)',
    'for i, item in ipairs(items) do',
    '          if item.visible then',
    '  print(item.name)',
    'end',
    '  end',
    'end',
  },
  lua_sql = {
    '-- Build the query',
    'local query = "SELECT id, name"',
    '  .. " FROM users"',
    '  .. " WHERE active = true"',
    'db:execute(query)',
  },
  md_list = {
    '# Shopping',
    '- milk',
    '- eggs',
    '- bread',
    '- apples',
    '- cheese',
  },
  yaml_overindented = {
    'server:',
    '    host: localhost',
    '    port: 8080',
    '    timeout: 30',
    '    retries: 3',
  },
  py_dup = {
    'def duplicate_block():',
    '    x = 1',
    '    y = 2',
    '    z = 3',
    '    return x + y + z',
  },
}

return {
  id = '3.7',
  belt = 3,
  lesson = 7,
  title = 'Visual Mode: Line',
  belt_name = 'orange',
  estimated_minutes = 5,
  concepts = { 'visual-line', 'linewise-operations' },

  intro = {
    text = 'Line-wise Visual mode selects entire lines at a time. Press `V` (capital) to enter it, '
      .. 'then move up or down to extend the selection. This is perfect for deleting, yanking, '
      .. 'indenting, or joining multiple lines. Common operators in line-wise Visual mode include '
      .. '`d` (delete lines), `y` (yank lines), `>` (indent), `<` (dedent), `=` (auto-indent), '
      .. 'and `J` (join selected lines into one).',
    key_takeaways = {
      '`V` enters line-wise Visual mode — selects whole lines',
      'Extend with `j` / `k` to include more lines',
      '`d` deletes, `>` indents, `=` auto-indents, `J` joins selected lines',
    },
  },

  exercises = {
    -- 1. Vjd — select two lines and delete
    {
      instruction = 'Delete lines 3 and 4 (the debug logging statements). '
        .. 'Use `V` to select line 3, `j` to extend to line 4, then `d` to delete both.',
      initial_content = C.js_order,
      initial_cursor = { 3, 0 },
      par = 3,
      hints = {
        'Press `V` to select the entire current line (line 3).',
        'Press `j` to extend the selection down to include line 4.',
        'Optimal: `Vjd` (3 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'function processOrder(order) {',
          '  const total = calculateTotal(order.items);',
          '  return { ...order, total, status: "processed" };',
          '}',
        } },
      },
      expected_keystrokes = {
        {'shift','v'}, {'j'}, {'d'},
      },
      filetype = 'javascript',
    },
    -- 2. V2jd — delete three lines
    {
      instruction = 'Delete the three middle items (lines 3-5) from the shopping list. '
        .. 'Use `V` on line 3, `2j` to extend to line 5, then `d`.',
      initial_content = C.md_list,
      initial_cursor = { 3, 0 },
      par = 4,
      hints = {
        '`V` starts line selection. `2j` extends down two more lines.',
        '`d` removes all selected lines.',
        'Optimal: `V2jd` (4 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '# Shopping',
          '- milk',
          '- cheese',
        } },
      },
      expected_keystrokes = {
        {'shift','v'}, {'2'}, {'j'}, {'d'},
      },
      filetype = 'markdown',
    },
    -- 3. Vj> — indent two lines
    {
      instruction = 'The two lines inside the `if` block (lines 2-3) need to be indented one more level. '
        .. 'Use `V` to select line 2, `j` to extend to line 3, then `>` to indent them.',
      initial_content = C.py_admin,
      initial_cursor = { 2, 0 },
      par = 3,
      hints = {
        'Press `V` to start line selection on line 2.',
        'Press `j` to include line 3 in the selection.',
        'Optimal: `Vj>` (3 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'if user.is_admin:',
          '    grant_access(user)',
          '    log_admin_login(user)',
          'else:',
          '    show_login_form()',
        } },
      },
      expected_keystrokes = {
        {'shift','v'}, {'j'}, {'shift','.'},
      },
      filetype = 'python',
    },
    -- 4. V3j< — dedent four lines
    {
      instruction = 'The YAML keys on lines 2-5 are over-indented. Dedent them one level. '
        .. 'Use `V` on line 2, `3j` to extend through line 5, then `<` to dedent.',
      initial_content = C.yaml_overindented,
      initial_cursor = { 2, 0 },
      par = 4,
      hints = {
        '`<` is the dedent operator. On a visual line selection, it pulls each line back one shiftwidth.',
        '`V3j` selects four lines; `<` dedents them once.',
        'Optimal: `V3j<` (4 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'server:',
          '  host: localhost',
          '  port: 8080',
          '  timeout: 30',
          '  retries: 3',
        } },
      },
      expected_keystrokes = {
        {'shift','v'}, {'3'}, {'j'}, {'shift',','},
      },
      filetype = 'yaml',
    },
    -- 5. V3j= — auto-indent a block
    {
      instruction = 'Lines 2 through 5 are badly indented. Select all four lines with `V` + `3j`, '
        .. 'then press `=` to auto-indent the block.',
      initial_content = C.lua_render,
      initial_cursor = { 2, 0 },
      par = 4,
      hints = {
        'Press `V` to select line 2, then `3j` to extend through line 5.',
        'Press `=` to auto-indent all selected lines.',
        'Optimal: `V3j=` (4 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local function render(items)',
          '  for i, item in ipairs(items) do',
          '    if item.visible then',
          '      print(item.name)',
          '    end',
          '  end',
          'end',
        } },
      },
      expected_keystrokes = {
        {'shift','v'}, {'3'}, {'j'}, {'='},
      },
      filetype = 'lua',
    },
    -- 6. VjjJ — join three lines
    {
      instruction = 'Join lines 2, 3, and 4 into a single line. The SQL query was split awkwardly. '
        .. 'Select all three lines with `V` + `jj`, then press `J` to join them.',
      initial_content = C.lua_sql,
      initial_cursor = { 2, 0 },
      par = 4,
      hints = {
        'Press `V` to select line 2, then `jj` to extend to line 4.',
        'Press `J` to join all selected lines into one.',
        'Optimal: `VjjJ` (4 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- Build the query',
          'local query = "SELECT id, name" .. " FROM users" .. " WHERE active = true"',
          'db:execute(query)',
        } },
      },
      expected_keystrokes = {
        {'shift','v'}, {'j'}, {'j'}, {'shift','j'},
      },
      filetype = 'lua',
    },
    -- 7. V2jy + 2jp — yank block and paste after it
    {
      instruction = 'Duplicate the assignment block (lines 2-4) so it appears twice in a row. '
        .. 'Yank lines 2-4 with `V2jy`, move to the last line of the original block with `2j`, '
        .. 'then press `p` to paste the block below.',
      initial_content = C.py_dup,
      initial_cursor = { 2, 0 },
      par = 7,
      hints = {
        '`V2j` selects lines 2-4, `y` yanks them linewise.',
        'After yank the cursor is back on line 2. Use `2j` to hop to line 4, then `p` to paste below.',
        'Optimal: `V2jy2jp` (7 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'def duplicate_block():',
          '    x = 1',
          '    y = 2',
          '    z = 3',
          '    x = 1',
          '    y = 2',
          '    z = 3',
          '    return x + y + z',
        } },
      },
      expected_keystrokes = {
        {'shift','v'}, {'2'}, {'j'}, {'y'},
        {'2'}, {'j'}, {'p'},
      },
      filetype = 'python',
    },
  },

  keys_introduced = { 'V', 'V + d', 'V + y', 'V + >', 'V + <', 'V + =', 'V + J' },
  xp_base = 100,

  summary = {
    text = 'Line-wise Visual mode is the go-to tool when you need to operate on complete lines. '
      .. 'It is faster and less error-prone than counting lines for operators. Select what you see, '
      .. 'then act on it — delete, indent, auto-format, or join.',
    key_takeaways = {
      '`V` selects whole lines; extend with `j` / `k`',
      '`d` deletes, `>` / `<` shifts indent, `=` auto-indents, `J` joins',
      'Line-wise Visual mode makes multi-line operations safe and visible',
    },
    next_lesson = '3.8',
  },
}
