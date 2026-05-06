-- stone/data/belts/blue/lesson_05.lua
-- Lesson 5.5: Range-Scoped Substitution — :%s, :1,10s, :'<,'>s, :.,$s, :.+1,.+5s

return {
  id = '5.5',
  belt = 5,
  lesson = 5,
  title = 'Range-Scoped Substitution',
  belt_name = 'blue',
  estimated_minutes = 5,
  concepts = { 'substitute-file-range', 'substitute-line-range', 'substitute-visual-range', 'substitute-relative-range' },

  intro = {
    text = 'By default, `:s` only operates on the current line. To substitute across multiple lines, '
      .. 'you prefix a range. `:%s/old/new/g` applies to every line in the file (`%` means "entire '
      .. 'file"). `:1,10s/old/new/g` targets lines 1 through 10. `:.,$s/old/new/g` means from the '
      .. 'current line (`.`) to the last line (`$`). You can even use relative offsets: '
      .. '`:.,.+4s/old/new/g` covers the current line and the next four. After visually selecting lines, '
      .. "`:'<,'>s/old/new/g` scopes the substitution to your selection. Ranges unlock the real "
      .. 'power of substitution.',
    key_takeaways = {
      '`:%s` applies to the entire file — the most common range',
      '`:1,10s` applies to a specific line range (lines 1 through 10)',
      '`:.,$s` applies from the current line to end of file',
      '`:.,.+Ns` applies to the current line and the next N lines',
    },
    demo = {
      description = 'Watch :%s replace a variable name across an entire file.',
      keystrokes = { ':', '%', 's', '/', 'c', 'n', 't', '/', 'c', 'o', 'u', 'n', 't', '/', 'g', '<CR>' },
      initial_content = {
        'local cnt = 0',
        'cnt = cnt + 1',
        'print(cnt)',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'Rename the variable `tmp` to `result` across the entire file using `:%s`.',
      initial_content = {
        'function transform(data)',
        '  local tmp = {}',
        '  for i, v in ipairs(data) do',
        '    tmp[i] = v * 2',
        '  end',
        '  return tmp',
        'end',
      },
      initial_cursor = { 1, 0 },
      par = 17,
      hints = {
        'The `%` range means every line in the file.',
        'Use `:%s/tmp/result/g` to replace all occurrences across all lines.',
        'Exact command: `:%s/tmp/result/g<CR>`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'function transform(data)',
          '  local result = {}',
          '  for i, v in ipairs(data) do',
          '    result[i] = v * 2',
          '  end',
          '  return result',
          'end',
        } },
      },
      expected_keystrokes = {
        {'shift',';'},
        {'shift','5'},
        {'s'},
        {'/'},
        {'t'}, {'m'}, {'p'},
        {'/'},
        {'r'}, {'e'}, {'s'}, {'u'}, {'l'}, {'t'},
        {'/'},
        {'g'},
        {'enter'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Replace `var` with `let` only on lines 2 through 4. Leave line 1 and line 5 unchanged.',
      initial_content = {
        'var server = "production";',
        'var host = "localhost";',
        'var port = 3000;',
        'var debug = true;',
        'var env = "staging";',
      },
      initial_cursor = { 1, 0 },
      par = 16,
      hints = {
        'Use a line range before the `s` command to restrict the scope.',
        'The range `:2,4s` applies only to lines 2, 3, and 4.',
        'Exact command: `:2,4s/var/let/g<CR>`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'var server = "production";',
          'let host = "localhost";',
          'let port = 3000;',
          'let debug = true;',
          'var env = "staging";',
        } },
      },
      expected_keystrokes = {
        {'shift',';'},
        {'2'},
        {','},
        {'4'},
        {'s'},
        {'/'},
        {'v'}, {'a'}, {'r'},
        {'/'},
        {'l'}, {'e'}, {'t'},
        {'/'},
        {'g'},
        {'enter'},
      },
      filetype = 'javascript',
    },
    {
      instruction = 'Your cursor is on line 3. Replace `error` with `warning` from the current line '
        .. 'to the end of the file using `:.,$s`.',
      initial_content = {
        'log("error: startup failed")',
        'log("error: config missing")',
        'log("error: timeout exceeded")',
        'log("error: connection lost")',
        'log("error: disk full")',
      },
      initial_cursor = { 3, 0 },
      par = 22,
      hints = {
        '`.` means the current line, `$` means the last line of the file.',
        'Use `:.,$s/error/warning/g` to substitute from line 3 to the end.',
        'Exact command: `:.,$s/error/warning/g<CR>`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'log("error: startup failed")',
          'log("error: config missing")',
          'log("warning: timeout exceeded")',
          'log("warning: connection lost")',
          'log("warning: disk full")',
        } },
      },
      expected_keystrokes = {
        {'shift',';'},
        {'.'},
        {','},
        {'shift','4'},
        {'s'},
        {'/'},
        {'e'}, {'r'}, {'r'}, {'o'}, {'r'},
        {'/'},
        {'w'}, {'a'}, {'r'}, {'n'}, {'i'}, {'n'}, {'g'},
        {'/'},
        {'g'},
        {'enter'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Your cursor is on line 2. Replace `px` with `rem` on the current line and the '
        .. 'next 2 lines (lines 2-4) using a relative range `:.,.+2s`.',
      initial_content = {
        '.header { font-size: 24px; }',
        '.title { font-size: 18px; }',
        '.body { font-size: 16px; }',
        '.caption { font-size: 12px; }',
        '.footer { font-size: 14px; }',
      },
      initial_cursor = { 2, 0 },
      par = 17,
      hints = {
        'Relative ranges use `.` for the current line and `.+N` for N lines below.',
        'Use `:.,.+2s/px/rem/g` to cover lines 2, 3, and 4.',
        'Exact command: `:.,.+2s/px/rem/g<CR>`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '.header { font-size: 24px; }',
          '.title { font-size: 18rem; }',
          '.body { font-size: 16rem; }',
          '.caption { font-size: 12rem; }',
          '.footer { font-size: 14px; }',
        } },
      },
      expected_keystrokes = {
        {'shift',';'},
        {'.'},
        {','},
        {'.'},
        {'shift','='},
        {'2'},
        {'s'},
        {'/'},
        {'p'}, {'x'},
        {'/'},
        {'r'}, {'e'}, {'m'},
        {'/'},
        {'g'},
        {'enter'},
      },
      filetype = 'css',
    },
    {
      instruction = 'Replace all `self.data` with `self.items` across the entire file. There are '
        .. 'occurrences on multiple lines.',
      initial_content = {
        'class Store:',
        '    def __init__(self):',
        '        self.data = []',
        '',
        '    def add(self, item):',
        '        self.data.append(item)',
        '',
        '    def count(self):',
        '        return len(self.data)',
      },
      initial_cursor = { 1, 0 },
      par = 28,
      hints = {
        'Use `%` to target the entire file.',
        'Escape the dot in the search pattern or it will match any character.',
        'Exact command: `:%s/self\\.data/self.items/g<CR>` (28 keystrokes with escaped dot)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'class Store:',
          '    def __init__(self):',
          '        self.items = []',
          '',
          '    def add(self, item):',
          '        self.items.append(item)',
          '',
          '    def count(self):',
          '        return len(self.items)',
        } },
      },
      expected_keystrokes = {
        {'shift',';'},
        {'shift','5'},
        {'s'},
        {'/'},
        {'s'}, {'e'}, {'l'}, {'f'},
        {'\\'},
        {'.'},
        {'d'}, {'a'}, {'t'}, {'a'},
        {'/'},
        {'s'}, {'e'}, {'l'}, {'f'},
        {'.'},
        {'i'}, {'t'}, {'e'}, {'m'}, {'s'},
        {'/'},
        {'g'},
        {'enter'},
      },
      filetype = 'python',
    },
  },

  keys_introduced = { ':%s', ':1,10s', ':\'<,\'>s', ':.,$s', ':.+1,.+5s' },
  xp_base = 100,

  summary = {
    text = 'Ranges transform `:s` from a single-line tool into a precision scalpel for your entire file. '
      .. '`%` for everything, explicit line numbers for exact control, `.` and `$` for relative '
      .. 'positioning, and visual selection for interactive scoping. Combine these with the `g` flag '
      .. 'and you can reshape code across any scope in seconds.',
    key_takeaways = {
      '`:%s/old/new/g` — replace in entire file (most common)',
      '`:N,Ms/old/new/g` — replace in line range N to M',
      '`:.,$s/old/new/g` — from current line to end of file',
      '`:.,.+Ns/old/new/g` — current line plus next N lines',
    },
    next_lesson = '5.6',
  },
}
