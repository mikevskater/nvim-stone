-- stone/data/belts/white/lesson_05.lua
-- Lesson 1.5: Deleting Things — x X dd D

return {
  id = '1.5',
  belt = 1,
  lesson = 5,
  title = 'Deleting Things',
  belt_name = 'white',
  estimated_minutes = 3,
  concepts = { 'delete-char', 'delete-line', 'delete-to-eol' },

  intro = {
    text = 'Vim gives you several ways to delete text without leaving Normal mode. '
      .. '`x` deletes the character under the cursor, `X` deletes the character before it. '
      .. '`dd` deletes the entire current line, and `D` deletes from the cursor to the end of the line. '
      .. 'Deleted text is saved in a register — you can paste it later with `p`.',
    key_takeaways = {
      '`x` deletes character under cursor',
      '`X` deletes character before cursor',
      '`dd` deletes the whole line',
      '`D` deletes from cursor to end of line',
    },
  },

  exercises = {
    {
      instruction = 'The word "heello" has an extra "e". Place your cursor on the extra letter and use `x` to delete it. Your cursor starts on column 0.',
      initial_content = { 'heello world' },
      initial_cursor = { 1, 0 },
      par = 2,
      hints = {
        'Move right with `l` to reach the extra "e" at column 1.',
        'Press `x` to delete the character under the cursor.',
        'Optimal: `lx`',
      },
      validation = {
        { type = 'buffer_match', expected = { 'hello world' } },
      },
      filetype = 'text',
    },
    {
      instruction = 'Delete the entire third line (the debug statement) using `dd`.',
      initial_content = {
        'function validate(input)',
        '  if input == nil then',
        '  print("DEBUG: input is nil")',
        '    return false',
        '  end',
        '  return true',
        'end',
      },
      initial_cursor = { 3, 0 },
      par = 2,
      hints = {
        'Make sure your cursor is on line 3.',
        'Press `dd` to delete the entire line.',
        'Optimal: `dd`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'function validate(input)',
          '  if input == nil then',
          '    return false',
          '  end',
          '  return true',
          'end',
        } },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Delete everything after "name:" on line 1 using `D`. Your cursor is on the space before "John".',
      initial_content = {
        'name: John Doe (REDACTED)',
        'email: john@example.com',
      },
      initial_cursor = { 1, 5 },
      par = 1,
      hints = {
        'Press `D` to delete from the cursor to end of line.',
        'Everything from the cursor position onward will be removed.',
        'Optimal: `D`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'name:',
          'email: john@example.com',
        } },
      },
      filetype = 'text',
    },
  },

  keys_introduced = { 'x', 'X', 'dd', 'D' },
  xp_base = 100,

  summary = {
    text = 'You can now delete individual characters, whole lines, and everything to the end of a line — all without leaving Normal mode. '
      .. 'Remember that deleted text is saved and can be pasted with `p`.',
    key_takeaways = {
      '`x` = delete char, `dd` = delete line, `D` = delete to end',
      'Deleted text goes into a register for later pasting',
    },
    next_lesson = '1.6',
  },
}
