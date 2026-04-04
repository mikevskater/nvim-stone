-- stone/data/belts/master/lesson_01.lua
-- Lesson 12.1: Thinking in Operators

return {
  id = '12.1',
  belt = 12,
  lesson = 1,
  title = 'Thinking in Operators',
  belt_name = 'master',
  estimated_minutes = 10,
  concepts = { 'operator-motion-compose', 'case-operators', 'indent-operators', 'text-objects-advanced' },

  intro = {
    text = 'Vim\'s editing language is built on composability: every operator can pair with every motion '
      .. 'or text object. Most users memorize a handful of combos like `diw` or `ci"`, but the real '
      .. 'power comes from thinking in operators. Once you internalize that `gU` (uppercase), `>` '
      .. '(indent), and `g~` (swap case) are operators just like `d` and `c`, you can compose edits '
      .. 'you\'ve never explicitly practiced.',
    key_takeaways = {
      'Operators (`d`, `c`, `y`, `>`, `<`, `gU`, `gu`, `g~`) all follow the same grammar',
      'Any operator + any motion/text-object = a valid edit',
      '`gUiw` uppercases a word, `>ap` indents a paragraph, `g~i"` swaps case inside quotes',
      'Text objects like `i{`, `a"`, `ip` work with every operator, not just `d` and `c`',
      'Thinking in operators means you never need to select-then-act — just speak the edit',
    },
    demo = {
      description = 'Watch how `gUiw` uppercases a word without leaving Normal mode.',
      keystrokes = { 'g', 'U', 'i', 'w' },
      initial_content = {
        'local status = "pending"',
        'local priority = "high"',
      },
      initial_cursor = { 1, 15 },
    },
  },

  exercises = {
    {
      instruction = 'The variable name `max_retries` on line 3 should be uppercased to signal it is a '
        .. 'constant. Use `gU` with a text object to uppercase the word `max_retries` without changing '
        .. 'anything else.',
      initial_content = {
        '-- Configuration constants',
        'local timeout_ms = 5000',
        'local max_retries = 3',
        'local buffer_size = 1024',
      },
      initial_cursor = { 3, 6 },
      par = 4,
      hints = {
        '`gU` is the uppercase operator — it needs a motion or text object to act on.',
        '`iw` selects the inner word under the cursor.',
        'Type `gUiw` to uppercase `max_retries` in place.',
      },
      validation = {
        {
          type = 'buffer_match',
          expected = {
            '-- Configuration constants',
            'local timeout_ms = 5000',
            'local MAX_RETRIES = 3',
            'local buffer_size = 1024',
          },
        },
      },
      filetype = 'lua',
    },
    {
      instruction = 'The body of the `if` block (lines 3-4) needs one more level of indentation. '
        .. 'Use the `>` operator with a motion to indent both lines inside the braces.',
      initial_content = {
        'fn process_request(req: &Request) -> Response {',
        '    if req.is_valid() {',
        '    let data = req.parse();',
        '    send_response(data)',
        '    }',
        '}',
      },
      initial_cursor = { 3, 0 },
      par = 3,
      hints = {
        '`>` is the indent operator — combine it with a motion that covers both lines.',
        '`>j` indents the current line and the next line.',
        'Place cursor on line 3 and type `>j` to indent lines 3 and 4.',
      },
      validation = {
        {
          type = 'buffer_match',
          expected = {
            'fn process_request(req: &Request) -> Response {',
            '    if req.is_valid() {',
            '        let data = req.parse();',
            '        send_response(data)',
            '    }',
            '}',
          },
        },
      },
      filetype = 'rust',
    },
    {
      instruction = 'Yank (copy) the entire content of the parentheses on line 2 using `yi(`, then '
        .. 'replace the arguments inside the parentheses on line 5 by using `vi(p` to paste over them.',
      initial_content = {
        '-- Copy the function signature arguments',
        'local function create_user(name, email, role)',
        '  -- implementation',
        'end',
        'local function update_user(id)',
        '  -- implementation',
        'end',
      },
      initial_cursor = { 2, 30 },
      par = 8,
      hints = {
        '`yi(` yanks the text inside the parentheses without the parens themselves.',
        'Move to line 5 and position your cursor inside the parentheses.',
        'Use `yi(` on line 2, then `5G` to go to line 5, then `vi(p` to select inside parens and paste.',
      },
      validation = {
        {
          type = 'buffer_match',
          expected = {
            '-- Copy the function signature arguments',
            'local function create_user(name, email, role)',
            '  -- implementation',
            'end',
            'local function update_user(name, email, role)',
            '  -- implementation',
            'end',
          },
        },
      },
      filetype = 'lua',
    },
    {
      instruction = 'The string on line 2 inside double quotes should have its case swapped (uppercase '
        .. 'becomes lowercase, lowercase becomes uppercase). Use `g~` with a text object targeting '
        .. 'the content inside the quotes.',
      initial_content = {
        '# HTTP headers often need case conversion',
        'header_name = "Content-Type"',
        'print(f"Header: {header_name}")',
      },
      initial_cursor = { 2, 16 },
      par = 4,
      hints = {
        '`g~` is the swap-case operator — it toggles each character\'s case.',
        '`i"` selects the text inside the double quotes.',
        'Type `g~i"` to swap the case of `Content-Type` to `cONTENT-tYPE`.',
      },
      validation = {
        {
          type = 'buffer_match',
          expected = {
            '# HTTP headers often need case conversion',
            'header_name = "cONTENT-tYPE"',
            'print(f"Header: {header_name}")',
          },
        },
      },
      filetype = 'python',
    },
  },

  keys_introduced = { 'gU', 'gu', 'g~', '>_motion', '<_motion', 'yi(', 'vi(' },
  xp_base = 145,

  summary = {
    text = 'Every Vim operator follows the same grammar: `operator` + `motion` or `text-object`. '
      .. 'Once you stop thinking of `gU`, `>`, and `g~` as exotic commands and start treating them '
      .. 'as regular operators, you unlock hundreds of edits from a small set of building blocks. '
      .. 'The key insight: you already know all the motions — now just pair them with every operator.',
    key_takeaways = {
      '`gUiw` / `guiw` / `g~iw` change case of a word without selecting it',
      '`>ap` / `<ap` indents or dedents an entire paragraph',
      '`yi(` / `ya{` yanks inside parens or around braces',
      'Any operator + any text object = a valid, composable edit',
    },
    next_lesson = '12.2',
  },
}
