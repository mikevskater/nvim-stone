-- stone/data/belts/orange/lesson_09.lua
-- Lesson 3.9: Visual Mode Tricks — o, gv, indent-reselect

local C = {
  rust_impl = {
    'impl Server {',
    '    fn parse_config(&self) -> Config {',
    '        Config::default()',
    '    }',
    '}',
  },
  lua_handlers = {
    'local handlers = {}',
    'handlers.on_open = function() end',
    'handlers.on_close = function() end',
    '',
    'return handlers',
  },
  lua_setup = {
    'function setup()',
    'local opts = get_defaults()',
    'opts.debug = true',
    'apply(opts)',
    'end',
  },
  lua_transform = {
    'function transform(input)',
    '  local val = input * 2',
    '  val = val + 10',
    '  print("output: " .. val)',
    '  return input',
    'end',
  },
  py_range = {
    'def sum_numbers(nums):',
    '    total = 0',
    '    for n in nums:',
    '        total += n',
    '    return total',
  },
  css_rules = {
    '.card {',
    'padding: 10px;',
    'margin: 5px;',
    'border: 1px solid black;',
    '}',
  },
  js_fence = {
    'function demo() {',
    'let x = 1;',
    'let y = 2;',
    'let z = x + y;',
    '}',
  },
  go_consts = {
    'const (',
    'StatusOk = 200',
    'StatusNotFound = 404',
    'StatusServerError = 500',
    ')',
  },
}

return {
  id = '3.9',
  belt = 3,
  lesson = 9,
  title = 'Visual Mode Tricks',
  belt_name = 'orange',
  estimated_minutes = 5,
  concepts = { 'visual-swap-end', 'visual-reselect', 'visual-indent-reselect' },

  intro = {
    text = 'A few tricks make Visual mode much more powerful. Press `o` while in Visual mode to jump '
      .. 'the cursor to the other end of the selection — useful when you realize you need to extend '
      .. 'in the opposite direction. After leaving Visual mode, `gv` reselects the last selection. '
      .. 'A common pattern is `>` to indent, then `gv>` to indent again (since `>` exits Visual mode). '
      .. 'You can also run Ex commands on a visual selection: select lines, then type `:s/old/new/g` '
      .. 'to substitute only within the selection.',
    key_takeaways = {
      '`o` in Visual mode swaps the cursor to the other end of the selection',
      '`gv` reselects the previous Visual selection',
      '`>` then `gv>` indents twice; `gv` is your "redo the selection" key',
    },
  },

  exercises = {
    -- 1. o in Visual — swap ends and extend backwards
    {
      instruction = 'You started selecting from "parse" but need to extend backwards to include "fn ". '
        .. 'Enter Visual mode, select to end of "parse_config", then use `o` to jump to the other end '
        .. 'and extend backwards with `b` to include "fn ". Then yank with `y`.',
      initial_content = C.rust_impl,
      -- '    fn parse_config(&self) -> Config {'
      --          p(7)
      initial_cursor = { 2, 7 },
      par = 5,
      hints = {
        'Press `v` then `e` to select "parse_config". The cursor is at the end.',
        'Press `o` to jump to the start of the selection, then `b` to extend left to include "fn".',
        'Optimal: `veoby` (5 keystrokes)',
      },
      validation = {
        { type = 'cursor_position', expected = { row = 2, col = 4 } },
      },
      expected_keystrokes = {
        {'v'}, {'e'}, {'o'}, {'b'}, {'y'},
      },
      filetype = 'rust',
    },
    -- 2. o in Visual — swap to extend forward
    {
      instruction = 'You started selecting at "nums" but want to extend left to include "for n in ". '
        .. 'Visual-select the word `nums` with `ve`, then `o` to jump to start, then `B` to extend '
        .. 'backwards, then `d` to delete.',
      initial_content = C.py_range,
      -- '    for n in nums:'
      --                n(13)
      initial_cursor = { 3, 13 },
      par = 7,
      hints = {
        '`ve` selects `nums`. `o` swaps the active end to the start of the selection.',
        'Then `BBB` moves backward three WORDs to extend the selection through "for n in ".',
        'Optimal: `veoBBBd` (7 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'def sum_numbers(nums):',
          '    total = 0',
          '    :',
          '        total += n',
          '    return total',
        } },
      },
      expected_keystrokes = {
        {'v'}, {'e'}, {'o'},
        {'shift','b'}, {'shift','b'}, {'shift','b'},
        {'d'},
      },
      filetype = 'python',
    },
    -- 3. gv — reselect and apply another op
    {
      instruction = 'Select lines 2 and 3, yank them with `y`, then move to line 5 and paste with `p`. '
        .. 'Now use `gv` to reselect the original lines (2-3) and delete them with `d`.',
      initial_content = C.lua_handlers,
      initial_cursor = { 2, 0 },
      par = 9,
      hints = {
        'Press `Vjy` to select and yank lines 2-3. Move to line 5 with `3j` and press `p`.',
        'Now press `gv` to reselect lines 2-3, then `d` to delete them.',
        'Optimal: `Vjy3jpgvd` (9 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local handlers = {}',
          '',
          'return handlers',
          'handlers.on_open = function() end',
          'handlers.on_close = function() end',
        } },
      },
      expected_keystrokes = {
        {'shift','v'}, {'j'}, {'y'},
        {'3'}, {'j'}, {'p'},
        {'g'}, {'v'}, {'d'},
      },
      filetype = 'lua',
    },
    -- 4. > then gv> — indent twice
    {
      instruction = 'Indent lines 2-4 by two levels. First select them with `V2j`, press `>` to indent once '
        .. '(this exits Visual mode), then `gv>` to reselect and indent again.',
      initial_content = C.lua_setup,
      initial_cursor = { 2, 0 },
      par = 7,
      hints = {
        'Press `V2j` to select lines 2-4, then `>` to indent one level.',
        'You exit Visual mode after `>`. Press `gv` to reselect, then `>` again.',
        'Optimal: `V2j>gv>` (7 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'function setup()',
          '    local opts = get_defaults()',
          '    opts.debug = true',
          '    apply(opts)',
          'end',
        } },
      },
      expected_keystrokes = {
        {'shift','v'}, {'2'}, {'j'},
        {'shift','.'},
        {'g'}, {'v'},
        {'shift','.'},
      },
      filetype = 'lua',
    },
    -- 5. gv after indent — CSS rules
    {
      instruction = 'Indent the CSS rules on lines 2-4 twice (to a total of 4 spaces). '
        .. 'Use `V2j>` to indent once, then `gv>` to reselect and indent again.',
      initial_content = C.css_rules,
      initial_cursor = { 2, 0 },
      par = 7,
      hints = {
        'First indent: `V2j>` selects and indents lines 2-4.',
        'Second indent: `gv` reselects the same range, `>` indents again.',
        'Optimal: `V2j>gv>` (7 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '.card {',
          '    padding: 10px;',
          '    margin: 5px;',
          '    border: 1px solid black;',
          '}',
        } },
      },
      expected_keystrokes = {
        {'shift','v'}, {'2'}, {'j'},
        {'shift','.'},
        {'g'}, {'v'},
        {'shift','.'},
      },
      filetype = 'css',
    },
    -- 6. visual :s — substitute within selection
    {
      instruction = 'Rename the variable `val` to `result` only on lines 2-4 using visual selection '
        .. 'and `:s`. Select lines 2-4 with `V2j`, then type `:s/val/result/g` and press Enter.',
      initial_content = C.lua_transform,
      initial_cursor = { 2, 0 },
      par = 19,
      hints = {
        'Select lines 2-4 with `V2j`. Vim shows the selection highlighted.',
        "Type `:` -- Vim auto-inserts the range `:'<,'>`. Then type `s/val/result/g` and press Enter.",
        'Optimal: `V2j:s/val/result/g<CR>` (19 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'function transform(input)',
          '  local result = input * 2',
          '  result = result + 10',
          '  print("output: " .. result)',
          '  return input',
          'end',
        } },
      },
      expected_keystrokes = {
        {'shift','v'}, {'2'}, {'j'},
        {'shift',';'},
        {'s'}, {'/'},
        {'v'}, {'a'}, {'l'},
        {'/'},
        {'r'}, {'e'}, {'s'}, {'u'}, {'l'}, {'t'},
        {'/'}, {'g'},
        {'enter'},
      },
      filetype = 'lua',
    },
    -- 7. visual :s — rename across constant block
    {
      instruction = 'Rename the `Status` prefix to `HTTP_` on lines 2-4. Select with `V2j`, then run '
        .. '`:s/Status/HTTP_/g` and press Enter.',
      initial_content = C.go_consts,
      initial_cursor = { 2, 0 },
      par = 20,
      hints = {
        'Line selection first: `V2j` covers lines 2-4.',
        'Then `:s/Status/HTTP_/g<CR>` runs substitution only within the selected range.',
        'Optimal: `V2j:s/Status/HTTP_/g<CR>` (20 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'const (',
          'HTTP_Ok = 200',
          'HTTP_NotFound = 404',
          'HTTP_ServerError = 500',
          ')',
        } },
      },
      expected_keystrokes = {
        {'shift','v'}, {'2'}, {'j'},
        {'shift',';'},
        {'s'}, {'/'},
        {'shift','s'}, {'t'}, {'a'}, {'t'}, {'u'}, {'s'},
        {'/'},
        {'shift','h'}, {'shift','t'}, {'shift','t'}, {'shift','p'},
        {'shift','-'},
        {'/'}, {'g'},
        {'enter'},
      },
      filetype = 'go',
    },
    -- 8. gv after uppercase — reselect and apply another operator
    {
      instruction = 'Uppercase the three variable lines (2-4) then reselect and shift them right. '
        .. 'Use `V2jgU` to uppercase, then `gv>` to reselect the same range and indent it.',
      initial_content = C.js_fence,
      initial_cursor = { 2, 0 },
      par = 8,
      hints = {
        '`V2jgU` selects three lines and uppercases them (selection is lost afterward).',
        'Press `gv` to reselect the previous visual range, then `>` to indent it.',
        'Optimal: `V2jgUgv>` (8 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'function demo() {',
          '  LET X = 1;',
          '  LET Y = 2;',
          '  LET Z = X + Y;',
          '}',
        } },
      },
      expected_keystrokes = {
        {'shift','v'}, {'2'}, {'j'},
        {'g'}, {'shift','u'},
        {'g'}, {'v'},
        {'shift','.'},
      },
      filetype = 'javascript',
    },
  },

  keys_introduced = { 'o (visual)', 'gv', '> then gv>' },
  xp_base = 100,

  summary = {
    text = 'These Visual mode tricks turn good into great. `o` lets you adjust either end of a '
      .. 'selection, `gv` reselects so you can apply multiple operations, and visual `:s` confines '
      .. 'substitution to exactly the lines you chose. Master these and Visual mode becomes a '
      .. 'precision tool, not just a selection mechanism.',
    key_takeaways = {
      '`o` swaps which end of the selection the cursor controls',
      '`gv` reselects the last visual area — essential for multi-step operations',
      'Visual selection + `:s/old/new/g` substitutes only within the selected lines',
    },
    next_lesson = '3.10',
  },
}
