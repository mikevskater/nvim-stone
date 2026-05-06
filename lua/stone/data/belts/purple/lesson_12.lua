-- stone/data/belts/purple/lesson_12.lua
-- Lesson 6.12: Real Scenario: Log Analysis — marks, registers, and search

return {
  id = '6.12',
  belt = 6,
  lesson = 12,
  title = 'Real Scenario: Log Analysis',
  belt_name = 'purple',
  estimated_minutes = 8,
  concepts = { 'mark-and-register-workflow', 'log-navigation', 'data-extraction', 'report-assembly' },

  intro = {
    text = 'This capstone lesson combines everything from the Purple Belt: registers, marks, '
      .. 'and search. You will analyze a mock log file — mark interesting positions, yank '
      .. 'important data into named registers, navigate with marks and search, and assemble '
      .. 'a summary. This mirrors a common real-world task: triaging application logs to '
      .. 'extract relevant error information for a bug report.',
    key_takeaways = {
      'Set marks at key locations before jumping around the file',
      'Use named registers to collect error messages and timestamps',
      'Combine `/` search with marks to navigate efficiently',
      'Assemble extracted data using register paste operations',
    },
    demo = {
      description = 'Watch marks and registers combine: mark an error, yank its message, jump to report section, paste.',
      keystrokes = { 'm', 'e', '"', 'a', 'y', '$', 'G', '"', 'a', 'p' },
      initial_content = {
        '[INFO] Server started',
        '[ERROR] Connection refused: port 5432',
        '[INFO] Retrying...',
        '',
        '-- Report:',
      },
      initial_cursor = { 2, 0 },
    },
  },

  exercises = {
    {
      instruction = 'Mark the first ERROR line (line 3) with `me` (mark for "error"). Then '
        .. 'jump to the end of the file with `G`. Now jump back to the error with `\'e`.',
      initial_content = {
        '[2024-01-15 10:00:01] INFO  Server starting on port 8080',
        '[2024-01-15 10:00:02] INFO  Database connected',
        '[2024-01-15 10:00:05] ERROR Connection timeout after 3000ms',
        '[2024-01-15 10:00:06] INFO  Retrying connection...',
        '[2024-01-15 10:00:09] ERROR Connection refused by host',
        '[2024-01-15 10:00:10] INFO  Falling back to cache',
        '[2024-01-15 10:00:11] WARN  Cache is stale (age: 3600s)',
        '[2024-01-15 10:00:12] INFO  Serving stale data',
      },
      initial_cursor = { 3, 0 },
      par = 5,
      hints = {
        '`me` sets mark `e` at the current cursor position (line 3).',
        "`G` jumps to the last line, `'e` returns to mark `e` on line 3.",
        "Optimal: `me` `G` `'e` (5 keystrokes)",
      },
      validation = {
        { type = 'cursor_position', target = { 3, 0 } },
      },
      expected_keystrokes = {
        {'m'}, {'e'},
        {'shift', 'g'},
        {"'"}, {'e'},
      },
      filetype = 'text',
    },
    {
      instruction = 'Yank the first ERROR message (line 3) into register `a` with `"ayy`. '
        .. 'Append the second ERROR message (line 5) into register `a` with `"Ayy`. '
        .. 'Go to the end of the file with `G` and paste both error lines with `"ap`.',
      initial_content = {
        '[10:00:01] INFO  Server starting',
        '[10:00:02] INFO  Database connected',
        '[10:00:05] ERROR Connection timeout',
        '[10:00:06] INFO  Retry scheduled',
        '[10:00:09] ERROR Connection refused',
        '[10:00:10] INFO  Using fallback',
        '',
        '-- Error summary:',
      },
      initial_cursor = { 3, 0 },
      par = 12,
      hints = {
        '`"ayy` on line 3 stores the first error. `"Ayy` on line 5 appends the second.',
        '`"ayy` `jj` `"Ayy` `G` `"ap` collects and pastes both errors.',
        'Optimal: `"ayy` `jj` `"Ayy` `G` `"ap` (12 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '[10:00:01] INFO  Server starting',
          '[10:00:02] INFO  Database connected',
          '[10:00:05] ERROR Connection timeout',
          '[10:00:06] INFO  Retry scheduled',
          '[10:00:09] ERROR Connection refused',
          '[10:00:10] INFO  Using fallback',
          '',
          '-- Error summary:',
          '[10:00:05] ERROR Connection timeout',
          '[10:00:09] ERROR Connection refused',
        } },
      },
      expected_keystrokes = {
        {'shift', "'"}, {'a'}, {'y'}, {'y'},
        {'j'}, {'j'},
        {'shift', "'"}, {'shift', 'a'}, {'y'}, {'y'},
        {'shift', 'g'},
        {'shift', "'"}, {'a'}, {'p'},
      },
      filetype = 'text',
    },
    {
      instruction = 'Search for `CRITICAL` with `/CRITICAL<CR>`. Mark this line with `mc`. '
        .. 'Yank the line into register `c` with `"cyy`. Go to line 1 with `gg` and paste '
        .. 'register `c` above with `"cP` — putting the critical error at the top as a header.',
      initial_content = {
        '-- Incident Report',
        '[10:15:01] INFO  Request received',
        '[10:15:02] WARN  High memory usage',
        '[10:15:03] ERROR Query failed',
        '[10:15:04] CRITICAL Database down - all queries failing',
        '[10:15:05] INFO  Alert sent to oncall',
      },
      initial_cursor = { 1, 0 },
      par = 16,
      hints = {
        '`/CRITICAL<CR>` jumps to the line, `mc` marks it, `"cyy` stores it.',
        '`gg` goes to line 1, `"cP` pastes above.',
        'Optimal: `/CRITICAL<CR>` `mc` `"cyy` `gg` `"cP` (16 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '[10:15:04] CRITICAL Database down - all queries failing',
          '-- Incident Report',
          '[10:15:01] INFO  Request received',
          '[10:15:02] WARN  High memory usage',
          '[10:15:03] ERROR Query failed',
          '[10:15:04] CRITICAL Database down - all queries failing',
          '[10:15:05] INFO  Alert sent to oncall',
        } },
      },
      expected_keystrokes = {
        {'/'},
        {'shift', 'c'}, {'shift', 'r'}, {'shift', 'i'}, {'shift', 't'},
        {'shift', 'i'}, {'shift', 'c'}, {'shift', 'a'}, {'shift', 'l'},
        {'enter'},
        {'m'}, {'c'},
        {'shift', "'"}, {'c'}, {'y'}, {'y'},
        {'g'}, {'g'},
        {'shift', "'"}, {'c'}, {'shift', 'p'},
      },
      filetype = 'text',
    },
    {
      instruction = 'Delete all INFO lines to clean the log down to only warnings and errors. '
        .. 'Search for the first INFO with `/INFO<CR>`. Delete that line with `"_dd`. '
        .. 'Use `n` to find the next INFO and `"_dd` again. Repeat for all INFO lines '
        .. '(there are 3 total).',
      initial_content = {
        '[10:30:01] INFO  Heartbeat OK',
        '[10:30:02] WARN  Disk space low',
        '[10:30:03] INFO  Cleanup started',
        '[10:30:04] ERROR Failed to write log',
        '[10:30:05] INFO  Cleanup finished',
        '[10:30:06] WARN  Memory pressure',
      },
      initial_cursor = { 1, 0 },
      par = 15,
      hints = {
        'Use `"_dd` to delete without polluting registers. `n` finds the next match.',
        '`/INFO<CR>` `"_dd` `n` `"_dd` `n` `"_dd` removes all three INFO lines.',
        'Optimal: `/INFO<CR>"_ddn"_ddn"_dd` (15 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '[10:30:02] WARN  Disk space low',
          '[10:30:04] ERROR Failed to write log',
          '[10:30:06] WARN  Memory pressure',
        } },
      },
      expected_keystrokes = {
        {'/'},
        {'shift', 'i'}, {'shift', 'n'}, {'shift', 'f'}, {'shift', 'o'},
        {'enter'},
        {'shift', "'"}, {'shift', '-'}, {'d'}, {'d'},
        {'n'},
        {'shift', "'"}, {'shift', '-'}, {'d'}, {'d'},
        {'n'},
        {'shift', "'"}, {'shift', '-'}, {'d'}, {'d'},
      },
      filetype = 'text',
    },
    {
      instruction = 'Mark line 2 with `ma` and line 6 with `mb`. Yank from mark `a` to mark '
        .. "`b` using `'a` then `y'b`. Go to line 8 and paste with `p`.",
      initial_content = {
        '-- full log',
        '[10:00] request received',
        '[10:01] validated input',
        '[10:02] queried database',
        '[10:03] formatted response',
        '[10:04] sent response',
        '',
        '-- extract:',
      },
      initial_cursor = { 2, 0 },
      par = 12,
      hints = {
        "`y'b` yanks from the current line to the line of mark `b` (inclusive).",
        "`ma` on line 2, `4j` `mb` on line 6, `'a` back to line 2, `y'b` yanks lines 2-6.",
        "Then `G` (or `'b` then `jj`) to line 8, `p` to paste.",
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- full log',
          '[10:00] request received',
          '[10:01] validated input',
          '[10:02] queried database',
          '[10:03] formatted response',
          '[10:04] sent response',
          '',
          '-- extract:',
          '[10:00] request received',
          '[10:01] validated input',
          '[10:02] queried database',
          '[10:03] formatted response',
          '[10:04] sent response',
        } },
      },
      expected_keystrokes = {
        {'m'}, {'a'},
        {'4'}, {'j'},
        {'m'}, {'b'},
        {"'"}, {'a'},
        {'y'}, {"'"}, {'b'},
        {'shift', 'g'},
        {'p'},
      },
      filetype = 'text',
    },
  },

  keys_introduced = {},
  xp_base = 150,

  summary = {
    text = 'Log analysis is a perfect showcase for registers and marks working together. Mark '
      .. 'important locations so you can jump back, store key data in named registers, use '
      .. 'the black hole register to clean up noise, and assemble your findings at the end. '
      .. 'These same techniques apply to any task involving code review, refactoring, or '
      .. 'data extraction across a file.',
    key_takeaways = {
      'Mark key positions before navigating away — you always have a way back',
      'Named registers + append (`"Ayy`) collect scattered data into one paste',
      'Black hole delete (`"_dd`) cleans up without disturbing your registers',
      'Search + marks + registers = efficient file analysis workflow',
    },
    next_lesson = '7.1',
  },
}
