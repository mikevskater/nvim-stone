-- stone/data/belts/brown/lesson_04.lua
-- Lesson 8.4: Editing a Macro — "ap → edit → "ayy

return {
  id = '8.4',
  belt = 8,
  lesson = 4,
  title = 'Editing a Macro',
  belt_name = 'brown',
  estimated_minutes = 8,
  concepts = { 'macro-edit', 'macro-paste', 'macro-yank-back', 'register-content' },

  intro = {
    text = 'Macros are just text stored in registers. You can paste a macro\'s contents into '
      .. 'a buffer with `"ap`, edit the keystrokes as regular text, then yank the corrected '
      .. 'version back with `"ayy`. This is essential when a macro has a small mistake — you '
      .. 'don\'t have to re-record the whole thing. Control characters like `<Esc>` appear as '
      .. '`^[` and `<CR>` as `^M` when pasted. You can also append to a macro by recording '
      .. 'with an uppercase letter: `qA` appends to register `a` instead of overwriting.',
    key_takeaways = {
      '`"ap` pastes the contents of register `a` as text',
      'Macro keystrokes appear as literal characters (e.g., `^[` for Escape)',
      '`"ayy` yanks a line back into register `a`, ready to replay',
      '`qA` (uppercase) appends to an existing macro instead of replacing it',
      'This edit-in-buffer technique works for fixing typos in long macros',
    },
    demo = {
      description = 'Watch a macro being pasted, edited, and yanked back into a register.',
      keystrokes = { '"', 'a', 'p', 'F', 'x', 'r', 'y', '"', 'a', 'y', 'y' },
      initial_content = {
        '-- Macro editing workspace',
        '',
      },
      initial_cursor = { 2, 0 },
    },
  },

  exercises = {
    {
      instruction = 'Register `a` contains a macro that changes `var` to `let` — but it was '
        .. 'recorded wrong. It currently changes to `lat` instead of `let`. The macro has been '
        .. 'pasted on line 3 for you. Fix `lat` to `let` on that line, then the exercise is complete.',
      initial_content = {
        '-- Original code:',
        'var x = 10',
        'cwlat^[j',
        '-- Fix the macro text on line 3 above',
      },
      initial_cursor = { 3, 3 },
      par = 3,
      hints = {
        'The macro text on line 3 has `lat` — change the `a` to `e`.',
        'Your cursor is on line 3, column 3 (the `a` in `lat`). Use `r` to replace it.',
        'Optimal: `re` (3 keystrokes — `r` then `e`, but cursor is already on the `a`... actually 2: `re`)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- Original code:',
          'var x = 10',
          'cwlet^[j',
          '-- Fix the macro text on line 3 above',
        } },
      },
      expected_keystrokes = {
        {'r'}, {'e'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Register `b` has a macro that should add `return ` at the start of a line, '
        .. 'but it adds `retrun ` (typo). The macro text is on line 2. Fix the typo.',
      initial_content = {
        '-- Macro contents:',
        'Iretrun ^[j',
        '-- Should be: Ireturn ^[j',
      },
      initial_cursor = { 2, 0 },
      par = 6,
      hints = {
        'Find the typo: `retrun` should be `return`. The `r` and `u` are swapped.',
        'Position on the `r` in `run` and use `xp` to swap two characters... or just `cw` the word.',
        'Move to the `ru` part: `fr` gets you to the first `r`, then `l` to the `u`, `xp` to swap.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- Macro contents:',
          'Ireturn ^[j',
          '-- Should be: Ireturn ^[j',
        } },
      },
      expected_keystrokes = {
        {'f'}, {'r'},
        {';'},
        {'x'}, {'p'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'The macro on line 2 wraps words in single quotes (`\'word\'`), but you need '
        .. 'double quotes instead. Change both `\'` characters to `"` on line 2.',
      initial_content = {
        '-- Macro text to fix:',
        "bi'^[ea'^[j",
        '-- Should wrap in double quotes, not single',
      },
      initial_cursor = { 2, 0 },
      par = 8,
      hints = {
        'Find the two single quote characters on line 2 and replace them with double quotes.',
        "Use `f'` to jump to the first single quote, `r\"` to replace, then `;` to find the next, `r\"` again.",
        "Optimal: `f'` `r\"` `;` `r\"` (8 keystrokes including the quote characters)",
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- Macro text to fix:',
          'bi"^[ea"^[j',
          '-- Should wrap in double quotes, not single',
        } },
      },
      expected_keystrokes = {
        {'f'}, {"'"},
        {'r'}, {'shift', "'"},
        {';'},
        {'r'}, {'shift', "'"},
      },
      filetype = 'lua',
    },
    {
      instruction = 'The macro on line 2 comments lines with `# ` but you need `// ` for JavaScript. '
        .. 'Change `# ` to `// ` on line 2.',
      initial_content = {
        '-- Current macro:',
        'I# ^[j',
        '-- Needed: I// ^[j',
      },
      initial_cursor = { 2, 1 },
      par = 5,
      hints = {
        'Replace the `# ` with `// ` on line 2.',
        'Your cursor is on line 2. Use `f#` to find `#`, then `cl//` to change it.',
        'Optimal: `f#` `s//` `<Esc>` (5 keystrokes — `s` deletes char and enters insert)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- Current macro:',
          'I// ^[j',
          '-- Needed: I// ^[j',
        } },
      },
      expected_keystrokes = {
        {'s'},
        {'/'}, {'/'},
        {'escape'},
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { '"ap', '"ayy', 'qA' },
  xp_base = 130,

  summary = {
    text = 'Macros are just register contents — plain text you can paste, edit, and yank back. '
      .. 'This means you never need to re-record a long macro because of a small mistake. Paste '
      .. 'it with `"ap`, fix the error as normal text, and yank it back with `"ayy`. Remember that '
      .. 'control characters appear as caret notation (`^[` for Escape). You can also append to '
      .. 'a macro with `qA` (uppercase register letter).',
    key_takeaways = {
      'Macros are text in registers — paste with `"ap`, edit, yank back with `"ayy`',
      'Control characters appear as caret notation when pasted (`^[` = Escape)',
      '`qA` (uppercase) appends to register `a` without overwriting',
      'This technique saves time when fixing small errors in long macros',
    },
    next_lesson = '8.5',
  },
}
