-- stone/data/belts/yellow/lesson_02.lua
-- Lesson 2.2: The Change Operator — c + motions: cw cb c$ cc C s S

return {
  id = '2.2',
  belt = 2,
  lesson = 2,
  title = 'The Change Operator',
  belt_name = 'yellow',
  estimated_minutes = 4,
  concepts = { 'change-operator', 'change-word' },

  intro = {
    text = 'The `c` (change) operator works just like `d` — it deletes the target — but then '
      .. 'drops you into Insert mode so you can type a replacement. `cw` changes a word, `c$` or `C` '
      .. 'changes to end of line, `cc` or `S` changes the entire line (preserving indent). '
      .. 'The single-character version `s` deletes the character under the cursor and enters Insert mode. '
      .. 'Think of `c` as "delete and start typing" — it is one of the most frequently used operators.',
    key_takeaways = {
      '`c` + motion = delete that range, then enter Insert mode',
      '`cw` changes a word, `cc` changes a whole line',
      '`C` changes from cursor to end of line (same as `c$`)',
      '`s` substitutes a single character (delete + insert)',
    },
  },

  exercises = {
    {
      instruction = 'Rename the variable from `old_name` to `username`. Your cursor is on the "o" of "old_name". Use `cw` to change the word and type the replacement.',
      initial_content = {
        'def greet(old_name):',
        '    return f"Hello, {old_name}!"',
      },
      initial_cursor = { 1, 10 },
      par = 11,
      hints = {
        '`cw` deletes from the cursor to the end of the word and enters Insert mode.',
        'After pressing `cw`, type "username" then press `Esc`.',
        'Optimal: `cwusername<Esc>`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'def greet(username):',
          '    return f"Hello, {old_name}!"',
        } },
      },
      filetype = 'python',
    },
    {
      instruction = 'Replace everything after the `=` on line 2. Your cursor is on the space before `nil`. Use `c$` or `C` to change to end of line, then type ` 0` (space then zero).',
      initial_content = {
        'local config = {}',
        'local count = nil',
        'local name = "stone"',
      },
      initial_cursor = { 2, 13 },
      par = 4,
      hints = {
        '`C` or `c$` deletes from cursor to end of line and enters Insert mode.',
        'Type ` 0` (space followed by zero) to set the new value.',
        'Optimal: `C 0<Esc>` or `c$ 0<Esc>`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local config = {}',
          'local count = 0',
          'local name = "stone"',
        } },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Replace the entire line 2 with a new implementation. Use `cc` to clear the line and type `  return items.filter(x => x.active);` (with two leading spaces).',
      initial_content = {
        'function getActive(items) {',
        '  return items;',
        '}',
      },
      initial_cursor = { 2, 0 },
      par = 39,
      hints = {
        '`cc` deletes the whole line contents and enters Insert mode (often preserves indent).',
        'Type the new implementation after the line is cleared.',
        'Optimal: `cc  return items.filter(x => x.active);<Esc>`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'function getActive(items) {',
          '  return items.filter(x => x.active);',
          '}',
        } },
      },
      filetype = 'javascript',
    },
    {
      instruction = 'The comparison uses `=` but should use `==`. Your cursor is on the `=` sign. Use `s` to substitute that single character with `==`.',
      initial_content = {
        'if status = "ready" then',
        '  start_process()',
        'end',
      },
      initial_cursor = { 1, 10 },
      par = 4,
      hints = {
        '`s` deletes the character under the cursor and enters Insert mode.',
        'Type `==` to replace the single `=` with a double equals.',
        'Optimal: `s==<Esc>`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'if status == "ready" then',
          '  start_process()',
          'end',
        } },
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { 'c', 'cw', 'cb', 'c$', 'cc', 'C', 's', 'S' },
  xp_base = 100,

  summary = {
    text = 'The change operator `c` is delete-then-insert in one step. Combined with motions, it lets you '
      .. 'replace any chunk of text without separate delete and insert commands. Along with `d`, you now '
      .. 'know two of Vim\'s three core operators.',
    key_takeaways = {
      '`c` = delete + enter Insert mode in one step',
      '`cw` to rename words, `cc` to rewrite lines, `s` for single characters',
      'Operators (`d`, `c`) + motions = Vim\'s composable editing language',
    },
    next_lesson = '2.3',
  },
}
