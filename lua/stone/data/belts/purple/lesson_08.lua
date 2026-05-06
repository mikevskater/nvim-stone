-- stone/data/belts/purple/lesson_08.lua
-- Lesson 6.8: Pasting with Precision — p P gp gP ]p [p

return {
  id = '6.8',
  belt = 6,
  lesson = 8,
  title = 'Pasting with Precision',
  belt_name = 'purple',
  estimated_minutes = 6,
  concepts = { 'put-after', 'put-before', 'put-cursor-after', 'put-adjusted-indent' },

  intro = {
    text = 'You know `p` and `P`, but Vim has more paste variants. `gp` and `gP` paste and '
      .. 'leave the cursor after the pasted text (instead of on it), which is perfect when '
      .. 'pasting multiple times in sequence. `]p` and `[p` paste with automatic indent '
      .. 'adjustment — the pasted text matches the indentation of the current line. This is '
      .. 'invaluable when moving code between different nesting levels, saving you from '
      .. 'manually re-indenting after every paste.',
    key_takeaways = {
      '`p` pastes after cursor/line, `P` pastes before — cursor stays on pasted text',
      '`gp` pastes after and moves cursor past the pasted text',
      '`gP` pastes before and moves cursor past the pasted text',
      '`]p` pastes after with adjusted indent, `[p` pastes before with adjusted indent',
    },
    demo = {
      description = 'Watch how ]p automatically adjusts indentation when pasting.',
      keystrokes = { 'y', 'y', 'j', 'j', ']', 'p' },
      initial_content = {
        'local x = 1',
        'function process()',
        '  if true then',
        '    -- paste here',
        '  end',
        'end',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'Yank line 1 with `yy`. Use `gp` to paste it below — notice your cursor '
        .. 'ends up on the line after the paste. Now paste again with `p` (regular). With `gp`, '
        .. 'sequential pastes stack naturally.',
      initial_content = {
        'log("event")',
        '',
        '-- end',
      },
      initial_cursor = { 1, 0 },
      par = 5,
      hints = {
        '`gp` pastes below and moves cursor to the line after the pasted text.',
        '`yy` then `gp` then `p` — the first paste puts cursor on the blank line, second paste goes there.',
        'Optimal: `yy` `gp` `p` (5 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'log("event")',
          'log("event")',
          'log("event")',
          '',
          '-- end',
        } },
      },
      expected_keystrokes = {
        {'y'}, {'y'},
        {'g'}, {'p'},
        {'p'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Yank line 1 (no indentation) with `yy`. Move to line 4 (inside the `if` block, '
        .. 'indented with 4 spaces). Paste with `]p` to automatically match the indentation.',
      initial_content = {
        'validate(input)',
        'function check(input)',
        '  if input then',
        '    process(input)',
        '  end',
        'end',
      },
      initial_cursor = { 1, 0 },
      par = 6,
      hints = {
        '`]p` pastes the line and adjusts its indent to match the current line.',
        '`yy` then `3j` to line 4, then `]p` pastes with correct 4-space indent.',
        'Optimal: `yy` `3j` `]p` (6 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'validate(input)',
          'function check(input)',
          '  if input then',
          '    process(input)',
          '    validate(input)',
          '  end',
          'end',
        } },
      },
      expected_keystrokes = {
        {'y'}, {'y'},
        {'3'}, {'j'},
        {']'}, {'p'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Yank the indented line 3 (`    return true`) with `yy`. Move to line 6 '
        .. 'and paste with `[p` — the indent should adjust to match line 6 (2-space indent).',
      initial_content = {
        'function deep()',
        '  if x then',
        '    return true',
        '  end',
        'end',
        '  -- place return here',
      },
      initial_cursor = { 3, 0 },
      par = 6,
      hints = {
        '`[p` pastes above the current line with adjusted indent.',
        '`yy` on line 3, then `3j` to line 6, `[p` adjusts the 4-space indent to 2-space.',
        'Optimal: `yy` `3j` `[p` (6 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'function deep()',
          '  if x then',
          '    return true',
          '  end',
          'end',
          '  return true',
          '  -- place return here',
        } },
      },
      expected_keystrokes = {
        {'y'}, {'y'},
        {'3'}, {'j'},
        {'['}, {'p'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Yank line 2 with `yy`. Go to line 5 and paste it three times below using '
        .. '`gp` each time. The `gp` command leaves the cursor ready for the next paste, so '
        .. 'three `gp` presses stack three copies.',
      initial_content = {
        '-- repeat section',
        'item = process()',
        '',
        '-- output:',
        '-- start',
        '-- end',
      },
      initial_cursor = { 2, 0 },
      par = 8,
      hints = {
        '`gp` pastes and advances the cursor, so repeating `gp` stacks lines in order.',
        '`yy` `3j` `gp` `gp` `gp` (8 keystrokes: y,y,3,j,g,p,g,p,g,p — 10). Or use `3gp`.',
        'Optimal: `yy` `3j` `3gp` (6 keystrokes: y,y,3,j,3,g,p — 7).',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- repeat section',
          'item = process()',
          '',
          '-- output:',
          '-- start',
          'item = process()',
          'item = process()',
          'item = process()',
          '-- end',
        } },
      },
      expected_keystrokes = {
        {'y'}, {'y'},
        {'3'}, {'j'},
        {'g'}, {'p'},
        {'g'}, {'p'},
        {'g'}, {'p'},
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { 'gp', 'gP', ']p', '[p' },
  xp_base = 120,

  summary = {
    text = 'Precision pasting gives you control over where pasted text lands and how it looks. '
      .. '`gp`/`gP` are ideal for sequential pastes because the cursor advances past the '
      .. 'pasted text. `]p`/`[p` handle indent adjustment automatically, saving you from '
      .. 'tedious re-indentation when moving code between nesting levels.',
    key_takeaways = {
      '`gp` / `gP` paste and advance cursor — great for multiple sequential pastes',
      '`]p` / `[p` paste with indent adjusted to match the current line',
      'Choose the right paste variant to save keystrokes on follow-up formatting',
    },
    next_lesson = '6.9',
  },
}
