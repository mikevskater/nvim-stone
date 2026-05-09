-- stone/data/belts/black/lesson_11.lua
-- Lesson 10.11: Diff Mode — :diffsplit, :diffthis, dp, do, ]c, [c

return {
  id = '10.11',
  belt = 10,
  lesson = 11,
  title = 'Diff Mode',
  belt_name = 'black',
  estimated_minutes = 8,
  concepts = { 'diff-mode', 'diff-split', 'diff-put', 'diff-get', 'diff-navigation' },

  intro = {
    text = 'Vim\'s diff mode highlights differences between two (or more) buffers side by side. '
      .. 'Open it with `nvim -d file1 file2` or inside Vim with `:diffsplit other_file`. Use '
      .. '`:diffthis` to mark any buffer as part of a diff. Navigate between changes with `]c` '
      .. '(next change) and `[c` (previous change). To resolve differences: `dp` (diff put) pushes '
      .. 'the current change to the other buffer, while `do` (diff obtain) pulls the change from the '
      .. 'other buffer into the current one. After editing, run `:diffupdate` to refresh the diff '
      .. 'highlighting. Diff mode is essential for merge conflict resolution and code review.',
    key_takeaways = {
      '`:diffsplit file` opens a side-by-side diff with another file',
      '`:diffthis` marks the current buffer as part of a diff',
      '`]c` jumps to the next change; `[c` jumps to the previous change',
      '`dp` pushes the current hunk to the other buffer (diff put)',
      '`do` pulls the hunk from the other buffer (diff obtain/get)',
    },
    demo = {
      description = 'Watch diff navigation: jump between changes in a conflict scenario.',
      keystrokes = { 'j', 'j', 'd', 'd', 'j', 'd', 'd' },
      initial_content = {
        'server:',
        '<<<<<<< HEAD',
        '  port: 8080',
        '=======',
        '  port: 3000',
        '>>>>>>> feature',
        '  host: localhost',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'Resolve this Git merge conflict manually. Remove the conflict markers '
        .. '(lines 2, 4, and 6) and keep the "ours" version (`timeout: 30`). The final config '
        .. 'should be clean YAML with no conflict markers.',
      initial_content = {
        'database:',
        '<<<<<<< HEAD',
        '  timeout: 30',
        '=======',
        '  timeout: 60',
        '>>>>>>> feature/perf',
        '  retries: 3',
        '  pool_size: 10',
      },
      initial_cursor = { 2, 0 },
      par = 8,
      hints = {
        'Delete the conflict marker lines and the "theirs" version. Keep `timeout: 30`.',
        'Delete line 2 (`<<<<<<< HEAD`), line 4 (`=======`), line 5 (`timeout: 60`), and line 6 (`>>>>>>> ...`) using `dd`.',
        'Efficient: `dd` (marker), `j` (skip ours), `3dd` (separator + theirs + marker) — 6 keystrokes.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'database:',
          '  timeout: 30',
          '  retries: 3',
          '  pool_size: 10',
        } },
      },
      expected_keystrokes = {
        {'d'}, {'d'},
        {'j'},
        {'3'}, {'d'}, {'d'},
      },
      filetype = 'yaml',
    },
    {
      instruction = 'This file has a more complex merge conflict with multiple sections. Resolve '
        .. 'it by keeping the "theirs" version: `level: "warn"` and `format: "json"`. Remove all '
        .. 'conflict markers.',
      initial_content = {
        'logging:',
        '<<<<<<< HEAD',
        '  level: "debug"',
        '  format: "text"',
        '=======',
        '  level: "warn"',
        '  format: "json"',
        '>>>>>>> production',
        '  output: "stdout"',
      },
      initial_cursor = { 2, 0 },
      par = 10,
      hints = {
        'Delete the "ours" block (lines 2-4) and the remaining markers (lines 5 and 8).',
        'Delete line 2 (`<<<<<<< HEAD`), line 3 (`level: "debug"`), line 4 (`format: "text"`), line 5 (`=======`), then skip the "theirs" lines and delete line 8.',
        'Efficient: `4dd` (delete marker + ours + separator), `2j` (skip theirs), `dd` (closing marker) — 7 keystrokes.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'logging:',
          '  level: "warn"',
          '  format: "json"',
          '  output: "stdout"',
        } },
      },
      expected_keystrokes = {
        {'4'}, {'d'}, {'d'},
        {'2'}, {'j'},
        {'d'}, {'d'},
      },
      filetype = 'yaml',
    },
    {
      instruction = 'Simulate applying a diff hunk. The left side (current) has old values and the '
        .. 'right side has new values shown in comments. Update lines 2 and 3 to match the "new" '
        .. 'values: change `v1.2.0` to `v2.0.0` and `stable` to `latest`.',
      initial_content = {
        '[package]',
        'version = "v1.2.0"',
        'channel = "stable"',
        'name = "myapp"',
        '',
        '# Diff target values:',
        '# version = "v2.0.0"',
        '# channel = "latest"',
      },
      initial_cursor = { 2, 11 },
      par = 20,
      hints = {
        'Change the version string on line 2 and the channel string on line 3.',
        'Use `ci"` to change inside quotes on line 2, type `v2.0.0`, then move to line 3.',
        'Optimal: `ci"` `v2.0.0` `<Esc>` `j` `ci"` `latest` `<Esc>` (20 keystrokes).',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '[package]',
          'version = "v2.0.0"',
          'channel = "latest"',
          'name = "myapp"',
          '',
          '# Diff target values:',
          '# version = "v2.0.0"',
          '# channel = "latest"',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'i'}, {'shift', "'"},
        {'v'}, {'2'}, {'.'}, {'0'}, {'.'}, {'0'},
        {'escape'},
        {'j'},
        {'c'}, {'i'}, {'shift', "'"},
        {'l'}, {'a'}, {'t'}, {'e'}, {'s'}, {'t'},
        {'escape'},
      },
      filetype = 'toml',
    },
    {
      instruction = 'Complete this diff mode reference card. Replace `???` on line 2 with `]c`, '
        .. 'line 3 with `dp`, and line 4 with `do`.',
      initial_content = {
        '-- Diff Mode Reference:',
        '-- ??? = jump to next change',
        '-- ??? = push hunk to other buffer (diff put)',
        '-- ??? = pull hunk from other buffer (diff obtain)',
        '-- [c = jump to previous change',
      },
      initial_cursor = { 2, 3 },
      par = 16,
      hints = {
        'Replace `???` on line 2 with `]c`, line 3 with `dp`, line 4 with `do`.',
        'Use `cW` to change each `???` placeholder, then navigate to the next line.',
        'Position on each `???` and replace it with the correct command.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- Diff Mode Reference:',
          '-- ]c = jump to next change',
          '-- dp = push hunk to other buffer (diff put)',
          '-- do = pull hunk from other buffer (diff obtain)',
          '-- [c = jump to previous change',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'shift', 'w'},
        {']'}, {'c'},
        {'escape'},
        {'j'}, {'shift', 'b'}, {'c'}, {'shift', 'w'},
        {'d'}, {'p'},
        {'escape'},
        {'j'}, {'shift', 'b'}, {'c'}, {'shift', 'w'},
        {'d'}, {'o'},
        {'escape'},
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { ':diffsplit', ':diffthis', 'dp', 'do', ']c', '[c', ':diffupdate' },
  xp_base = 130,

  summary = {
    text = 'Diff mode is Vim\'s built-in tool for comparing and merging files. Open with '
      .. '`nvim -d file1 file2` or `:diffsplit`. Navigate hunks with `]c` / `[c`, push changes '
      .. 'with `dp`, and pull with `do`. For merge conflicts, diff mode combined with `:diffget` '
      .. 'and `:diffput` (which accept buffer numbers for 3-way merges) makes Vim a powerful merge '
      .. 'tool. Run `:diffupdate` after manual edits to refresh highlighting. Many Git workflows '
      .. 'use `git mergetool` with Vim as the diff engine.',
    key_takeaways = {
      '`:diffsplit file` or `nvim -d file1 file2` opens diff mode',
      '`]c` / `[c` navigate between diff hunks',
      '`dp` pushes (put) a hunk; `do` pulls (obtain) a hunk',
      '`:diffupdate` refreshes highlighting after manual edits',
    },
    next_lesson = '10.12',
  },
}
