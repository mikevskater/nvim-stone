-- stone/data/belts/yellow/lesson_12.lua
-- Lesson 2.12: Operator-Pending with Search — d/pattern y/pattern c/pattern

return {
  id = '2.12',
  belt = 2,
  lesson = 12,
  title = 'Operator-Pending with Search',
  belt_name = 'yellow',
  estimated_minutes = 4,
  concepts = { 'operator-search', 'delete-to-search', 'yank-to-search' },

  intro = {
    text = 'Vim operators like `d`, `y`, and `c` accept any motion — including search. '
      .. '`d/pattern` deletes from the cursor up to (but not including) the match. '
      .. '`y/pattern` yanks that same range. `c/pattern` deletes it and drops you into insert mode. '
      .. 'This is incredibly powerful for surgical edits when you can see the target text but it is '
      .. 'not on a clean word or line boundary.',
    key_takeaways = {
      '`d/pattern<CR>` deletes from cursor to just before the pattern match',
      '`y/pattern<CR>` yanks from cursor to just before the match',
      '`c/pattern<CR>` changes from cursor to just before the match',
      'The pattern is exclusive — the matched text itself is not affected',
    },
  },

  exercises = {
    {
      instruction = 'Your cursor is on the "t" of "temporary". Use `d/end` and press Enter '
        .. 'to delete everything from the cursor up to (but not including) "end".',
      initial_content = {
        'function cleanup()',
        '  local temporary = get_buffer()',
        '  local timestamp = os.time()',
        '  -- remove stale entries',
        '  for i = #temporary, 1, -1 do',
        '    if temporary[i].ts < timestamp then',
        '      table.remove(temporary, i)',
        '    end',
        '  end',
        '  return temporary',
        'end',
      },
      initial_cursor = { 2, 8 },
      par = 5,
      hints = {
        'Type `d/end` then press Enter. This deletes from cursor to just before "end" on line 9.',
        'The search finds the first "end" after the cursor position.',
        'Optimal: `d/end<CR>` (5 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'function cleanup()',
          '  local end',
          '  return temporary',
          'end',
        } },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Your cursor is on the "c" of "config". Use `y/return` and press Enter to yank '
        .. 'from cursor to just before "return". Then move to line 8 and paste with `p`.',
      initial_content = {
        'function build_query(config)',
        '  config.limit = config.limit or 100',
        '  config.offset = config.offset or 0',
        '  config.sort = config.sort or "id"',
        '  return format_sql(config)',
        'end',
        '',
        'function test_query()',
        '  local q = build_query({ limit = 10 })',
        'end',
      },
      initial_cursor = { 2, 2 },
      par = 11,
      hints = {
        'First `y/return<CR>` to yank text from cursor to just before "return".',
        'Then navigate to line 8 (e.g., `8G` or `/test<CR>`) and press `o` to open a line, then Esc and `p`.',
        'You can also go to line 8 with `8G`, press `o<Esc>` to create a blank line, then `p`.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'function build_query(config)',
          '  config.limit = config.limit or 100',
          '  config.offset = config.offset or 0',
          '  config.sort = config.sort or "id"',
          '  return format_sql(config)',
          'end',
          '',
          'function test_query()',
          '  config.limit = config.limit or 100',
          '  config.offset = config.offset or 0',
          '  config.sort = config.sort or "id"',
          '  ',
          '  local q = build_query({ limit = 10 })',
          'end',
        } },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Your cursor is on the "0" in "0x00". Use `c/;` and press Enter to change '
        .. 'everything from the cursor to the semicolon, then type `null` and press Escape.',
      initial_content = {
        'void reset_device(Device *dev) {',
        '    dev->status = 0x00;',
        '    dev->buffer = malloc(1024);',
        '    dev->flags = 0;',
        '}',
      },
      initial_cursor = { 2, 19 },
      par = 10,
      hints = {
        'Type `c/;<CR>` to delete from cursor to just before the semicolon and enter insert mode.',
        'Then type `null` and press Escape to return to normal mode.',
        'Optimal: `c/;<CR>null<Esc>` (10 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'void reset_device(Device *dev) {',
          '    dev->status = null;',
          '    dev->buffer = malloc(1024);',
          '    dev->flags = 0;',
          '}',
        } },
      },
      filetype = 'c',
    },
  },

  keys_introduced = { 'd/', 'y/', 'c/' },
  xp_base = 100,

  summary = {
    text = 'Combining operators with search gives you sniper-precision edits. You can delete, yank, '
      .. 'or change any arbitrary range of text by describing where it ends with a search pattern.',
    key_takeaways = {
      '`d/pattern<CR>` deletes from cursor to just before the match',
      '`y/pattern<CR>` yanks the same range for pasting elsewhere',
      '`c/pattern<CR>` deletes the range and enters insert mode',
    },
    next_lesson = '2.13',
  },
}
