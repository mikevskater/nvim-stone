-- stone/data/belts/green/lesson_09.lua
-- Lesson 4.9: Expression Insert — Ctrl-r =

return {
  id = '4.9',
  belt = 4,
  lesson = 9,
  title = 'Expression Insert',
  belt_name = 'green',
  estimated_minutes = 5,
  concepts = { 'insert-ctrl-r-equals', 'expression-register', 'insert-math' },

  intro = {
    text = '`Ctrl-r =` in insert mode opens the expression register — a mini command line where you '
      .. 'can type any Vimscript expression, and the result is inserted into the buffer. This is '
      .. 'incredibly versatile: insert the result of math (`Ctrl-r =2+2<Enter>` inserts "4"), the '
      .. 'current date (`Ctrl-r =strftime("%Y-%m-%d")<Enter>`), environment variables, or any Vim '
      .. 'function return value. The expression is evaluated when you press Enter, and the string '
      .. 'result is typed into the buffer as if you had typed it yourself.',
    key_takeaways = {
      '`Ctrl-r =` opens the expression register in insert mode',
      'Type any Vimscript expression, press Enter to insert the result',
      'Math: `Ctrl-r =100*1.08<Enter>` inserts "108.0"',
      'Functions: `Ctrl-r =strftime("%Y-%m-%d")<Enter>` inserts today\'s date',
    },
    demo = {
      description = 'Watch the expression register insert a calculated value.',
      keystrokes = { 'A', '<C-r>', '=', '2', '4', '*', '6', '0', '<CR>', '<Esc>' },
      initial_content = {
        'Total minutes: ',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'You are writing a comment and need to insert the result of 365 * 24. '
        .. 'You\'re in insert mode at the end of "hours per year: ". Use `Ctrl-r =365*24<Enter>` '
        .. 'to insert the calculated value.',
      initial_content = {
        '-- hours per year: ',
      },
      initial_cursor = { 1, 19 },
      start_in_insert = true,
      par = 10,
      hints = {
        '`Ctrl-r =` opens a prompt where you type a Vimscript expression.',
        'Type `365*24` and press `<Enter>`. The result (8760) is inserted.',
        'Optimal: `<C-r>=365*24<CR><Esc>` (10 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- hours per year: 8760',
        } },
      },
      expected_keystrokes = {
        {'ctrl','r'},
        {'='},
        {'3'}, {'6'}, {'5'},
        {'shift','8'},
        {'2'}, {'4'},
        {'enter'},
        {'escape'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Insert the number of lines in the current buffer using the expression '
        .. '`line("$")`. You\'re in insert mode at the end of "Line count: ".',
      initial_content = {
        'File statistics:',
        '  Name: config.lua',
        '  Line count: ',
        '  Status: active',
      },
      initial_cursor = { 3, 14 },
      start_in_insert = true,
      par = 13,
      hints = {
        '`line("$")` returns the number of the last line in the buffer.',
        'Use `<C-r>=line("$")<CR>` to insert it.',
        'Optimal: `<C-r>=line("$")<CR><Esc>` (13 keystrokes)',
      },
      validation = {
        { type = 'regex_match', pattern = 'Line count: %d+', line = 3 },
      },
      expected_keystrokes = {
        {'ctrl','r'},
        {'='},
        {'l'}, {'i'}, {'n'}, {'e'},
        {'shift','9'},
        {'shift','\''},
        {'shift','4'},
        {'shift','\''},
        {'shift','0'},
        {'enter'},
        {'escape'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Use the expression register to insert the uppercase version of "hello world" '
        .. 'using `toupper("hello world")`. You\'re in insert mode at the end of line 1.',
      initial_content = {
        'BANNER: ',
      },
      initial_cursor = { 1, 8 },
      start_in_insert = true,
      par = 26,
      hints = {
        '`toupper()` is a Vimscript function that converts a string to uppercase.',
        'Use `<C-r>=toupper("hello world")<CR>` to insert "HELLO WORLD".',
        'Optimal: `<C-r>=toupper("hello world")<CR><Esc>` (26 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'BANNER: HELLO WORLD',
        } },
      },
      expected_keystrokes = {
        {'ctrl','r'},
        {'='},
        {'t'}, {'o'}, {'u'}, {'p'}, {'p'}, {'e'}, {'r'},
        {'shift','9'},
        {'shift','\''},
        {'h'}, {'e'}, {'l'}, {'l'}, {'o'},
        {'space'},
        {'w'}, {'o'}, {'r'}, {'l'}, {'d'},
        {'shift','\''},
        {'shift','0'},
        {'enter'},
        {'escape'},
      },
      filetype = 'text',
    },
    {
      instruction = 'Insert a sequence of numbers using the expression register. You need to insert '
        .. '"Item 5" where the 5 comes from evaluating `2+3`. You\'re in insert mode after "Item ".',
      initial_content = {
        'Item 1',
        'Item 2',
        'Item 3',
        'Item 4',
        'Item ',
      },
      initial_cursor = { 5, 5 },
      start_in_insert = true,
      par = 7,
      hints = {
        'Use `<C-r>=2+3<CR>` to insert the number 5.',
        'The expression register evaluates any arithmetic.',
        'Optimal: `<C-r>=2+3<CR><Esc>` (7 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'Item 1',
          'Item 2',
          'Item 3',
          'Item 4',
          'Item 5',
        } },
      },
      expected_keystrokes = {
        {'ctrl','r'},
        {'='},
        {'2'},
        {'shift','='},
        {'3'},
        {'enter'},
        {'escape'},
      },
      filetype = 'text',
    },
  },

  keys_introduced = { '<C-r>=' },
  xp_base = 100,

  summary = {
    text = 'The expression register turns insert mode into a calculator and scripting console. '
      .. 'Any Vimscript expression — math, string functions, Vim introspection — can produce text '
      .. 'that flows directly into your buffer. It bridges the gap between editing and computation.',
    key_takeaways = {
      '`Ctrl-r =` followed by math — instant calculator in your editor',
      '`Ctrl-r =strftime(...)` — insert dates and timestamps',
      '`Ctrl-r =line("$")` — insert buffer metadata',
      'Any Vimscript function that returns a string or number works here',
    },
    next_lesson = '4.10',
  },
}
