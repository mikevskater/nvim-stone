-- stone/data/belts/green/lesson_08.lua
-- Lesson 4.8: Advanced Completion Modes — Ctrl-x Ctrl-l Ctrl-x Ctrl-f Ctrl-x Ctrl-] Ctrl-x Ctrl-k

return {
  id = '4.8',
  belt = 4,
  lesson = 8,
  title = 'Advanced Completion Modes',
  belt_name = 'green',
  estimated_minutes = 5,
  concepts = { 'insert-ctrl-x-ctrl-l', 'insert-ctrl-x-ctrl-f', 'insert-ctrl-x-ctrl-]', 'insert-ctrl-x-ctrl-k', 'completion-submodes' },

  intro = {
    text = 'Beyond `Ctrl-n`/`Ctrl-p` keyword completion, Vim offers specialized completion submodes '
      .. 'via `Ctrl-x`. Each submode searches a specific source: `Ctrl-x Ctrl-l` completes entire '
      .. 'lines from the buffer — perfect for duplicating similar lines. `Ctrl-x Ctrl-f` completes '
      .. 'file paths from the filesystem. `Ctrl-x Ctrl-]` completes from tags (ctags). `Ctrl-x Ctrl-k` '
      .. 'completes from a dictionary file. These are all available without plugins and cover most '
      .. 'completion needs. Enter the submode with `Ctrl-x`, then the specific key for the source.',
    key_takeaways = {
      '`Ctrl-x Ctrl-l` completes whole lines from the buffer',
      '`Ctrl-x Ctrl-f` completes file paths from the filesystem',
      '`Ctrl-x Ctrl-]` completes from ctags',
      '`Ctrl-x Ctrl-k` completes from dictionary',
      'All start with `Ctrl-x` to enter completion submode',
    },
    demo = {
      description = 'Watch Ctrl-x Ctrl-l complete an entire line from elsewhere in the buffer.',
      keystrokes = { 'o', ' ', ' ', '<C-x>', '<C-l>', '<Esc>' },
      initial_content = {
        '  print("processing...")',
        'end',
        '',
      },
      initial_cursor = { 3, 0 },
    },
  },

  exercises = {
    {
      instruction = 'You need to duplicate the `import` line from line 1 on line 4. Start typing '
        .. '`  im` on line 4 (you\'re in insert mode), then use `Ctrl-x Ctrl-l` to complete the '
        .. 'entire line.',
      initial_content = {
        '  import { useState } from "react"',
        '  import { useEffect } from "react"',
        '',
        '',
      },
      initial_cursor = { 4, 0 },
      start_in_insert = true,
      par = 8,
      hints = {
        '`Ctrl-x Ctrl-l` completes entire lines. Type enough to narrow down the match.',
        'Type `  im` then press `Ctrl-x Ctrl-l`. Cycle with `Ctrl-l` if needed.',
        'If it shows the wrong import, press `Ctrl-l` to cycle to the next matching line.',
      },
      validation = {
        { type = 'regex_match', pattern = 'import .+ from "react"', line = 4 },
      },
      expected_keystrokes = {
        {'space'}, {'space'},
        {'i'}, {'m'},
        {'ctrl','x'}, {'ctrl','l'},
        {'escape'},
      },
      filetype = 'javascript',
    },
    {
      instruction = 'Complete a file path using `Ctrl-x Ctrl-f`. You are in insert mode inside '
        .. 'the quotes after `require("`. Type `stone.data.belts` to represent a module path. '
        .. 'Note: `Ctrl-x Ctrl-f` completes filesystem paths, but for this exercise just type the '
        .. 'path manually since filesystem completion depends on your OS.',
      initial_content = {
        'local white = require("stone.data.belts.white")',
        'local yellow = require("stone.data.belts.yellow")',
        'local green = require("")',
      },
      initial_cursor = { 3, 24 },
      start_in_insert = true,
      par = 24,
      hints = {
        '`Ctrl-x Ctrl-f` completes file paths from the filesystem.',
        'For this exercise, type the path: `stone.data.belts.green`.',
        'Optimal: type `stone.data.belts.green<Esc>` (24 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local white = require("stone.data.belts.white")',
          'local yellow = require("stone.data.belts.yellow")',
          'local green = require("stone.data.belts.green")',
        } },
      },
      expected_keystrokes = {
        {'s'}, {'t'}, {'o'}, {'n'}, {'e'},
        {'.'},
        {'d'}, {'a'}, {'t'}, {'a'},
        {'.'},
        {'b'}, {'e'}, {'l'}, {'t'}, {'s'},
        {'.'},
        {'g'}, {'r'}, {'e'}, {'e'}, {'n'},
        {'escape'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Use `Ctrl-x Ctrl-l` to duplicate the `console.log` line from line 2. You\'re '
        .. 'in insert mode on line 5. Type `    con` then trigger whole-line completion.',
      initial_content = {
        'function debug(data) {',
        '    console.log("checkpoint reached");',
        '    process(data);',
        '    validate(data);',
        '',
        '}',
      },
      initial_cursor = { 5, 0 },
      start_in_insert = true,
      par = 10,
      hints = {
        'Type enough of the line to make it a unique match, then `Ctrl-x Ctrl-l`.',
        'Type `    con` then press `Ctrl-x Ctrl-l` to match the console.log line.',
        'Optimal: `    con<C-x><C-l><Esc>` (10 keystrokes)',
      },
      validation = {
        { type = 'regex_match', pattern = 'console%.log', line = 5 },
      },
      expected_keystrokes = {
        {'space'}, {'space'}, {'space'}, {'space'},
        {'c'}, {'o'}, {'n'},
        {'ctrl','x'}, {'ctrl','l'},
        {'escape'},
      },
      filetype = 'javascript',
    },
    {
      instruction = 'Line completion can also help with repetitive code patterns. You\'re writing '
        .. 'test assertions. Type `  assert` on line 4 and use `Ctrl-x Ctrl-l` to match one of '
        .. 'the existing assert lines, then modify it.',
      initial_content = {
        '  assert.equals(result.name, "Alice")',
        '  assert.equals(result.age, 30)',
        '  assert.equals(result.city, "Portland")',
        '',
      },
      initial_cursor = { 4, 0 },
      start_in_insert = true,
      par = 14,
      hints = {
        'Type `  assert` then `Ctrl-x Ctrl-l` to complete from an existing assert line.',
        'After completion, you can modify the completed line as needed.',
        'This technique saves typing on repetitive patterns like test assertions.',
      },
      validation = {
        { type = 'regex_match', pattern = 'assert%.equals', line = 4 },
      },
      expected_keystrokes = {
        {'space'}, {'space'},
        {'a'}, {'s'}, {'s'}, {'e'}, {'r'}, {'t'},
        {'ctrl','x'}, {'ctrl','l'},
        {'escape'},
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { '<C-x><C-l>', '<C-x><C-f>', '<C-x><C-]>', '<C-x><C-k>' },
  xp_base = 100,

  summary = {
    text = 'Vim\'s completion submodes extend beyond single keywords to entire lines, file paths, '
      .. 'tags, and dictionaries. `Ctrl-x Ctrl-l` is especially powerful for duplicating patterns '
      .. 'in code — test assertions, import statements, or any repetitive structure. Learn the '
      .. 'four submodes and you\'ll reach for external tools less often.',
    key_takeaways = {
      '`Ctrl-x Ctrl-l` for whole-line completion — the hidden gem for repetitive code',
      '`Ctrl-x Ctrl-f` for file paths — navigate your project without leaving insert mode',
      '`Ctrl-x Ctrl-]` for tag completion — works with ctags for function/class names',
      '`Ctrl-x Ctrl-k` for dictionary — useful for prose and documentation writing',
    },
    next_lesson = '4.9',
  },
}
