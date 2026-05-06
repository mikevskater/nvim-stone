-- stone/data/belts/blue/lesson_04.lua
-- Lesson 5.4: Basic Substitution — :s/old/new/, :s/old/new/g

return {
  id = '5.4',
  belt = 5,
  lesson = 4,
  title = 'Basic Substitution',
  belt_name = 'blue',
  estimated_minutes = 5,
  concepts = { 'substitute-basic', 'substitute-global-flag' },

  intro = {
    text = 'The `:s` (substitute) command is Vim\'s search-and-replace workhorse. In its simplest form, '
      .. '`:s/old/new/` replaces the FIRST occurrence of "old" with "new" on the current line. Add the '
      .. '`g` flag — `:s/old/new/g` — to replace ALL occurrences on that line. Without `g`, only the '
      .. 'first match is touched, which catches many people off guard. Mastering this distinction is the '
      .. 'foundation for all substitution work in Vim.',
    key_takeaways = {
      '`:s/old/new/` replaces only the first match on the current line',
      '`:s/old/new/g` replaces all matches on the current line (g = global on line)',
      'The separator `/` can be replaced with other characters like `#` or `|`',
    },
    demo = {
      description = 'Watch `:s` replace the first occurrence, then `:s//g` replace all.',
      keystrokes = { ':', 's', '/', 'f', 'o', 'o', '/', 'b', 'a', 'r', '/', '<CR>' },
      initial_content = {
        'foo baz foo baz foo',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'This JavaScript line has a typo: `cosnt` should be `const`. Use `:s/cosnt/const/` '
        .. 'to fix it.',
      initial_content = {
        'cosnt express = require("express");',
      },
      initial_cursor = { 1, 0 },
      par = 16,
      hints = {
        'Use the substitute command to fix the typo on this line.',
        'Type `:s/cosnt/const/` and press Enter.',
        'Exact command: `:s/cosnt/const/<CR>`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'const express = require("express");',
        } },
      },
      expected_keystrokes = {
        {'shift',';'},
        {'s'},
        {'/'},
        {'c'}, {'o'}, {'s'}, {'n'}, {'t'},
        {'/'},
        {'c'}, {'o'}, {'n'}, {'s'}, {'t'},
        {'/'},
        {'enter'},
      },
      filetype = 'javascript',
    },
    {
      instruction = 'This CSS rule uses `margin` three times on one line. Replace all occurrences of '
        .. '`margin` with `padding` using the `g` flag.',
      initial_content = {
        '.card { margin: 8px; margin-left: 16px; margin-top: 0; }',
      },
      initial_cursor = { 1, 0 },
      par = 20,
      hints = {
        'Without the `g` flag, only the first `margin` would change.',
        'Use `:s/margin/padding/g` to replace all occurrences on the line.',
        'Exact command: `:s/margin/padding/g<CR>`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '.card { padding: 8px; padding-left: 16px; padding-top: 0; }',
        } },
      },
      expected_keystrokes = {
        {'shift',';'},
        {'s'},
        {'/'},
        {'m'}, {'a'}, {'r'}, {'g'}, {'i'}, {'n'},
        {'/'},
        {'p'}, {'a'}, {'d'}, {'d'}, {'i'}, {'n'}, {'g'},
        {'/'},
        {'g'},
        {'enter'},
      },
      filetype = 'css',
    },
    {
      instruction = 'Move your cursor to line 3 and replace `width` with `height` on that line only. '
        .. 'There are two occurrences on line 3 — replace both.',
      initial_content = {
        'local x = get_width()',
        'local y = get_height()',
        'local ratio = width / width_max',
        'return ratio',
      },
      initial_cursor = { 1, 0 },
      par = 20,
      hints = {
        'First move to line 3 with `3G` or `2j`, then use `:s` with the `g` flag.',
        'On line 3: `:s/width/height/g` replaces both occurrences.',
        'Exact sequence: `3G:s/width/height/g<CR>`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local x = get_width()',
          'local y = get_height()',
          'local ratio = height / height_max',
          'return ratio',
        } },
      },
      expected_keystrokes = {
        {'3'},
        {'shift','g'},
        {'shift',';'},
        {'s'},
        {'/'},
        {'w'}, {'i'}, {'d'}, {'t'}, {'h'},
        {'/'},
        {'h'}, {'e'}, {'i'}, {'g'}, {'h'}, {'t'},
        {'/'},
        {'g'},
        {'enter'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Replace only the FIRST `==` with `===` on this line. Do NOT use the `g` flag — '
        .. 'you want to leave the second `==` unchanged.',
      initial_content = {
        'if (status == "ok" && code == 200) {',
      },
      initial_cursor = { 1, 0 },
      par = 11,
      hints = {
        'Without the `g` flag, `:s` only replaces the first match.',
        'Use `:s/==/===/` — this touches only the first `==`.',
        'Exact command: `:s/==/===/<CR>`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'if (status === "ok" && code == 200) {',
        } },
      },
      expected_keystrokes = {
        {'shift',';'},
        {'s'},
        {'/'},
        {'='}, {'='},
        {'/'},
        {'='}, {'='}, {'='},
        {'/'},
        {'enter'},
      },
      filetype = 'javascript',
    },
    {
      instruction = 'This Python line uses single quotes everywhere. Replace all single quotes with '
        .. 'double quotes on this line.',
      initial_content = {
        "config = {'host': 'localhost', 'port': '5432'}",
      },
      initial_cursor = { 1, 0 },
      par = 9,
      hints = {
        'You need the `g` flag to replace all single quotes, not just the first.',
        "Use `:s/'/\"/g` to replace all single quotes with double quotes.",
        "Exact command: `:s/'/\"/g<CR>`",
      },
      validation = {
        { type = 'buffer_match', expected = {
          'config = {"host": "localhost", "port": "5432"}',
        } },
      },
      expected_keystrokes = {
        {'shift',';'},
        {'s'},
        {'/'},
        {'\''},
        {'/'},
        {'shift','\''},
        {'/'},
        {'g'},
        {'enter'},
      },
      filetype = 'python',
    },
  },

  keys_introduced = { ':s/old/new/', ':s/old/new/g' },
  xp_base = 100,

  summary = {
    text = 'The `:s` command is the backbone of Vim\'s editing power. Remember: without `g`, only the '
      .. 'first match on the line is replaced. With `g`, every match on that line is affected. This '
      .. 'single-line substitution is the building block for range-scoped and file-wide replacements '
      .. 'you\'ll learn next.',
    key_takeaways = {
      '`:s/old/new/` — first occurrence on current line only',
      '`:s/old/new/g` — all occurrences on current line',
      'Always double-check whether you need the `g` flag',
    },
    next_lesson = '5.5',
  },
}
