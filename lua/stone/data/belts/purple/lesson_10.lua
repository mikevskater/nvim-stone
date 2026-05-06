-- stone/data/belts/purple/lesson_10.lua
-- Lesson 6.10: Global Marks & Special Marks — mA-mZ '. '^ '[ '] '< '>

return {
  id = '6.10',
  belt = 6,
  lesson = 10,
  title = 'Global Marks & Special Marks',
  belt_name = 'purple',
  estimated_minutes = 6,
  concepts = { 'global-marks', 'last-change-mark', 'last-insert-mark', 'selection-marks', 'yank-marks' },

  intro = {
    text = 'Uppercase marks `A`-`Z` are global — they work across files. Set `mA` in one file '
      .. 'and jump to it with `\'A` from any buffer. Vim also maintains automatic special marks: '
      .. '`\'.` jumps to the position of the last change, `\'^` to where insert mode was last '
      .. 'stopped, `\'[` and `\']` to the start/end of the last changed or yanked text, '
      .. 'and `\'<` and `\'>` to the start/end of the last visual selection. These automatic '
      .. 'marks let you navigate to recent edit positions without setting marks yourself.',
    key_takeaways = {
      '`mA`-`mZ` set global marks that work across files',
      "`'.` jumps to where the last change was made",
      "`'^` jumps to where insert mode was last exited",
      "`'[` and `']` mark the start/end of the last change or yank",
      "`'<` and `'>` mark the start/end of the last visual selection",
    },
    demo = {
      description = "Watch how '. returns to the last edit position automatically.",
      keystrokes = { 'A', ' ', '-', '-', ' ', 'e', 'd', 'i', 't', 'e', 'd', '<Esc>', 'g', 'g', "'", '.' },
      initial_content = {
        'line_one()',
        'line_two()',
        'line_three()',
        'line_four()',
      },
      initial_cursor = { 3, 10 },
    },
  },

  exercises = {
    {
      instruction = "Make a change on line 3: use `A` to append ` -- done` and press `<Esc>`. "
        .. "Jump to line 1 with `gg`. Now use `'.` to jump back to where you last made a change.",
      initial_content = {
        'step_one()',
        'step_two()',
        'step_three()',
        'step_four()',
        'step_five()',
      },
      initial_cursor = { 3, 0 },
      par = 13,
      hints = {
        "`'.` (single-quote period) jumps to the line of the last change.",
        "`A -- done<Esc>` edits line 3, then `gg` goes to top, `'.` returns to line 3.",
        "Optimal: `A -- done<Esc>` `gg` `'.` (13 keystrokes)",
      },
      validation = {
        { type = 'cursor_position', target = { 3, 0 } },
      },
      expected_keystrokes = {
        {'shift', 'a'},
        {'space'}, {'-'}, {'-'}, {'space'},
        {'d'}, {'o'}, {'n'}, {'e'},
        {'escape'},
        {'g'}, {'g'},
        {"'"}, {'.'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Yank lines 2-3 with `2yy` (yank 2 lines from line 2). Jump to the end '
        .. "with `G`. Now use `'[` to jump to the start of the yanked range (line 2).",
      initial_content = {
        '-- config',
        'host = "localhost"',
        'port = 8080',
        'debug = false',
        '-- end config',
      },
      initial_cursor = { 2, 0 },
      par = 6,
      hints = {
        "`'[` jumps to the start of the last changed or yanked text.",
        "`2yy` yanks lines 2-3, `G` goes to end, `'[` returns to line 2.",
        "Optimal: `2yy` `G` `'[` (6 keystrokes: 2,y,y,G,',[ )",
      },
      validation = {
        { type = 'cursor_position', target = { 2, 0 } },
      },
      expected_keystrokes = {
        {'2'}, {'y'}, {'y'},
        {'shift', 'g'},
        {"'"}, {'['},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Visually select lines 3-4 with `Vj`, then press `<Esc>` to exit visual mode. '
        .. "Move to line 1 with `gg`. Now use `'>` to jump to the end of the last visual "
        .. 'selection (line 4).',
      initial_content = {
        'alpha()',
        'beta()',
        'gamma()',
        'delta()',
        'epsilon()',
      },
      initial_cursor = { 3, 0 },
      par = 7,
      hints = {
        "`'<` and `'>` remember the start and end of the last visual selection.",
        "`Vj<Esc>` selects lines 3-4 then exits, `gg` goes to top, `'>` jumps to line 4.",
        "Optimal: `Vj<Esc>` `gg` `'>` (7 keystrokes: V,j,Esc,g,g,',>)",
      },
      validation = {
        { type = 'cursor_position', target = { 4, 0 } },
      },
      expected_keystrokes = {
        {'shift', 'v'},
        {'j'},
        {'escape'},
        {'g'}, {'g'},
        {"'"}, {'shift', '.'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Type `A -- insert<Esc>` on line 2 to make an edit in insert mode. '
        .. "Move to line 5 with `3j`. Jump back to where you left insert mode using `'^`.",
      initial_content = {
        'load_config()',
        'init_server()',
        'bind_routes()',
        'start_listener()',
        'log("ready")',
      },
      initial_cursor = { 2, 0 },
      par = 15,
      hints = {
        "`'^` jumps to the position where insert mode was last exited.",
        "`A -- insert<Esc>` edits line 2, `3j` moves to line 5, `'^` returns to line 2.",
        "This is different from `'.` which tracks the last change — `'^` specifically tracks insert exit.",
      },
      validation = {
        { type = 'cursor_position', target = { 2, 0 } },
      },
      expected_keystrokes = {
        {'shift', 'a'},
        {'space'}, {'-'}, {'-'}, {'space'},
        {'i'}, {'n'}, {'s'}, {'e'}, {'r'}, {'t'},
        {'escape'},
        {'3'}, {'j'},
        {"'"}, {'shift', '6'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Delete line 3 with `dd`. Now use `\'[` to jump to the start of the affected '
        .. 'range — which is the line where the delete happened (now line 3, previously line 4).',
      initial_content = {
        'header()',
        'setup()',
        'remove_me()',
        'process()',
        'footer()',
      },
      initial_cursor = { 3, 0 },
      par = 4,
      hints = {
        "After a delete, `'[` and `']` mark the range that was affected.",
        "`dd` deletes line 3, `'[` jumps to where the change started.",
        "Optimal: `dd` `'[` (4 keystrokes: d,d,',[ )",
      },
      validation = {
        { type = 'cursor_position', target = { 3, 0 } },
      },
      expected_keystrokes = {
        {'d'}, {'d'},
        {"'"}, {'['},
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { 'mA', "'.", "'^", "'[", "']", "'<", "'>" },
  xp_base = 120,

  summary = {
    text = 'Global marks (`A`-`Z`) serve as cross-file bookmarks — set them in frequently visited '
      .. 'files for instant navigation. Special marks are maintained automatically by Vim: `\'.` '
      .. 'for last change, `\'^` for last insert exit, `\'[`/`\']` for last change/yank bounds, '
      .. 'and `\'<`/`\'>` for last visual selection. These let you navigate without planning ahead.',
    key_takeaways = {
      '`mA`-`mZ` are global marks — jump across files with `\'A`',
      "`'.` and `'^` track last change and last insert exit automatically",
      "`'[`/`']` and `'<`/`'>` mark bounds of last change/yank and visual selection",
    },
    next_lesson = '6.11',
  },
}
