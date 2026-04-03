-- stone/data/belts/orange/lesson_05.lua
-- Lesson 3.5: Paragraph & Sentence Text Objects — ip ap is as

return {
  id = '3.5',
  belt = 3,
  lesson = 5,
  title = 'Paragraph & Sentence Text Objects',
  belt_name = 'orange',
  estimated_minutes = 4,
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
    {
      instruction = 'Delete the entire debug paragraph (lines 4-6) including the blank line after it. '
        .. 'Your cursor is on line 5 inside the paragraph. Use `dap` to delete around the paragraph.',
      initial_content = {
        'def process(data):',
        '    result = transform(data)',
        '',
        '    # Debug output',
        '    print("raw:", data)',
        '    print("result:", result)',
        '',
        '    return result',
      },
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
      filetype = 'python',
    },
    {
      instruction = 'Change the second sentence. Your cursor is on "It" at the start of the second '
        .. 'sentence. Use `cis` to change the inner sentence, then type "Returns nil on failure."',
      initial_content = {
        'This function validates user input. It throws an error on invalid data. Use it in controllers.',
      },
      initial_cursor = { 1, 36 },
      par = 27,
      hints = {
        '`cis` deletes the current sentence and enters Insert mode.',
        'Vim defines a sentence as text ending in `.`, `!`, or `?` followed by spaces or end-of-line.',
        'Optimal: `cisReturns nil on failure.<Esc>` (27 keystrokes: cis + 23 chars + Esc)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'This function validates user input. Returns nil on failure. Use it in controllers.',
        } },
      },
      filetype = 'text',
    },
    {
      instruction = 'Yank the middle paragraph (the configuration block) so you can paste it elsewhere. '
        .. 'Your cursor is on line 4. Use `yip` to yank the inner paragraph.',
      initial_content = {
        'local M = {}',
        '',
        'M.defaults = {',
        '  timeout = 5000,',
        '  retries = 3,',
        '}',
        '',
        'return M',
      },
      initial_cursor = { 4, 2 },
      par = 3,
      hints = {
        '`yip` yanks all contiguous non-blank lines around the cursor.',
        'The yanked lines can be pasted with `p` or `P`.',
        'Optimal: `yip` (3 keystrokes)',
      },
      validation = {
        { type = 'cursor_position', expected = { row = 3, col = 0 } },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Indent the function body by one level. The body lines (3-5) are separated from '
        .. 'the function header and `end` by blank lines. Your cursor is on line 3. '
        .. 'Use `>ip` to indent the inner paragraph.',
      initial_content = {
        'function greet(name)',
        '',
        'local msg = "Hello, " .. name',
        'print(msg)',
        'return msg',
        '',
        'end',
      },
      initial_cursor = { 3, 0 },
      par = 3,
      hints = {
        '`>ip` applies the indent operator to the paragraph under the cursor.',
        'All contiguous non-blank lines around the cursor will be indented.',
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
