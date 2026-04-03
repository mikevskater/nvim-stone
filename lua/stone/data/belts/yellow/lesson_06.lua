-- stone/data/belts/yellow/lesson_06.lua
-- Lesson 2.6: The Dot Command — .

return {
  id = '2.6',
  belt = 2,
  lesson = 6,
  title = 'The Dot Command',
  belt_name = 'yellow',
  estimated_minutes = 4,
  concepts = { 'dot-repeat', 'dot-command' },

  intro = {
    text = 'The dot command (`.`) is the single most powerful key in Vim. '
      .. 'It repeats your last change — whatever you did between entering and leaving Insert mode, '
      .. 'or any Normal-mode command that modifies text. The trick is to structure your edits so '
      .. 'that `.` does exactly what you need next. Master this and your editing speed doubles.',
    key_takeaways = {
      '`.` repeats the last change',
      'A "change" is anything from entering Insert mode to leaving it, or a single Normal-mode edit',
      'Structure edits to be dot-repeatable for maximum efficiency',
    },
  },

  exercises = {
    {
      instruction = 'The function uses `var` but should use `let`. Your cursor is on line 1. '
        .. 'Use `cw` to change the first `var` to `let`, then move to line 2 and press `.` to repeat, '
        .. 'then line 3 and `.` again.',
      initial_content = {
        'var name = "Alice";',
        'var age = 30;',
        'var active = true;',
      },
      initial_cursor = { 1, 0 },
      par = 10,
      hints = {
        'Type `cw` to delete "var" and enter Insert mode, then type `let` and press Escape.',
        'Move down with `j` and press `0` to go to start, then `.` to repeat the change.',
        'Optimal: `cwlet<Esc>j0.j0.`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'let name = "Alice";',
          'let age = 30;',
          'let active = true;',
        } },
      },
      filetype = 'javascript',
    },
    {
      instruction = 'Each line is missing a semicolon at the end. Use `A;` to append a semicolon to line 1, '
        .. 'then `j.` to repeat on each subsequent line.',
      initial_content = {
        'const host = "localhost"',
        'const port = 3000',
        'const debug = false',
        'const timeout = 5000',
      },
      initial_cursor = { 1, 0 },
      par = 9,
      hints = {
        '`A` moves to end of line and enters Insert mode. Type `;` then Escape.',
        'Press `j` to move down, then `.` to repeat the append.',
        'Optimal: `A;<Esc>j.j.j.`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'const host = "localhost";',
          'const port = 3000;',
          'const debug = false;',
          'const timeout = 5000;',
        } },
      },
      filetype = 'javascript',
    },
    {
      instruction = 'Delete the three comment lines (lines 2, 4, and 6) using `dd`, then navigate to each '
        .. 'remaining comment line and press `.` to repeat the deletion.',
      initial_content = {
        'function setup(config)',
        '  -- TODO: remove this debug line',
        '  local name = config.name',
        '  -- TODO: remove this debug line',
        '  local level = config.level',
        '  -- TODO: remove this debug line',
        '  return { name = name, level = level }',
        'end',
      },
      initial_cursor = { 2, 0 },
      par = 5,
      hints = {
        'Press `dd` to delete line 2. The old line 4 is now line 3.',
        'Move down with `j` to reach the next comment, then `.` to delete it.',
        'Optimal: `ddj.j.`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'function setup(config)',
          '  local name = config.name',
          '  local level = config.level',
          '  return { name = name, level = level }',
          'end',
        } },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Each parameter needs a type annotation. Use `ea: string` on the first parameter '
        .. 'to append ": string" after the word, then move to the next parameter and use `.` to repeat.',
      initial_content = {
        'function greet(name, title, greeting)',
        '  return greeting .. " " .. title .. " " .. name',
        'end',
      },
      initial_cursor = { 1, 15 },
      par = 14,
      hints = {
        '`e` moves to end of word "name", then `a` enters Insert mode after it. Type `: string` and Escape.',
        'Use `w` or `W` to move to "title", then `.` to repeat the append.',
        'Optimal: `ea: string<Esc>Ww.Ww.`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'function greet(name: string, title: string, greeting: string)',
          '  return greeting .. " " .. title .. " " .. name',
          'end',
        } },
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { '.' },
  xp_base = 100,

  summary = {
    text = 'The dot command repeats your last change with a single keystroke. '
      .. 'The key insight is to craft your initial edit so that `.` does the right thing. '
      .. 'Use `cw`, `A`, `dd`, and other composable commands — then repeat with `.`.',
    key_takeaways = {
      '`.` repeats the last change — structure edits to exploit this',
      'Combine with motions like `j`, `n`, or `w` to move-then-repeat',
    },
    next_lesson = '2.7',
  },
}
