-- stone/data/belts/purple/lesson_06.lua
-- Lesson 6.6: The Expression Register — "=

return {
  id = '6.6',
  belt = 6,
  lesson = 6,
  title = 'The Expression Register',
  belt_name = 'purple',
  estimated_minutes = 6,
  concepts = { 'expression-register', 'calculated-paste', 'insert-expression', 'vimscript-eval' },

  intro = {
    text = 'The expression register `"=` lets you evaluate a Vimscript expression and insert '
      .. 'the result. In insert mode, press `Ctrl-r =` to open the expression prompt, type '
      .. 'an expression like `2 + 2` or `strftime("%Y-%m-%d")`, and press Enter — the result '
      .. 'is inserted at the cursor. In normal mode, `"=` followed by an expression and `p` '
      .. 'pastes the result. This turns Vim into a calculator and allows dynamic text insertion '
      .. 'without leaving the editor.',
    key_takeaways = {
      '`Ctrl-r =` in insert mode opens the expression prompt',
      'Type any Vimscript expression, press Enter to insert the result',
      '`"=expression<CR>p` in normal mode pastes the evaluated result',
      'Works with math, string functions, Vim variables, and more',
    },
    demo = {
      description = 'Watch Ctrl-r = insert a calculated value inline.',
      keystrokes = { 'A', ' ', '=', ' ', '<C-r>', '=', '1', '0', '0', ' ', '*', ' ', '3', '<CR>', '<Esc>' },
      initial_content = {
        'total_items = 3',
        'price_per_item = 100',
        'total_cost',
      },
      initial_cursor = { 3, 9 },
    },
  },

  exercises = {
    {
      instruction = 'Go to line 3, position at end of line with `A`, type ` `, then use '
        .. '`Ctrl-r =` and type `256 * 4` and press Enter to insert the result. Press `<Esc>`. '
        .. 'The number `1024` should appear.',
      initial_content = {
        '-- Memory calculations',
        'page_size = 256',
        'total_memory =',
      },
      initial_cursor = { 3, 0 },
      par = 14,
      hints = {
        '`Ctrl-r =` in insert mode opens the expression prompt at the bottom of the screen.',
        '`A` to append, type ` `, then `<C-r>=256 * 4<CR>` inserts `1024`.',
        'The expression is evaluated as Vimscript — standard math operators work.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- Memory calculations',
          'page_size = 256',
          'total_memory = 1024',
        } },
      },
      expected_keystrokes = {
        {'shift', 'a'},
        {'space'},
        {'ctrl', 'r'}, {'='},
        {'2'}, {'5'}, {'6'},
        {'space'},
        {'shift', '8'},
        {'space'},
        {'4'},
        {'enter'},
        {'escape'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Go to line 2, append with `A`, type ` = `, then use `Ctrl-r =` and type '
        .. '`42 + 58` and press Enter to insert the result. Press `<Esc>`. The answer `100` '
        .. 'should appear.',
      initial_content = {
        '-- Scores',
        'final_score',
        '-- 42 base + 58 bonus',
      },
      initial_cursor = { 2, 0 },
      par = 15,
      hints = {
        '`A` appends at end of line, then type ` = ` then `<C-r>=42 + 58<CR>`.',
        'The expression register evaluates the math and inserts the result inline.',
        'Optimal: `A` ` = ` `<C-r>=` `42 + 58` `<CR>` `<Esc>` (15 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- Scores',
          'final_score = 100',
          '-- 42 base + 58 bonus',
        } },
      },
      expected_keystrokes = {
        {'shift', 'a'},
        {'space'}, {'='}, {'space'},
        {'ctrl', 'r'}, {'='},
        {'4'}, {'2'},
        {'space'},
        {'shift', '='},
        {'space'},
        {'5'}, {'8'},
        {'enter'},
        {'escape'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'On line 3, position at end of line and insert today\'s date using the '
        .. 'expression register. Append with `A`, type ` `, use `Ctrl-r =` and type '
        .. '`strftime("%Y-%m-%d")` then Enter. Press `<Esc>`.',
      initial_content = {
        '-- Changelog',
        '',
        '-- Last updated:',
      },
      initial_cursor = { 3, 0 },
      par = 25,
      hints = {
        '`strftime()` is a Vimscript function that formats the current date/time.',
        '`A` ` ` `<C-r>=strftime("%Y-%m-%d")<CR>` `<Esc>` inserts the date.',
        'The format `%Y-%m-%d` gives ISO date like `2024-01-15`.',
      },
      validation = {
        { type = 'regex_match', pattern = '-- Last updated: %d%d%d%d%-%d%d%-%d%d' },
      },
      expected_keystrokes = {
        {'shift', 'a'},
        {'space'},
        {'ctrl', 'r'}, {'='},
        {'s'}, {'t'}, {'r'}, {'f'}, {'t'}, {'i'}, {'m'}, {'e'},
        {'shift', '9'},
        {'shift', "'"},
        {'shift', '5'}, {'shift', 'y'},
        {'-'},
        {'shift', '5'}, {'m'},
        {'-'},
        {'shift', '5'}, {'d'},
        {'shift', "'"},
        {'shift', '0'},
        {'enter'},
        {'escape'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Use the expression register to insert a repeated string. Go to line 2, '
        .. 'enter insert mode with `o` (open line below), then use `Ctrl-r =` and type '
        .. '`repeat("-", 30)` and press Enter. Press `<Esc>`. A line of 30 dashes should appear.',
      initial_content = {
        '-- Section Header',
        '-- Content goes here',
      },
      initial_cursor = { 1, 0 },
      par = 20,
      hints = {
        '`repeat(str, count)` is a Vimscript function that repeats a string.',
        '`o` opens a new line below in insert mode, then `<C-r>=repeat("-", 30)<CR>` `<Esc>`.',
        'The result is a line containing `------------------------------` (30 dashes).',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- Section Header',
          '------------------------------',
          '-- Content goes here',
        } },
      },
      expected_keystrokes = {
        {'o'},
        {'ctrl', 'r'}, {'='},
        {'r'}, {'e'}, {'p'}, {'e'}, {'a'}, {'t'},
        {'shift', '9'},
        {'shift', "'"},
        {'-'},
        {'shift', "'"},
        {','},
        {'space'},
        {'3'}, {'0'},
        {'shift', '0'},
        {'enter'},
        {'escape'},
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { '"=' },
  xp_base = 120,

  summary = {
    text = 'The expression register `"=` is one of Vim\'s most versatile features. It turns '
      .. 'any Vimscript expression into insertable text: arithmetic, string operations, date '
      .. 'formatting, environment variables, and more. Use `Ctrl-r =` in insert mode for the '
      .. 'fastest workflow — type an expression, hit Enter, and the result appears at your cursor.',
    key_takeaways = {
      '`Ctrl-r =expr<CR>` in insert mode evaluates and inserts the result',
      'Works with math (`2+2`), strings (`repeat("-",40)`), dates (`strftime()`)',
      '`"=expr<CR>p` in normal mode pastes the expression result',
    },
    next_lesson = '6.7',
  },
}
