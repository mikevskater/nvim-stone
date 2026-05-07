-- stone/data/belts/red/lesson_11.lua
-- Lesson 7.11: Real Scenario: Code Review — navigate a multi-file diff with splits and quickfix

return {
  id = '7.11',
  belt = 7,
  lesson = 11,
  title = 'Real Scenario: Code Review',
  belt_name = 'red',
  estimated_minutes = 8,
  concepts = { 'code-review-workflow', 'diff-navigation', 'review-checklist', 'inline-feedback' },

  intro = {
    text = 'Code review is one of the most common multi-file workflows. In a real review, you would use '
      .. 'splits to view different files side by side, the quickfix list to jump between changed hunks, '
      .. 'and marks to remember important spots. In this lesson you will practice the editing side of '
      .. 'code review: annotating diffs, fixing issues found during review, organizing review checklists, '
      .. 'and leaving inline comments. These exercises build the muscle memory for the editing patterns '
      .. 'you will use alongside splits and quickfix navigation in real reviews.',
    key_takeaways = {
      'Code review involves reading diffs, annotating issues, and suggesting fixes',
      'A structured checklist helps track what has been reviewed',
      'Inline comments should reference specific lines and be actionable',
      'Splits + quickfix + marks form the core review navigation toolkit',
    },
    demo = {
      description = 'Watch a review comment being added inline to a diff.',
      keystrokes = { 'G', 'O', '-', '-', ' ', 'R', 'E', 'V', 'I', 'E', 'W', ':', ' ', 'L', 'G', 'T', 'M', '<Esc>' },
      initial_content = {
        '+ function validate(input)',
        '+   return input ~= nil',
        '+ end',
      },
      initial_cursor = { 2, 0 },
    },
  },

  exercises = {
    {
      instruction = 'Mark the reviewed files in this checklist. Change `[ ]` to `[x]` on lines 2, 3, '
        .. 'and 5 to indicate those files have been reviewed.',
      initial_content = {
        '## Code Review Checklist',
        '- [ ] server/init.lua',
        '- [ ] server/config.lua',
        '- [x] server/routes.lua',
        '- [ ] server/middleware.lua',
        '- [x] tests/server_spec.lua',
      },
      initial_cursor = { 2, 0 },
      par = 12,
      hints = {
        'You need to replace the space inside `[ ]` with an `x` on three lines.',
        'Use `f[` then `l` to position on the space, then `rx` to replace.',
        'Optimal: `f[` `l` `rx` on line 2, then `j` `rx` on line 3 (col aligns), `jj` `rx` on line 5 (12 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '## Code Review Checklist',
          '- [x] server/init.lua',
          '- [x] server/config.lua',
          '- [x] server/routes.lua',
          '- [x] server/middleware.lua',
          '- [x] tests/server_spec.lua',
        } },
      },
      expected_keystrokes = {
        {'f'}, {'['},
        {'l'},
        {'r'}, {'x'},
        {'j'},
        {'r'}, {'x'},
        {'j'}, {'j'},
        {'r'}, {'x'},
      },
      filetype = 'markdown',
    },
    {
      instruction = 'This diff shows a function that has a bug found during review. The `>=` on line 4 '
        .. 'should be `>` (off-by-one error). Fix it in the diff so the review suggestion is correct.',
      initial_content = {
        'diff --git a/utils.lua b/utils.lua',
        '@@ -10,6 +10,8 @@',
        ' local function paginate(items, page_size, page)',
        '+  if page >= #items then',
        '+    return {}',
        '+  end',
        '   local start = (page - 1) * page_size + 1',
        '   local stop = math.min(start + page_size - 1, #items)',
      },
      initial_cursor = { 4, 0 },
      par = 4,
      hints = {
        'Find the `>=` on line 4 and change it to just `>`.',
        'Move to `>` with `f>`, then `l` to the `=`, then `x` to delete it.',
        'Optimal: `f>` `l` `x` (4 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'diff --git a/utils.lua b/utils.lua',
          '@@ -10,6 +10,8 @@',
          ' local function paginate(items, page_size, page)',
          '+  if page > #items then',
          '+    return {}',
          '+  end',
          '   local start = (page - 1) * page_size + 1',
          '   local stop = math.min(start + page_size - 1, #items)',
        } },
      },
      expected_keystrokes = {
        {'f'}, {'shift', '.'},
        {'l'},
        {'x'},
      },
      filetype = 'diff',
    },
    {
      instruction = 'Add review comments to this code. After line 3, add a comment line: '
        .. '`-- REVIEW: missing nil check for db_result`. After line 6, add: '
        .. '`-- REVIEW: log error before returning`.',
      initial_content = {
        'function fetch_user(id)',
        '  local db_result = db:query("SELECT * FROM users WHERE id = ?", id)',
        '  local user = db_result.rows[1]',
        '  if not user then',
        '    return nil, "not found"',
        '  end',
        '  return user',
        'end',
      },
      initial_cursor = { 3, 0 },
      par = 91,
      hints = {
        'Use `o` to open a line below and type the review comment.',
        'After line 3: `o` then type `-- REVIEW: missing nil check for db_result`, `<Esc>`.',
        'Navigate to line 7 (was line 6), `o`, type `-- REVIEW: log error before returning`, `<Esc>`.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'function fetch_user(id)',
          '  local db_result = db:query("SELECT * FROM users WHERE id = ?", id)',
          '  local user = db_result.rows[1]',
          '  -- REVIEW: missing nil check for db_result',
          '  if not user then',
          '    return nil, "not found"',
          '  end',
          '  -- REVIEW: log error before returning',
          '  return user',
          'end',
        } },
      },
      expected_keystrokes = {
        {'o'},
        {'space'}, {'space'},
        {'-'}, {'-'}, {'space'},
        {'shift', 'r'}, {'shift', 'e'}, {'shift', 'v'}, {'shift', 'i'}, {'shift', 'e'}, {'shift', 'w'}, {'shift', ';'},
        {'space'},
        {'m'}, {'i'}, {'s'}, {'s'}, {'i'}, {'n'}, {'g'},
        {'space'},
        {'n'}, {'i'}, {'l'},
        {'space'},
        {'c'}, {'h'}, {'e'}, {'c'}, {'k'},
        {'space'},
        {'f'}, {'o'}, {'r'},
        {'space'},
        {'d'}, {'b'}, {'shift', '-'}, {'r'}, {'e'}, {'s'}, {'u'}, {'l'}, {'t'},
        {'escape'},
        {'j'}, {'j'}, {'j'},
        {'o'},
        {'space'}, {'space'},
        {'-'}, {'-'}, {'space'},
        {'shift', 'r'}, {'shift', 'e'}, {'shift', 'v'}, {'shift', 'i'}, {'shift', 'e'}, {'shift', 'w'}, {'shift', ';'},
        {'space'},
        {'l'}, {'o'}, {'g'},
        {'space'},
        {'e'}, {'r'}, {'r'}, {'o'}, {'r'},
        {'space'},
        {'b'}, {'e'}, {'f'}, {'o'}, {'r'}, {'e'},
        {'space'},
        {'r'}, {'e'}, {'t'}, {'u'}, {'r'}, {'n'}, {'i'}, {'n'}, {'g'},
        {'escape'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Reorganize this review summary. Move the "Critical" issue (line 4) to the top of '
        .. 'the list (above line 2) so issues are sorted by severity: Critical, Major, Minor.',
      initial_content = {
        '## Review Issues',
        '- [Minor] Inconsistent spacing in config.lua:15',
        '- [Major] No error handling in api.lua:42',
        '- [Critical] SQL injection in query.lua:28',
        '- [Minor] Unused import in utils.lua:3',
      },
      initial_cursor = { 4, 0 },
      par = 5,
      hints = {
        'Cut line 4 and paste it above line 2 to put Critical first.',
        'Use `dd` to cut line 4, then move up to line 2 and `P` to paste above.',
        'Optimal: `dd` `kk` `P` (5 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '## Review Issues',
          '- [Critical] SQL injection in query.lua:28',
          '- [Minor] Inconsistent spacing in config.lua:15',
          '- [Major] No error handling in api.lua:42',
          '- [Minor] Unused import in utils.lua:3',
        } },
      },
      expected_keystrokes = {
        {'d'}, {'d'},
        {'k'}, {'k'},
        {'shift', 'p'},
      },
      filetype = 'markdown',
    },
    {
      instruction = 'Apply the review feedback: the reviewer said to add an early return guard. '
        .. 'Replace the `-- TODO: add guard` comment on line 2 with `if not opts then return end`.',
      initial_content = {
        'function setup(opts)',
        '  -- TODO: add guard',
        '  local width = opts.width or 80',
        '  local height = opts.height or 24',
        '  return create_window(width, height)',
        'end',
      },
      initial_cursor = { 2, 0 },
      par = 33,
      hints = {
        'Select the content of line 2 and replace it with the guard clause.',
        'Use `cc` to change the entire line, then type the replacement.',
        'Optimal: `cc` then type `  if not opts then return end` `<Esc>` (about 33 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'function setup(opts)',
          '  if not opts then return end',
          '  local width = opts.width or 80',
          '  local height = opts.height or 24',
          '  return create_window(width, height)',
          'end',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'c'},
        {'space'}, {'space'},
        {'i'}, {'f'},
        {'space'},
        {'n'}, {'o'}, {'t'},
        {'space'},
        {'o'}, {'p'}, {'t'}, {'s'},
        {'space'},
        {'t'}, {'h'}, {'e'}, {'n'},
        {'space'},
        {'r'}, {'e'}, {'t'}, {'u'}, {'r'}, {'n'},
        {'space'},
        {'e'}, {'n'}, {'d'},
        {'escape'},
      },
      filetype = 'lua',
    },
  },

  keys_introduced = {},
  xp_base = 140,

  summary = {
    text = 'Code review is where all your window, buffer, and navigation skills converge. In practice '
      .. 'you will use splits to see multiple files, quickfix or location lists to step through changes, '
      .. 'and marks to remember spots you want to revisit. The editing patterns you practiced here — '
      .. 'annotating diffs, fixing bugs inline, organizing checklists, and applying feedback — are the '
      .. 'same ones you will use in every pull request review.',
    key_takeaways = {
      'Use checklists to track review progress across multiple files',
      'Add inline review comments with `o` or `O` directly in the code',
      'Fix issues found during review immediately using change commands',
      'Sort review findings by severity so critical issues get attention first',
    },
    next_lesson = '7.12',
  },
}
