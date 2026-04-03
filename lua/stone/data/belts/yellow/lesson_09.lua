-- stone/data/belts/yellow/lesson_09.lua
-- Lesson 2.9: Join, Indent & Format — J gJ >> << == gq

return {
  id = '2.9',
  belt = 2,
  lesson = 9,
  title = 'Join, Indent & Format',
  belt_name = 'yellow',
  estimated_minutes = 4,
  concepts = { 'join-lines', 'indent', 'auto-indent', 'format-text' },

  intro = {
    text = 'Vim has built-in commands for joining lines and fixing indentation. '
      .. '`J` joins the current line with the next, inserting a space between them. '
      .. '`>>` indents the current line one level, `<<` dedents it. '
      .. '`==` auto-indents the current line based on context. '
      .. 'These commands keep your code clean without tedious manual spacing.',
    key_takeaways = {
      '`J` joins current line with next (adds space), `gJ` joins without space',
      '`>>` indents, `<<` dedents, `==` auto-indents',
      'All work with counts: `3>>` indents 3 lines',
    },
  },

  exercises = {
    {
      instruction = 'The HTML attribute was split across two lines by mistake. '
        .. 'Use `J` to join line 2 with line 3 so the tag is on one line.',
      initial_content = {
        '<div',
        '  class="container"',
        '  id="main">',
        '  <p>Hello</p>',
        '</div>',
      },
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
      filetype = 'html',
    },
    {
      instruction = 'The `return` statement on line 3 is not indented. Use `>>` to indent it one level.',
      initial_content = {
        'function get_name(user)',
        '  if user ~= nil then',
        'return user.name',
        '  end',
        '  return "anonymous"',
        'end',
      },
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
      filetype = 'lua',
    },
    {
      instruction = 'Line 3 has too much indentation. Use `<<` to dedent it one level.',
      initial_content = {
        'def process(data):',
        '    if data:',
        '            result = transform(data)',
        '        return result',
        '    return None',
      },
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
      filetype = 'python',
    },
    {
      instruction = 'Line 3 is incorrectly indented. Use `==` to auto-indent it based on context.',
      initial_content = {
        'local function validate(input)',
        '  if type(input) == "string" then',
        'return #input > 0',
        '  end',
        '  return false',
        'end',
      },
      initial_cursor = { 3, 0 },
      par = 2,
      hints = {
        'Press `==` to let Vim auto-indent the current line.',
        'Vim uses the surrounding context to determine the correct indent level.',
        'Optimal: `==`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local function validate(input)',
          '  if type(input) == "string" then',
          '    return #input > 0',
          '  end',
          '  return false',
          'end',
        } },
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { 'J', 'gJ', '>>', '<<', '==', 'gq' },
  xp_base = 100,

  summary = {
    text = 'Joining lines, indenting, and auto-formatting are everyday operations that keep code clean. '
      .. '`J` merges lines, `>>` and `<<` adjust indentation manually, and `==` lets Vim figure out '
      .. 'the correct level for you.',
    key_takeaways = {
      '`J` joins lines with a space, `>>` / `<<` shift indent, `==` auto-indents',
      'Use counts for multiple lines: `3J`, `3>>`, `3==`',
    },
    next_lesson = '2.10',
  },
}
