-- stone/data/belts/orange/lesson_09.lua
-- Lesson 3.9: Visual Mode Tricks — o, gv, indent-reselect

return {
  id = '3.9',
  belt = 3,
  lesson = 9,
  title = 'Visual Mode Tricks',
  belt_name = 'orange',
  estimated_minutes = 4,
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
    {
      instruction = 'You started selecting from "parse" but need to extend backwards to include "fn ". '
        .. 'Enter Visual mode, select to end of "parse_config", then use `o` to jump to the other end '
        .. 'and extend backwards with `b` to include "fn ". Then yank with `y`.',
      initial_content = {
        'impl Server {',
        '    fn parse_config(&self) -> Config {',
        '        Config::default()',
        '    }',
        '}',
      },
      initial_cursor = { 2, 7 },
      par = 5,
      hints = {
        'Press `v` then `e` to select "parse_config". The cursor is at the end.',
        'Press `o` to jump to the start of the selection, then `b` to extend left to include "fn".',
        'Optimal: `veoby` (5 keystrokes) — `ve` selects the word, `o` swaps to start, `b` extends to "fn", `y` yanks',
      },
      validation = {
        { type = 'cursor_position', expected = { row = 2, col = 4 } },
      },
      filetype = 'rust',
    },
    {
      instruction = 'Select lines 2 and 3, yank them with `y`, then move to line 5 and paste with `p`. '
        .. 'Now use `gv` to reselect the original lines (2-3) and delete them with `d`.',
      initial_content = {
        'local handlers = {}',
        'handlers.on_open = function() end',
        'handlers.on_close = function() end',
        '',
        'return handlers',
      },
      initial_cursor = { 2, 0 },
      par = 9,
      hints = {
        'Press `Vjy` to select and yank lines 2-3. Move to line 5 with `3j` and press `p`.',
        'Now press `gv` to reselect lines 2-3, then `d` to delete them.',
        'Optimal: `Vjy3jpgvd` (9 keystrokes: V, j, y, 3, j, p, g, v, d)',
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
      filetype = 'lua',
    },
    {
      instruction = 'Indent lines 2-4 by two levels. First select them with `V2j`, press `>` to indent once '
        .. '(this exits Visual mode), then `gv>` to reselect and indent again.',
      initial_content = {
        'function setup()',
        'local opts = get_defaults()',
        'opts.debug = true',
        'apply(opts)',
        'end',
      },
      initial_cursor = { 2, 0 },
      par = 7,
      hints = {
        'Press `V2j` to select lines 2-4, then `>` to indent one level.',
        'You exit Visual mode after `>`. Press `gv` to reselect, then `>` again.',
        'Optimal: `V2j>gv>` (7 keystrokes: V, 2, j, >, g, v, >)',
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
      filetype = 'lua',
    },
    {
      instruction = 'Rename the variable `val` to `result` only on lines 2-4 using visual selection '
        .. 'and `:s`. Select lines 2-4 with `V2j`, then type `:s/val/result/g` and press Enter.',
      initial_content = {
        'function transform(input)',
        '  local val = input * 2',
        '  val = val + 10',
        '  print("output: " .. val)',
        '  return input',
        'end',
      },
      initial_cursor = { 2, 0 },
      par = 19,
      hints = {
        'Select lines 2-4 with `V2j`. Vim shows the selection highlighted.',
        "Type `:` -- Vim auto-inserts the range `:'<,'>`. Then type `s/val/result/g` and press Enter.",
        'Optimal: `V2j:s/val/result/g<CR>` (19 keystrokes: V, 2, j, :, s, /, v, a, l, /, r, e, s, u, l, t, /, g, Enter)',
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
      filetype = 'lua',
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
