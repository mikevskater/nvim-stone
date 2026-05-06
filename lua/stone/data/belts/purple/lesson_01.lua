-- stone/data/belts/purple/lesson_01.lua
-- Lesson 6.1: The Unnamed & Numbered Registers — "" "0-"9

return {
  id = '6.1',
  belt = 6,
  lesson = 1,
  title = 'The Unnamed & Numbered Registers',
  belt_name = 'purple',
  estimated_minutes = 6,
  concepts = { 'unnamed-register', 'yank-register', 'numbered-registers', 'delete-history' },

  intro = {
    text = 'Every time you yank or delete text, Vim stores it in registers — think of them as '
      .. 'named clipboards. The unnamed register `""` always holds the text from your last yank '
      .. 'or delete. Register `"0` specifically holds the last yanked text (not deleted). Registers '
      .. '`"1` through `"9` form a delete history: `"1` has the most recent delete, `"2` the one '
      .. 'before that, and so on. Understanding these registers lets you recover text you thought '
      .. 'was gone and paste exactly what you intend.',
    key_takeaways = {
      '`""` is the unnamed register — holds the last yank or delete',
      '`"0` always holds the last yank (unaffected by deletes)',
      '`"1`-`"9` hold the last 9 deletes in order (most recent first)',
      '`p` pastes from `""` by default; `"0p` pastes the last yank specifically',
    },
    demo = {
      description = 'Watch how yanking a line preserves it in "0 even after deleting another line.',
      keystrokes = { 'y', 'y', 'j', 'd', 'd', '"', '0', 'p' },
      initial_content = {
        'keep_this_line = true',
        'delete_me = false',
        'other_code = nil',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'Yank the first line with `yy`. Then move to line 3 and delete it with `dd`. '
        .. 'Now paste the yanked line below with `"0p`. The `"0` register preserves your yank '
        .. 'even after deleting.',
      initial_content = {
        'local header = "Authorization"',
        'local url = "https://api.example.com"',
        'local timeout = 30',
        'local retries = 3',
      },
      initial_cursor = { 1, 0 },
      par = 7,
      hints = {
        '`yy` yanks the current line. After yanking, `"0` holds that line.',
        'Move to line 3 with `jj`, delete with `dd`, then use `"0p` to paste the yank.',
        'Optimal: `yy` `jj` `dd` `"0p` (7 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local header = "Authorization"',
          'local url = "https://api.example.com"',
          'local retries = 3',
          'local header = "Authorization"',
        } },
      },
      expected_keystrokes = {
        {'y'}, {'y'},
        {'j'}, {'j'},
        {'d'}, {'d'},
        {'shift', "'"}, {'0'}, {'p'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Delete line 1 with `dd`, then delete line 1 again (which was originally line 2). '
        .. 'Now paste the first deleted line using `"2p`. Register `"2` holds the second-most-recent '
        .. 'delete.',
      initial_content = {
        'first_deleted = 1',
        'second_deleted = 2',
        'stay_here = 3',
      },
      initial_cursor = { 1, 0 },
      par = 7,
      hints = {
        'Each `dd` pushes previous deletes down: after two deletes, `"1` has the latest and `"2` the earlier one.',
        'Delete line 1 twice with `dd` `dd`, then paste with `"2p`.',
        'Optimal: `dd` `dd` `"2p` (7 keystrokes: d,d,d,d,",2,p)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'stay_here = 3',
          'first_deleted = 1',
        } },
      },
      expected_keystrokes = {
        {'d'}, {'d'},
        {'d'}, {'d'},
        {'shift', "'"}, {'2'}, {'p'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Yank the word `server` on line 1 using `yiw`. Move to line 3 and delete the '
        .. 'word `FIXME` with `diw`. Now paste the yanked word with `"0P` (uppercase P to paste before '
        .. 'cursor). The `"0` register still has `server` despite the delete.',
      initial_content = {
        'local server = create_connection()',
        'local db = open_database()',
        'local FIXME = start_listener()',
      },
      initial_cursor = { 1, 6 },
      par = 10,
      hints = {
        '`yiw` yanks the word under the cursor. `diw` deletes the word under the cursor.',
        'After `yiw` on `server`, go to line 3 (`jj`), position on `FIXME`, then `diw` `"0P`.',
        'Optimal: `yiw` `jj` `w` `diw` `"0P` (10 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local server = create_connection()',
          'local db = open_database()',
          'local server = start_listener()',
        } },
      },
      expected_keystrokes = {
        {'y'}, {'i'}, {'w'},
        {'j'}, {'j'},
        {'w'},
        {'d'}, {'i'}, {'w'},
        {'shift', "'"}, {'0'}, {'shift', 'p'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Delete lines 2, 3, and 4 one at a time using `dd` on each. Then go to the '
        .. 'bottom and paste the second delete (line 3 originally) using `"2p`.',
      initial_content = {
        '-- config start',
        'host = "localhost"',
        'port = 8080',
        'debug = true',
        '-- config end',
      },
      initial_cursor = { 2, 0 },
      par = 10,
      hints = {
        'Delete lines 2, 3, 4 in sequence. After 3 deletes, `"1` has the last, `"2` the middle, `"3` the first.',
        'After deleting, move to the last line with `G`, then `"2p` to paste `port = 8080`.',
        'Optimal: `dd` `dd` `dd` `G` `"2p` (10 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- config start',
          '-- config end',
          'port = 8080',
        } },
      },
      expected_keystrokes = {
        {'d'}, {'d'},
        {'d'}, {'d'},
        {'d'}, {'d'},
        {'shift', 'g'},
        {'shift', "'"}, {'2'}, {'p'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Yank line 1 with `yy`, then move to line 4 and paste it below with `p`. '
        .. 'This uses the unnamed register `""` which holds the last yank.',
      initial_content = {
        'require("logging")',
        '',
        'function init()',
        '  setup()',
        'end',
      },
      initial_cursor = { 1, 0 },
      par = 5,
      hints = {
        '`yy` copies the current line to both `""` and `"0`. Plain `p` pastes from `""`.',
        'Yank line 1 with `yy`, move to line 4 with `3j`, paste with `p`.',
        'Optimal: `yy` `3j` `p` (5 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'require("logging")',
          '',
          'function init()',
          '  setup()',
          'require("logging")',
          'end',
        } },
      },
      expected_keystrokes = {
        {'y'}, {'y'},
        {'3'}, {'j'},
        {'p'},
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { '""', '"0', '"1', '"2', '"3', '"4', '"5', '"6', '"7', '"8', '"9' },
  xp_base = 120,

  summary = {
    text = 'The unnamed register `""` is the default target for all yanks and deletes. Register `"0` '
      .. 'specifically preserves your last yank, making it invaluable when you need to delete something '
      .. 'and then paste what you originally copied. Registers `"1` through `"9` keep a rolling history '
      .. 'of your deletes, so nothing is truly lost.',
    key_takeaways = {
      '`""` holds the last yank or delete — `p` pastes from here by default',
      '`"0` always holds the last yank, unaffected by deletes — use `"0p` after deleting',
      '`"1`-`"9` are a delete history stack — `"1` is most recent, `"9` is oldest',
    },
    next_lesson = '6.2',
  },
}
