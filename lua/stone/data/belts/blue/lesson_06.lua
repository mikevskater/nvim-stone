-- stone/data/belts/blue/lesson_06.lua
-- Lesson 5.6: Substitution Flags — /g, /i, /c, /e, /n

return {
  id = '5.6',
  belt = 5,
  lesson = 6,
  title = 'Substitution Flags',
  belt_name = 'blue',
  estimated_minutes = 5,
  concepts = { 'sub-flag-global', 'sub-flag-case-insensitive', 'sub-flag-confirm', 'sub-flag-suppress-error', 'sub-flag-count' },

  intro = {
    text = 'Substitution flags control HOW replacements happen. You already know `g` (all matches on a '
      .. 'line). Now meet the rest: `i` makes the pattern case-insensitive, so `/error/i` matches '
      .. '"Error", "ERROR", and "error". `c` asks for confirmation at each match — you choose `y` (yes), '
      .. '`n` (no), `a` (all remaining), or `q` (quit). `e` suppresses "pattern not found" errors, '
      .. 'which is useful in scripts. `n` counts matches without replacing anything — a quick way to '
      .. 'audit before committing to changes. Flags combine freely: `gi` means global and '
      .. 'case-insensitive.',
    key_takeaways = {
      '`/g` — replace all matches on each line (not just the first)',
      '`/i` — case-insensitive matching',
      '`/c` — confirm each replacement interactively',
      '`/n` — count matches without replacing (dry run)',
      '`/e` — suppress "pattern not found" errors',
    },
    demo = {
      description = 'Watch the `i` flag match mixed-case patterns in a single substitution.',
      keystrokes = { ':', '%', 's', '/', 't', 'o', 'd', 'o', '/', 'D', 'O', 'N', 'E', '/', 'g', 'i', '<CR>' },
      initial_content = {
        '// TODO: fix login',
        '// todo: add tests',
        '// Todo: update docs',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'Replace all occurrences of "Error" regardless of case (Error, error, ERROR) '
        .. 'with "Warning" across the entire file. Use the `i` flag for case-insensitive matching.',
      initial_content = {
        'logger.info("Caught Error in handler")',
        'logger.debug("error handling started")',
        'logger.fatal("CRITICAL ERROR detected")',
        'logger.info("No issues found")',
      },
      initial_cursor = { 1, 0 },
      par = 22,
      hints = {
        'The `i` flag makes the search case-insensitive.',
        'Combine `g` and `i` flags: `:%s/error/Warning/gi`.',
        'Exact command: `:%s/error/Warning/gi<CR>`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'logger.info("Caught Warning in handler")',
          'logger.debug("Warning handling started")',
          'logger.fatal("CRITICAL Warning detected")',
          'logger.info("No issues found")',
        } },
      },
      expected_keystrokes = {
        {'shift',';'},
        {'shift','5'},
        {'s'},
        {'/'},
        {'e'}, {'r'}, {'r'}, {'o'}, {'r'},
        {'/'},
        {'shift','w'},
        {'a'}, {'r'}, {'n'}, {'i'}, {'n'}, {'g'},
        {'/'},
        {'g'}, {'i'},
        {'enter'},
      },
      filetype = 'python',
    },
    {
      instruction = 'Replace `print` with `log` across the file, but ONLY where it appears as a '
        .. 'standalone word. Use the `g` flag. Hint: use `\\<` and `\\>` for word boundaries.',
      initial_content = {
        'print("starting")',
        'fingerprint = get_fingerprint()',
        'print("done")',
        'blueprint = load_blueprint()',
      },
      initial_cursor = { 1, 0 },
      par = 20,
      hints = {
        'Word boundaries prevent matching "print" inside "fingerprint" or "blueprint".',
        'Use `\\<` and `\\>` to match whole words only.',
        'Exact command: `:%s/\\<print\\>/log/g<CR>`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'log("starting")',
          'fingerprint = get_fingerprint()',
          'log("done")',
          'blueprint = load_blueprint()',
        } },
      },
      expected_keystrokes = {
        {'shift',';'},
        {'shift','5'},
        {'s'},
        {'/'},
        {'\\'},
        {'shift',','},
        {'p'}, {'r'}, {'i'}, {'n'}, {'t'},
        {'\\'},
        {'shift','.'},
        {'/'},
        {'l'}, {'o'}, {'g'},
        {'/'},
        {'g'},
        {'enter'},
      },
      filetype = 'python',
    },
    {
      instruction = 'You want to know how many times `div` appears in this HTML before making changes. '
        .. 'Use the `n` flag to count matches without replacing. Then actually replace all `div` with '
        .. '`section`.',
      initial_content = {
        '<div class="container">',
        '  <div class="row">',
        '    <div class="col">Content</div>',
        '  </div>',
        '</div>',
      },
      initial_cursor = { 1, 0 },
      par = 37,
      hints = {
        'First run `:%s/div/section/gn` to count matches (the `n` flag prevents replacement).',
        'Then run `:%s/div/section/g` to actually perform the replacement.',
        'Full sequence: `:%s/div/section/gn<CR>` then `:%s/div/section/g<CR>`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '<section class="container">',
          '  <section class="row">',
          '    <section class="col">Content</section>',
          '  </section>',
          '</section>',
        } },
      },
      expected_keystrokes = {
        {'shift',';'},
        {'shift','5'},
        {'s'},
        {'/'},
        {'d'}, {'i'}, {'v'},
        {'/'},
        {'s'}, {'e'}, {'c'}, {'t'}, {'i'}, {'o'}, {'n'},
        {'/'},
        {'g'}, {'n'},
        {'enter'},
        {'shift',';'},
        {'shift','5'},
        {'s'},
        {'/'},
        {'d'}, {'i'}, {'v'},
        {'/'},
        {'s'}, {'e'}, {'c'}, {'t'}, {'i'}, {'o'}, {'n'},
        {'/'},
        {'g'},
        {'enter'},
      },
      filetype = 'html',
    },
    {
      instruction = 'This file uses mixed casing for a boolean: `True`, `true`, and `TRUE`. Replace '
        .. 'all variations with `false` using the `gi` flags (global + case-insensitive).',
      initial_content = {
        'enabled = True',
        'verbose = true',
        'DEBUG = TRUE',
        'count = 42',
      },
      initial_cursor = { 1, 0 },
      par = 18,
      hints = {
        'The `i` flag matches regardless of case; `g` replaces all on each line.',
        'Use `:%s/true/false/gi` to catch True, true, and TRUE.',
        'Exact command: `:%s/true/false/gi<CR>`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'enabled = false',
          'verbose = false',
          'DEBUG = false',
          'count = 42',
        } },
      },
      expected_keystrokes = {
        {'shift',';'},
        {'shift','5'},
        {'s'},
        {'/'},
        {'t'}, {'r'}, {'u'}, {'e'},
        {'/'},
        {'f'}, {'a'}, {'l'}, {'s'}, {'e'},
        {'/'},
        {'g'}, {'i'},
        {'enter'},
      },
      filetype = 'python',
    },
    {
      instruction = 'Replace `old_api` with `new_api` across the file. Add the `e` flag to suppress '
        .. 'errors if the pattern is not found on some lines. Use `:%s/old_api/new_api/ge`.',
      initial_content = {
        'import old_api',
        '',
        'client = old_api.connect()',
        'result = old_api.query("SELECT 1")',
        'old_api.close()',
      },
      initial_cursor = { 1, 0 },
      par = 23,
      hints = {
        'The `e` flag prevents an error if a line has no matches.',
        'Combine `g` and `e`: `:%s/old_api/new_api/ge`.',
        'Exact command: `:%s/old_api/new_api/ge<CR>`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'import new_api',
          '',
          'client = new_api.connect()',
          'result = new_api.query("SELECT 1")',
          'new_api.close()',
        } },
      },
      expected_keystrokes = {
        {'shift',';'},
        {'shift','5'},
        {'s'},
        {'/'},
        {'o'}, {'l'}, {'d'},
        {'shift','-'},
        {'a'}, {'p'}, {'i'},
        {'/'},
        {'n'}, {'e'}, {'w'},
        {'shift','-'},
        {'a'}, {'p'}, {'i'},
        {'/'},
        {'g'}, {'e'},
        {'enter'},
      },
      filetype = 'python',
    },
  },

  keys_introduced = { '/g', '/i', '/c', '/e', '/n' },
  xp_base = 100,

  summary = {
    text = 'Flags give you fine-grained control over substitutions. `g` for all matches, `i` for '
      .. 'case-insensitive, `c` for interactive confirmation, `n` for counting without changing, '
      .. 'and `e` for error suppression. Combine them freely — `gci` gives you global, confirmed, '
      .. 'case-insensitive replacement. These flags turn `:s` from a simple find-replace into a '
      .. 'surgical refactoring tool.',
    key_takeaways = {
      '`/gi` — global + case-insensitive is the most common combo',
      '`/n` — count matches first to audit before replacing',
      '`/c` — confirm each change when you need selective control',
      '`/e` — suppress errors in scripts or macros',
    },
    next_lesson = '5.7',
  },
}
