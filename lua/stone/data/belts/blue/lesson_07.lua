-- stone/data/belts/blue/lesson_07.lua
-- Lesson 5.7: Regex Patterns & Very Magic — \v \V \< \> \d \w \s

return {
  id = '5.7',
  belt = 5,
  lesson = 7,
  title = 'Regex Patterns & Very Magic',
  belt_name = 'blue',
  estimated_minutes = 6,
  concepts = { 'very-magic-mode', 'very-nomagic-mode', 'word-boundaries', 'regex-character-classes' },

  intro = {
    text = 'Vim regex can feel clunky because many metacharacters need backslash escaping by default. '
      .. 'The `\\v` (very magic) flag fixes this: after `\\v`, every ASCII character except letters, '
      .. 'digits, and underscore has special meaning — so `(`, `|`, `+`, `{` all work like you\'d '
      .. 'expect in PCRE. Conversely, `\\V` (very nomagic) makes everything literal — perfect for '
      .. 'searching strings that contain dots or brackets. You also have character classes like '
      .. '`\\d` (digit), `\\w` (word character), `\\s` (whitespace), and word boundaries `\\<` and '
      .. '`\\>` to match whole words only.',
    key_takeaways = {
      '`\\v` enables very magic mode — parentheses, pipes, and quantifiers work without escaping',
      '`\\V` enables very nomagic mode — everything is literal except backslash',
      '`\\<` and `\\>` match word boundaries (beginning and end of a word)',
      '`\\d` matches digits, `\\w` matches word characters, `\\s` matches whitespace',
    },
    demo = {
      description = 'Watch \\v simplify a regex that matches function calls with arguments.',
      keystrokes = { ':', '%s/', '\\v(get|set)(\\w+)\\(/', '\\1_\\2(/', '<CR>' },
      initial_content = {
        'getValue(x)',
        'setValue(y)',
        'deleteItem(z)',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'Use very magic mode (`\\v`) to replace all `log(...)` calls with `debug(...)`. '
        .. 'The pattern needs to match `log(` followed by any word characters and then `)`. '
        .. 'Run: `:%s/\\vlog\\((\\w+)\\)/debug(\\1)/g`',
      initial_content = {
        'function process(data)',
        '  log(data)',
        '  local result = transform(data)',
        '  log(result)',
        '  return result',
        'end',
      },
      initial_cursor = { 1, 0 },
      par = 31,
      hints = {
        'You need a substitution with \\v to avoid escaping parentheses.',
        'The pattern is `\\vlog\\((\\w+)\\)` — \\v lets you use ( ) without extra backslashes.',
        'Full command: `:%s/\\vlog\\((\\w+)\\)/debug(\\1)/g`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'function process(data)',
          '  debug(data)',
          '  local result = transform(data)',
          '  debug(result)',
          '  return result',
          'end',
        } },
      },
      expected_keystrokes = {
        {'shift',';'},
        {'shift','5'},
        {'s'},
        {'/'},
        {'\\'}, {'v'},
        {'l'}, {'o'}, {'g'},
        {'\\'},
        {'shift','9'},
        {'shift','9'},
        {'\\'},
        {'w'},
        {'shift','='},
        {'shift','0'},
        {'\\'},
        {'shift','0'},
        {'/'},
        {'d'}, {'e'}, {'b'}, {'u'}, {'g'},
        {'shift','9'},
        {'\\'},
        {'1'},
        {'shift','0'},
        {'/'},
        {'g'},
        {'enter'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Use word boundaries to replace the word `id` without affecting `grid` or `hidden`. '
        .. 'Run: `:%s/\\<id\\>/identifier/g`',
      initial_content = {
        'local id = get_record()',
        'local grid = build_grid(id)',
        'local hidden = is_hidden(id)',
      },
      initial_cursor = { 1, 0 },
      par = 24,
      hints = {
        'Without word boundaries, searching for `id` would match inside `grid` and `hidden`.',
        '`\\<` matches the start of a word, `\\>` matches the end.',
        'Full command: `:%s/\\<id\\>/identifier/g`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local identifier = get_record()',
          'local grid = build_grid(identifier)',
          'local hidden = is_hidden(identifier)',
        } },
      },
      expected_keystrokes = {
        {'shift',';'},
        {'shift','5'},
        {'s'},
        {'/'},
        {'\\'},
        {'shift',','},
        {'i'}, {'d'},
        {'\\'},
        {'shift','.'},
        {'/'},
        {'i'}, {'d'}, {'e'}, {'n'}, {'t'}, {'i'}, {'f'}, {'i'}, {'e'}, {'r'},
        {'/'},
        {'g'},
        {'enter'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Use `\\d\\+` to match sequences of digits. Replace all bare numbers with '
        .. 'the string `NUM`. Run: `:%s/\\d\\+/NUM/g`',
      initial_content = {
        'local port = 8080',
        'local timeout = 300',
        'local max_retries = 5',
        'local host = "192.168.1.100"',
      },
      initial_cursor = { 1, 0 },
      par = 15,
      hints = {
        '`\\d` matches a single digit, `\\+` means one or more.',
        'The command applies to all lines with `%` and all matches per line with `g`.',
        'Full command: `:%s/\\d\\+/NUM/g`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local port = NUM',
          'local timeout = NUM',
          'local max_retries = NUM',
          'local host = "NUM.NUM.NUM.NUM"',
        } },
      },
      expected_keystrokes = {
        {'shift',';'},
        {'shift','5'},
        {'s'},
        {'/'},
        {'\\'},
        {'d'},
        {'\\'},
        {'shift','='},
        {'/'},
        {'shift','n'}, {'shift','u'}, {'shift','m'},
        {'/'},
        {'g'},
        {'enter'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Use `\\V` (very nomagic) to search for and replace the literal string `config.get()` '
        .. 'with `settings.read()`. The dots and parentheses are literal. '
        .. 'Run: `:%s/\\Vconfig.get()/settings.read()/g`',
      initial_content = {
        'local theme = config.get()',
        'local lang = config.get()',
        'print("loaded " .. tostring(config.get()))',
      },
      initial_cursor = { 1, 0 },
      par = 37,
      hints = {
        'Without \\V, the dot matches any character and parentheses are special.',
        '\\V makes everything literal — dots are dots, parens are parens.',
        'Full command: `:%s/\\Vconfig.get()/settings.read()/g`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local theme = settings.read()',
          'local lang = settings.read()',
          'print("loaded " .. tostring(settings.read()))',
        } },
      },
      expected_keystrokes = {
        {'shift',';'},
        {'shift','5'},
        {'s'},
        {'/'},
        {'\\'},
        {'shift','v'},
        {'c'}, {'o'}, {'n'}, {'f'}, {'i'}, {'g'},
        {'.'},
        {'g'}, {'e'}, {'t'},
        {'shift','9'}, {'shift','0'},
        {'/'},
        {'s'}, {'e'}, {'t'}, {'t'}, {'i'}, {'n'}, {'g'}, {'s'},
        {'.'},
        {'r'}, {'e'}, {'a'}, {'d'},
        {'shift','9'}, {'shift','0'},
        {'/'},
        {'g'},
        {'enter'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Use `\\v` with `\\s+` to collapse multiple spaces into a single space on all lines. '
        .. 'Run: `:%s/\\v\\s{2,}/ /g`',
      initial_content = {
        'name:   Alice    Johnson',
        'role:  Senior   Engineer',
        'team:    Platform  Services',
      },
      initial_cursor = { 1, 0 },
      par = 17,
      hints = {
        '`\\s` matches any whitespace character. `{2,}` means two or more occurrences.',
        'With `\\v`, you don\'t need to escape the curly braces.',
        'Full command: `:%s/\\v\\s{2,}/ /g`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'name: Alice Johnson',
          'role: Senior Engineer',
          'team: Platform Services',
        } },
      },
      expected_keystrokes = {
        {'shift',';'},
        {'shift','5'},
        {'s'},
        {'/'},
        {'\\'}, {'v'},
        {'\\'}, {'s'},
        {'shift','['},
        {'2'},
        {','},
        {'shift',']'},
        {'/'},
        {'space'},
        {'/'},
        {'g'},
        {'enter'},
      },
      filetype = 'text',
    },
  },

  keys_introduced = { '\\v', '\\V', '\\<', '\\>', '\\d', '\\w', '\\s' },
  xp_base = 120,

  summary = {
    text = 'Very magic mode (`\\v`) makes Vim regex feel like standard regex — use it whenever your '
      .. 'pattern has groups, alternation, or quantifiers. Very nomagic (`\\V`) is perfect for '
      .. 'literal searches of strings containing dots, brackets, or parens. Word boundaries '
      .. '`\\<` and `\\>` prevent false matches inside longer words, and `\\d`, `\\w`, `\\s` give '
      .. 'you concise character classes for common patterns.',
    key_takeaways = {
      '`\\v` for complex patterns — avoids backslash hell with groups and quantifiers',
      '`\\V` for literal strings — dots and parens match themselves',
      '`\\<word\\>` to match whole words only',
      '`\\d`, `\\w`, `\\s` for digits, word characters, and whitespace',
    },
    next_lesson = '5.8',
  },
}
