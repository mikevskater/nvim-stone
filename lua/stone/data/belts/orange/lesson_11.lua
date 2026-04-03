-- stone/data/belts/orange/lesson_11.lua
-- Lesson 3.11: Combining Everything — ci" da{ yi( gUiw >ap

return {
  id = '3.11',
  belt = 3,
  lesson = 11,
  title = 'Combining Everything',
  belt_name = 'orange',
  estimated_minutes = 5,
  concepts = { 'operator-text-object-combos', 'composable-editing' },

  intro = {
    text = 'Every operator you know (`c`, `d`, `y`, `gU`, `>`) combines with every text object '
      .. 'and motion you know. This is the composability that makes Vim so powerful: learn 5 operators '
      .. 'and 10 text objects and you have 50 commands. In this lesson you will chain operators with '
      .. 'text objects in realistic editing scenarios — changing quoted strings with `ci"`, deleting '
      .. 'code blocks with `da{`, uppercasing words with `gUiw`, and indenting paragraphs with `>ap`.',
    key_takeaways = {
      '`ci"` changes the contents inside double quotes without touching the quotes',
      '`da{` deletes a `{...}` block including the braces',
      '`yi(` yanks everything inside parentheses',
      '`gUiw` uppercases the word under the cursor',
      '`>ap` indents a paragraph (block of non-blank lines)',
    },
  },

  exercises = {
    {
      instruction = 'The API endpoint URL needs updating. Your cursor is inside the quoted string '
        .. 'on line 2. Use `ci"` to change the URL to `/api/v2/users` without touching the quotes.',
      initial_content = {
        'const config = {',
        '  endpoint: "/api/v1/accounts",',
        '  timeout: 5000,',
        '};',
      },
      initial_cursor = { 2, 16 },
      par = 18,
      hints = {
        'You need to replace just the text between the double quotes.',
        '`ci"` deletes everything inside the nearest double quotes and enters Insert mode.',
        'Optimal: `ci"/api/v2/users<Esc>` (18 keystrokes: c, i, ", then 14 chars, Esc)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'const config = {',
          '  endpoint: "/api/v2/users",',
          '  timeout: 5000,',
          '};',
        } },
      },
      filetype = 'javascript',
    },
    {
      instruction = 'The `debug_log` function is no longer needed. Your cursor is inside '
        .. 'the function body on line 7. Use `da{` to delete the entire brace block — '
        .. 'since the braces span multiple lines, Vim removes all four lines at once.',
      initial_content = {
        'fn process_request(req: &Request) -> Response {',
        '    validate(req);',
        '    handle(req)',
        '}',
        '',
        'fn debug_log(msg: &str) {',
        '    eprintln!("[DEBUG] {}", msg);',
        '    log_to_file(msg);',
        '}',
        '',
        'fn send_response(res: Response) {',
        '    res.send();',
        '}',
      },
      initial_cursor = { 7, 4 },
      par = 3,
      hints = {
        '`da{` deletes the curly brace block including the braces themselves.',
        'When braces span multiple lines, Vim operates linewise — deleting entire lines.',
        'Optimal: `da{` (3 keystrokes: d, a, {) removes lines 6-9 entirely.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'fn process_request(req: &Request) -> Response {',
          '    validate(req);',
          '    handle(req)',
          '}',
          '',
          '',
          'fn send_response(res: Response) {',
          '    res.send();',
          '}',
        } },
      },
      filetype = 'rust',
    },
    {
      instruction = 'The constant name `max_retries` should be UPPERCASED to follow convention. '
        .. 'Your cursor is on the "m" of "max_retries" on line 1. Use `gUiW` to uppercase the '
        .. 'entire WORD (including the underscore).',
      initial_content = {
        'max_retries = 5',
        'timeout_ms = 3000',
        'base_url = "https://api.example.com"',
      },
      initial_cursor = { 1, 0 },
      par = 4,
      hints = {
        '`gU` is the uppercase operator — it needs a motion or text object.',
        '`iW` targets the inner WORD (non-blank sequence including underscores).',
        'Optimal: `gUiW` (4 keystrokes: g, U, i, W)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'MAX_RETRIES = 5',
          'timeout_ms = 3000',
          'base_url = "https://api.example.com"',
        } },
      },
      filetype = 'python',
    },
    {
      instruction = 'The function body needs one more level of indentation. Your cursor is on line 2. '
        .. 'Use `>ip` to indent the inner paragraph (all contiguous non-blank lines).',
      initial_content = {
        'def calculate_discount(price, membership):',
        'base = price * 0.10',
        'if membership == "gold":',
        '    base *= 2',
        'return price - base',
        '',
        'def apply_tax(total):',
        '    return total * 1.08',
      },
      initial_cursor = { 2, 0 },
      par = 3,
      hints = {
        '`>` is the indent operator — combine it with a text object to indent multiple lines.',
        '`ip` selects the inner paragraph — all consecutive non-blank lines around the cursor.',
        'Optimal: `>ip` (3 keystrokes: >, i, p) indents lines 1-5 as one paragraph.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '    def calculate_discount(price, membership):',
          '    base = price * 0.10',
          '    if membership == "gold":',
          '        base *= 2',
          '    return price - base',
          '',
          'def apply_tax(total):',
          '    return total * 1.08',
        } },
      },
      filetype = 'python',
    },
  },

  keys_introduced = { 'ci"', 'da{', 'yi(', 'gUiw', '>ap' },
  xp_base = 120,

  summary = {
    text = 'You have seen how operators and text objects combine freely. Every new operator you learn '
      .. 'multiplies with every text object you already know. This composability is the heart of Vim\'s '
      .. 'editing model — a small vocabulary of commands produces a huge range of actions.',
    key_takeaways = {
      '`ci"` and `ci\'` are the fastest way to replace string contents',
      '`da{` removes an entire code block in one command',
      '`gUiw` / `guiw` toggle case on a word without selecting it first',
      '`>ip` indents a whole paragraph — much faster than `>>` on each line',
    },
    next_lesson = '3.12',
  },
}
