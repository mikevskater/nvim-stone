-- stone/data/belts/orange/lesson_06.lua
-- Lesson 3.6: Visual Mode: Character — v + motions + operators

return {
  id = '3.6',
  belt = 3,
  lesson = 6,
  title = 'Visual Mode: Character',
  belt_name = 'orange',
  estimated_minutes = 4,
  concepts = { 'visual-mode', 'visual-char', 'visual-select-operate' },

  intro = {
    text = 'Visual mode lets you see exactly what you are about to act on before you press the operator. '
      .. 'Press `v` to enter character-wise Visual mode, then move with any motion to extend the '
      .. 'selection. Once highlighted, press an operator like `d` (delete), `y` (yank), `~` (toggle '
      .. 'case), or `c` (change). Visual mode removes the guesswork: you select first, then act. '
      .. 'It combines with every motion you already know — `w`, `e`, `t`, `/`, and more.',
    key_takeaways = {
      '`v` enters character-wise Visual mode; move to extend the selection',
      'Press an operator (`d`, `y`, `c`, `~`) to act on the highlighted text',
      'Combine with any motion: `ve`, `vt)`, `v/pattern`',
    },
  },

  exercises = {
    {
      instruction = 'The word "deprecated" on line 2 should be removed along with the trailing space. '
        .. 'Use `v` to enter Visual mode, `e` to select the word, then `l` to include the space, '
        .. 'and `d` to delete the selection.',
      initial_content = {
        '-- Utility functions',
        'local deprecated legacy_parse = require("parser")',
        'local format = require("format")',
        'local validate = require("validate")',
      },
      initial_cursor = { 2, 6 },
      par = 4,
      hints = {
        'Enter Visual mode with `v`, then extend the selection over the word.',
        'Use `e` to select to end of "deprecated", `l` to grab the space after it.',
        'Optimal: `vel` to select "deprecated ", then `d` to delete (4 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- Utility functions',
          'local legacy_parse = require("parser")',
          'local format = require("format")',
          'local validate = require("validate")',
        } },
      },
      filetype = 'lua',
    },
    {
      instruction = 'The constant name "max_retries" on line 1 should be UPPERCASED. '
        .. 'Use `v` to select the word with `e`, then press `~` to toggle the case of each character.',
      initial_content = {
        'const max_retries = 5;',
        'const timeout_ms = 3000;',
        'const base_url = "https://api.example.com";',
      },
      initial_cursor = { 1, 6 },
      par = 3,
      hints = {
        'Enter Visual mode with `v`, then select to the end of the word.',
        'Press `e` to extend to the end of "max_retries", then `~` to toggle case.',
        'Optimal: `ve~` (3 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'const MAX_RETRIES = 5;',
          'const timeout_ms = 3000;',
          'const base_url = "https://api.example.com";',
        } },
      },
      filetype = 'javascript',
    },
    {
      instruction = 'Delete the arguments inside the parentheses on line 2 but keep the parens. '
        .. 'Your cursor is on the `u` of `user_id`. Use `vt)` to select up to (but not including) '
        .. 'the closing paren, then `d` to delete.',
      initial_content = {
        'def fetch_orders(db):',
        '    results = db.query(user_id, status, limit)',
        '    return results',
      },
      initial_cursor = { 2, 22 },
      par = 4,
      hints = {
        'Press `v` to start Visual mode on the `u` character.',
        'Use `t)` to extend the selection up to but not including the `)`.',
        'Optimal: `vt)d` (4 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'def fetch_orders(db):',
          '    results = db.query()',
          '    return results',
        } },
      },
      filetype = 'python',
    },
    {
      instruction = 'Delete everything from the cursor up to and including the word "TODO" on line 3. '
        .. 'Use `v` then `/TODO` + Enter to extend the selection to the match, '
        .. 'then `e` to include the full word, and `d` to delete.',
      initial_content = {
        'fn process(data: &[u8]) -> Result<()> {',
        '    let parsed = parse(data)?;',
        '    // FIXME: handle edge case TODO refactor later',
        '    Ok(())',
        '}',
      },
      initial_cursor = { 3, 7 },
      par = 9,
      hints = {
        'Enter Visual mode with `v`, then search forward with `/TODO` and press Enter.',
        'The selection extends to the `T` of "TODO". Press `e` to include the full word.',
        'Optimal: `v/TODO<CR>ed` (9 keystrokes: v, /, T, O, D, O, Enter, e, d)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'fn process(data: &[u8]) -> Result<()> {',
          '    let parsed = parse(data)?;',
          '    //  refactor later',
          '    Ok(())',
          '}',
        } },
      },
      filetype = 'rust',
    },
  },

  keys_introduced = { 'v', 'v + motion + operator' },
  xp_base = 100,

  summary = {
    text = 'Character-wise Visual mode is your safety net: you can see exactly what will be affected '
      .. 'before committing to an action. Press `v`, extend with any motion, then operate. '
      .. 'It works with `d`, `c`, `y`, `~`, `>`, `<`, and every other operator.',
    key_takeaways = {
      '`v` starts character-wise visual selection — any motion extends it',
      'Press an operator to act on the selection: `d` deletes, `~` toggles case',
      '`vt)`, `v/pattern`, `ve` — combine with any motion you know',
    },
    next_lesson = '3.7',
  },
}
