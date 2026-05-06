-- stone/data/belts/blue/lesson_09.lua
-- Lesson 5.9: Advanced Replacement Patterns — \r \u \l \U \L \= submatch()

return {
  id = '5.9',
  belt = 5,
  lesson = 9,
  title = 'Advanced Replacement Patterns',
  belt_name = 'blue',
  estimated_minutes = 7,
  concepts = { 'replacement-newline', 'replacement-case-conversion', 'replacement-expression', 'submatch-function' },

  intro = {
    text = 'Vim\'s replacement side has special sequences that go far beyond simple text insertion. '
      .. '`\\r` inserts a newline (note: in the replacement, `\\n` is a null byte — always use '
      .. '`\\r` for newlines). `\\u` uppercases the next character and `\\l` lowercases it; `\\U` '
      .. 'and `\\L` uppercase or lowercase everything that follows until `\\e` or the end. Most '
      .. 'powerful of all, `\\=` lets you use a Vim expression as the replacement — combined with '
      .. '`submatch()`, you can compute replacements dynamically using any Vimscript logic.',
    key_takeaways = {
      '`\\r` inserts a newline in the replacement (NOT `\\n`)',
      '`\\u` uppercases the next character; `\\U` uppercases everything until `\\e`',
      '`\\l` lowercases the next character; `\\L` lowercases everything until `\\e`',
      '`\\=` evaluates a Vim expression — use `submatch(N)` to reference groups',
    },
    demo = {
      description = 'Watch \\u capitalize the first letter of each replacement.',
      keystrokes = { ':', '%s/', '\\v(\\w+)_handler', '/', '\\u\\1Handler', '/', 'g', '<CR>' },
      initial_content = {
        'local click_handler = nil',
        'local submit_handler = nil',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'Split a comma-separated list into separate lines by replacing each `, ` with a '
        .. 'newline. Remember: use `\\r` for newlines in the replacement. '
        .. 'Run: `:%s/, /\\r/g`',
      initial_content = {
        'apple, banana, cherry, date, elderberry',
      },
      initial_cursor = { 1, 0 },
      par = 12,
      hints = {
        'Search for `, ` (comma space) and replace with a newline.',
        'In Vim replacements, `\\r` produces a newline — `\\n` would insert a null byte.',
        'Full command: `:%s/, /\\r/g`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'apple',
          'banana',
          'cherry',
          'date',
          'elderberry',
        } },
      },
      expected_keystrokes = {
        {'shift',';'},
        {'shift','5'},
        {'s'},
        {'/'},
        {','},
        {'space'},
        {'/'},
        {'\\'}, {'r'},
        {'/'},
        {'g'},
        {'enter'},
      },
      filetype = 'text',
    },
    {
      instruction = 'Uppercase the first letter of each word after an underscore to convert '
        .. '`snake_case` variable names to `camelCase`. Remove the underscores too. '
        .. 'Run: `:%s/_(\\w)/\\u\\1/g`'
        .. ' — note: this uses default magic mode where `\\(\\)` captures.',
      initial_content = {
        'local user_name = "alice"',
        'local max_retry_count = 3',
        'local is_valid_input = true',
        'local get_default_value = nil',
      },
      initial_cursor = { 1, 0 },
      par = 18,
      hints = {
        'Match underscore followed by a letter: `_\\(\\w\\)` captures the letter after `_`.',
        '`\\u\\1` replaces with the captured letter, uppercased.',
        'Full command: `:%s/_\\(\\w\\)/\\u\\1/g`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local userName = "alice"',
          'local maxRetryCount = 3',
          'local isValidInput = true',
          'local getDefaultValue = nil',
        } },
      },
      expected_keystrokes = {
        {'shift',';'},
        {'shift','5'},
        {'s'},
        {'/'},
        {'shift','-'},
        {'\\'},
        {'shift','9'},
        {'\\'},
        {'w'},
        {'\\'},
        {'shift','0'},
        {'/'},
        {'\\'},
        {'u'},
        {'\\'},
        {'1'},
        {'/'},
        {'g'},
        {'enter'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Convert all-caps constant names to lowercase using `\\L`. '
        .. 'Run: `:%s/\\v([A-Z]{2,}_?[A-Z]*)/\\L\\1/g`'
        .. ' — or more simply target lines with: `:%s/\\v<[A-Z_]{2,}>/\\L&/g`',
      initial_content = {
        'local MAX_CONNECTIONS = 100',
        'local DEFAULT_TIMEOUT = 30',
        'local API_BASE_URL = "/v1"',
      },
      initial_cursor = { 1, 0 },
      par = 25,
      hints = {
        '`\\L` lowercases everything that follows in the replacement.',
        '`&` means the entire match, so `\\L&` lowercases the whole matched text.',
        'Full command: `:%s/\\v<[A-Z_]{2,}>/\\L&/g`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local max_connections = 100',
          'local default_timeout = 30',
          'local api_base_url = "/v1"',
        } },
      },
      expected_keystrokes = {
        {'shift',';'},
        {'shift','5'},
        {'s'},
        {'/'},
        {'\\'}, {'v'},
        {'shift',','},
        {'['},
        {'shift','a'},
        {'-'},
        {'shift','z'},
        {'shift','-'},
        {']'},
        {'shift','['},
        {'2'},
        {','},
        {'shift',']'},
        {'shift','.'},
        {'/'},
        {'\\'},
        {'shift','l'},
        {'shift','7'},
        {'/'},
        {'g'},
        {'enter'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Use `\\=` with `submatch()` to compute a replacement. Double every number '
        .. 'in the buffer. `\\=` switches to expression mode where you can do math. '
        .. 'Run: `:%s/\\d\\+/\\=submatch(0)*2/g`',
      initial_content = {
        'width: 10',
        'height: 25',
        'padding: 4',
        'margin: 8',
      },
      initial_cursor = { 1, 0 },
      par = 24,
      hints = {
        '`\\=` in the replacement means "evaluate the following as a Vim expression".',
        '`submatch(0)` returns the full match as a string; multiplying coerces to number.',
        'Full command: `:%s/\\d\\+/\\=submatch(0)*2/g`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'width: 20',
          'height: 50',
          'padding: 8',
          'margin: 16',
        } },
      },
      expected_keystrokes = {
        {'shift',';'},
        {'shift','5'},
        {'s'},
        {'/'},
        {'\\'}, {'d'},
        {'\\'},
        {'shift','='},
        {'/'},
        {'\\'},
        {'='},
        {'s'}, {'u'}, {'b'}, {'m'}, {'a'}, {'t'}, {'c'}, {'h'},
        {'shift','9'},
        {'0'},
        {'shift','0'},
        {'shift','8'},
        {'2'},
        {'/'},
        {'g'},
        {'enter'},
      },
      filetype = 'css',
    },
    {
      instruction = 'Use `\\=` with `line(".")` to add line numbers to each line. Replace the '
        .. 'start of each line with `N: ` where N is the line number. '
        .. 'Run: `:%s/^/\\=line(".") .. ": "/`',
      initial_content = {
        'def initialize():',
        '    load_config()',
        '    connect_db()',
        '    start_server()',
      },
      initial_cursor = { 1, 0 },
      par = 27,
      hints = {
        '`^` matches the start of every line. The replacement inserts text before the line.',
        '`\\=` lets you use Vim expressions. `line(".")` returns the current line number.',
        'Full command: `:%s/^/\\=line(".") .. ": "/`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '1: def initialize():',
          '2:     load_config()',
          '3:     connect_db()',
          '4:     start_server()',
        } },
      },
      expected_keystrokes = {
        {'shift',';'},
        {'shift','5'},
        {'s'},
        {'/'},
        {'shift','6'},
        {'/'},
        {'\\'},
        {'='},
        {'l'}, {'i'}, {'n'}, {'e'},
        {'shift','9'},
        {'shift','\''},
        {'.'},
        {'shift','\''},
        {'shift','0'},
        {'space'},
        {'.'}, {'.'},
        {'space'},
        {'shift','\''},
        {'shift',';'},
        {'space'},
        {'shift','\''},
        {'/'},
        {'enter'},
      },
      filetype = 'python',
    },
  },

  keys_introduced = { '\\r', '\\u', '\\l', '\\U', '\\L', '\\=', 'submatch()' },
  xp_base = 120,

  summary = {
    text = 'Advanced replacement patterns unlock the full power of Vim\'s substitute command. '
      .. '`\\r` splits lines, `\\u` and `\\U` fix capitalization, and `\\=` with `submatch()` '
      .. 'lets you compute replacements with arbitrary Vimscript — from simple math to string '
      .. 'manipulation. Combined with capture groups from the previous lesson, you can handle '
      .. 'virtually any text transformation without leaving Vim.',
    key_takeaways = {
      '`\\r` for newlines in replacements — never `\\n`',
      '`\\u`/`\\l` for single character case, `\\U`/`\\L` for runs until `\\e`',
      '`\\=submatch(0)*2` to compute replacements with math or logic',
      'Combine `\\=` with `line(".")`, `len()`, or any Vimscript function',
    },
    next_lesson = '5.10',
  },
}
