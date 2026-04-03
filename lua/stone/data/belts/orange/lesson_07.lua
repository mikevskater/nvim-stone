-- stone/data/belts/orange/lesson_07.lua
-- Lesson 3.7: Visual Mode: Line — V + motions + operators

return {
  id = '3.7',
  belt = 3,
  lesson = 7,
  title = 'Visual Mode: Line',
  belt_name = 'orange',
  estimated_minutes = 4,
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
    {
      instruction = 'Delete lines 3 and 4 (the debug logging statements). '
        .. 'Use `V` to select line 3, `j` to extend to line 4, then `d` to delete both.',
      initial_content = {
        'function processOrder(order) {',
        '  const total = calculateTotal(order.items);',
        '  console.log("DEBUG: order =", order);',
        '  console.log("DEBUG: total =", total);',
        '  return { ...order, total, status: "processed" };',
        '}',
      },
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
      filetype = 'javascript',
    },
    {
      instruction = 'The two lines inside the `if` block (lines 2-3) need to be indented one more level. '
        .. 'Use `V` to select line 2, `j` to extend to line 3, then `>` to indent them.',
      initial_content = {
        'if user.is_admin:',
        'grant_access(user)',
        'log_admin_login(user)',
        'else:',
        '    show_login_form()',
      },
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
      filetype = 'python',
    },
    {
      instruction = 'Lines 2 through 5 are badly indented. Select all four lines with `V` + `3j`, '
        .. 'then press `=` to auto-indent the block.',
      initial_content = {
        'local function render(items)',
        'for i, item in ipairs(items) do',
        '          if item.visible then',
        '  print(item.name)',
        'end',
        '  end',
        'end',
      },
      initial_cursor = { 2, 0 },
      par = 4,
      hints = {
        'Press `V` to select line 2, then `3j` to extend through line 5.',
        'Press `=` to auto-indent all selected lines.',
        'Optimal: `V3j=` (4 keystrokes: V, 3, j, =)',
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
      filetype = 'lua',
    },
    {
      instruction = 'Join lines 2, 3, and 4 into a single line. The SQL query was split awkwardly. '
        .. 'Select all three lines with `V` + `jj`, then press `J` to join them.',
      initial_content = {
        '-- Build the query',
        'local query = "SELECT id, name"',
        '  .. " FROM users"',
        '  .. " WHERE active = true"',
        'db:execute(query)',
      },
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
      filetype = 'lua',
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
