-- stone/data/belts/orange/lesson_05.lua
-- Lesson 3.5: Paragraph & Sentence Text Objects — ip ap is as

local C = {
  py_process = {
    'def process(data):',
    '    result = transform(data)',
    '',
    '    # Debug output',
    '    print("raw:", data)',
    '    print("result:", result)',
    '',
    '    return result',
  },
  doc_sentences = {
    'This function validates user input. It throws an error on invalid data. Use it in controllers.',
  },
  lua_module = {
    'local M = {}',
    '',
    'M.defaults = {',
    '  timeout = 5000,',
    '  retries = 3,',
    '}',
    '',
    'return M',
  },
  lua_unindented = {
    'function greet(name)',
    '',
    'local msg = "Hello, " .. name',
    'print(msg)',
    'return msg',
    '',
    'end',
  },
  md_intro = {
    '# Notes',
    '',
    'Vim has many text objects. Paragraphs and sentences are two of them. They work on prose too.',
    '',
    '## Usage',
  },
  lua_helpers = {
    'local function add(a, b)',
    '    return a + b',
    'end',
    '',
    'local function mul(a, b)',
    '    return a * b',
    'end',
    '',
    'local function sub(a, b)',
    '    return a - b',
    'end',
  },
  py_docstring = {
    'def fetch(url):',
    '    """Return the response body. Raises on HTTP errors. Retries up to three times."""',
    '    return http.get(url).body',
  },
}

return {
  id = '3.5',
  belt = 3,
  lesson = 5,
  title = 'Paragraph & Sentence Text Objects',
  belt_name = 'orange',
  estimated_minutes = 5,
  concepts = { 'paragraph-text-object', 'sentence-text-object' },

  intro = {
    text = 'Paragraphs and sentences are large-scale text objects ideal for prose and code alike. '
      .. 'In Vim, a paragraph is a block of non-empty lines separated by blank lines. `ip` selects '
      .. 'the inner paragraph (the lines themselves), `ap` selects the paragraph plus one adjacent '
      .. 'blank line. A sentence ends with `.`, `!`, or `?` followed by whitespace or end-of-line. '
      .. '`is` selects the current sentence, `as` includes trailing whitespace. These are especially '
      .. 'powerful with the indent operator `>` for reformatting code blocks, and with `d`/`y` for '
      .. 'moving large chunks of text.',
    key_takeaways = {
      '`ip` selects contiguous non-blank lines (the paragraph body)',
      '`ap` selects the paragraph plus an adjacent blank line',
      '`is` selects the current sentence, `as` includes trailing space',
      'Great with `>` (indent), `d` (delete), `y` (yank) for bulk operations',
    },
  },

  exercises = {
    -- 1. dap — delete a paragraph (debug block)
    {
      instruction = 'Delete the entire debug paragraph (lines 4-6) including the blank line after it. '
        .. 'Your cursor is on line 5 inside the paragraph. Use `dap` to delete around the paragraph.',
      initial_content = C.py_process,
      -- '    print("raw:", data)'
      --      p(4)
      initial_cursor = { 5, 4 },
      par = 3,
      hints = {
        '`dap` deletes the paragraph under the cursor plus one adjacent blank line.',
        'A paragraph is a block of contiguous non-blank lines.',
        'Optimal: `dap` (3 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'def process(data):',
          '    result = transform(data)',
          '',
          '    return result',
        } },
      },
      expected_keystrokes = {
        {'d'}, {'a'}, {'p'},
      },
      filetype = 'python',
    },
    -- 2. dap — delete a paragraph (helper function)
    {
      instruction = 'Delete the middle `mul` function (lines 5-7) plus its trailing blank line. '
        .. 'Your cursor is on line 6. Use `dap` to delete around the paragraph.',
      initial_content = C.lua_helpers,
      initial_cursor = { 6, 0 },
      par = 3,
      hints = {
        '`dap` deletes the enclosing paragraph of non-blank lines and one adjacent blank line.',
        'The `add` and `sub` functions remain intact.',
        'Optimal: `dap` (3 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local function add(a, b)',
          '    return a + b',
          'end',
          '',
          'local function sub(a, b)',
          '    return a - b',
          'end',
        } },
      },
      expected_keystrokes = {
        {'d'}, {'a'}, {'p'},
      },
      filetype = 'lua',
    },
    -- 3. cis — change inner sentence
    {
      instruction = 'Change the second sentence. Your cursor is on "It" at the start of the second '
        .. 'sentence. Use `cis` to change the inner sentence, then type "Returns nil on failure."',
      initial_content = C.doc_sentences,
      -- 'This function validates user input. It throws an error on invalid data. Use it in controllers.'
      --                                      I(36)
      initial_cursor = { 1, 36 },
      par = 27,
      hints = {
        '`cis` deletes the current sentence and enters Insert mode.',
        'Vim defines a sentence as text ending in `.`, `!`, or `?` followed by spaces or end-of-line.',
        'Optimal: `cisReturns nil on failure.<Esc>` (27 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'This function validates user input. Returns nil on failure. Use it in controllers.',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'i'}, {'s'},
        {'shift','r'}, {'e'}, {'t'}, {'u'}, {'r'}, {'n'}, {'s'},
        {'space'},
        {'n'}, {'i'}, {'l'},
        {'space'},
        {'o'}, {'n'},
        {'space'},
        {'f'}, {'a'}, {'i'}, {'l'}, {'u'}, {'r'}, {'e'},
        {'.'},
        {'escape'},
      },
      filetype = 'text',
    },
    -- 4. das — delete around sentence
    {
      instruction = 'Delete the second sentence "Raises on HTTP errors." entirely (including its '
        .. 'trailing space). Your cursor is on the "R" of "Raises". Use `das` to delete around the sentence.',
      initial_content = C.py_docstring,
      -- '    """Return the response body. Raises on HTTP errors. Retries up to three times."""'
      --                                   R(33)
      initial_cursor = { 2, 33 },
      par = 3,
      hints = {
        '`das` deletes the sentence containing the cursor plus its trailing whitespace.',
        'Vim sentences end at `.`, `!`, or `?` followed by whitespace.',
        'Optimal: `das` (3 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'def fetch(url):',
          '    """Return the response body. Retries up to three times."""',
          '    return http.get(url).body',
        } },
      },
      expected_keystrokes = {
        {'d'}, {'a'}, {'s'},
      },
      filetype = 'python',
    },
    -- 5. yip — yank inner paragraph (cursor moves to start)
    {
      instruction = 'Yank the middle paragraph (the configuration block) so you can paste it elsewhere. '
        .. 'Your cursor is on line 4. Use `yip` to yank the inner paragraph.',
      initial_content = C.lua_module,
      initial_cursor = { 4, 2 },
      par = 3,
      hints = {
        '`yip` yanks all contiguous non-blank lines around the cursor.',
        'After a linewise yank, the cursor moves to the first line of the yanked range.',
        'Optimal: `yip` (3 keystrokes)',
      },
      validation = {
        { type = 'cursor_position', expected = { row = 3, col = 0 } },
      },
      expected_keystrokes = {
        {'y'}, {'i'}, {'p'},
      },
      filetype = 'lua',
    },
    -- 6. yip — yank inner paragraph (prose)
    {
      instruction = 'Yank the prose paragraph (line 3) for reuse. Your cursor is on line 3. '
        .. 'Use `yip` to yank the inner paragraph into the default register.',
      initial_content = C.md_intro,
      initial_cursor = { 3, 0 },
      par = 3,
      hints = {
        'In Markdown, a "paragraph" is one or more non-blank lines surrounded by blank lines.',
        '`yip` yanks that group of lines without touching surrounding blank lines.',
        'Optimal: `yip` (3 keystrokes)',
      },
      validation = {
        { type = 'cursor_position', expected = { row = 3, col = 0 } },
      },
      expected_keystrokes = {
        {'y'}, {'i'}, {'p'},
      },
      filetype = 'markdown',
    },
    -- 7. >ip — indent inner paragraph
    {
      instruction = 'Indent the function body by one level. The body lines (3-5) are separated from '
        .. 'the function header and `end` by blank lines. Your cursor is on line 3. '
        .. 'Use `>ip` to indent the inner paragraph.',
      initial_content = C.lua_unindented,
      initial_cursor = { 3, 0 },
      par = 3,
      hints = {
        '`>ip` applies the indent operator to the paragraph under the cursor.',
        'All contiguous non-blank lines around the cursor will be indented one shiftwidth.',
        'Optimal: `>ip` (3 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'function greet(name)',
          '',
          '  local msg = "Hello, " .. name',
          '  print(msg)',
          '  return msg',
          '',
          'end',
        } },
      },
      expected_keystrokes = {
        {'shift','.'}, {'i'}, {'p'},
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { 'ip', 'ap', 'is', 'as' },
  xp_base = 100,

  summary = {
    text = 'Paragraph and sentence text objects let you work with large chunks of text efficiently. '
      .. '`dap` removes entire code blocks, `cis` rewrites sentences, `yip` copies function bodies, '
      .. 'and `>ip` indents blocks — all without line-by-line selection.',
    key_takeaways = {
      '`dap` deletes a paragraph and its trailing blank line in one shot',
      '`cis` changes a sentence — great for rewriting prose',
      '`>ip` indents an entire block without entering Visual mode',
    },
    next_lesson = '3.6',
  },
}
