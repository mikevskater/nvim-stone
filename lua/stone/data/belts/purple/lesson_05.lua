-- stone/data/belts/purple/lesson_05.lua
-- Lesson 6.5: The Black Hole Register — "_

return {
  id = '6.5',
  belt = 6,
  lesson = 5,
  title = 'The Black Hole Register',
  belt_name = 'purple',
  estimated_minutes = 5,
  concepts = { 'black-hole-register', 'delete-without-overwrite', 'register-preservation' },

  intro = {
    text = 'The black hole register `"_` is Vim\'s `/dev/null` — anything sent there vanishes. '
      .. 'When you delete with `"_d{motion}`, the deleted text does not touch the unnamed '
      .. 'register or the numbered registers. This is essential when you want to delete text '
      .. 'while preserving something you already yanked. Without `"_`, every delete would '
      .. 'overwrite the unnamed register and push the numbered stack, making your yank '
      .. 'inaccessible via plain `p`.',
    key_takeaways = {
      '`"_dd` deletes a line without affecting any register',
      '`"_d{motion}` deletes without overwriting the unnamed register',
      '`"_c{motion}` changes text without overwriting the unnamed register',
      'Use this to preserve a yank while deleting unwanted text',
    },
    demo = {
      description = 'Watch how "_dd deletes a line while keeping a previous yank available for p.',
      keystrokes = { 'y', 'y', 'j', '"', '_', 'd', 'd', 'p' },
      initial_content = {
        'important_line = true',
        'trash_line = false',
        'target_line = nil',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'Yank line 1 with `yy`. Move to line 2 and delete it with `"_dd` (black '
        .. 'hole). Move to line 3 (now line 2) and paste your yank with `p`. The yanked '
        .. 'line should appear below because `"_dd` did not overwrite the unnamed register.',
      initial_content = {
        'log.info("starting server")',
        'log.debug("this is noisy")',
        'log.info("server ready")',
      },
      initial_cursor = { 1, 0 },
      par = 7,
      hints = {
        '`"_dd` sends the deleted line to the black hole — the unnamed register keeps your yank.',
        '`yy` `j` `"_dd` `p` (7 keystrokes: y,y,j,",_,d,d,p — 8). Actually 8.',
        'Optimal: `yy` then `j` then `"_dd` then `p` = y,y,j,",_,d,d,p = 8 keystrokes.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'log.info("starting server")',
          'log.info("server ready")',
          'log.info("starting server")',
        } },
      },
      expected_keystrokes = {
        {'y'}, {'y'},
        {'j'},
        {'shift', "'"}, {'shift', '-'}, {'d'}, {'d'},
        {'p'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Yank the word `primary` on line 1 with `yiw`. On line 3, delete the word '
        .. '`backup` using `"_diw` (black hole) then paste your yank with `P`.',
      initial_content = {
        'local primary = get_connection("main")',
        'local secondary = get_connection("replica")',
        'local backup = get_connection("archive")',
      },
      initial_cursor = { 1, 6 },
      par = 12,
      hints = {
        '`"_diw` deletes the word without touching the unnamed register.',
        '`yiw` on `primary`, `jj` to line 3, `w` to `backup`, `"_diw` then `P`.',
        'Optimal: `yiw` `jj` `w` `"_diw` `P` (12 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local primary = get_connection("main")',
          'local secondary = get_connection("replica")',
          'local primary = get_connection("archive")',
        } },
      },
      expected_keystrokes = {
        {'y'}, {'i'}, {'w'},
        {'j'}, {'j'},
        {'w'},
        {'shift', "'"}, {'shift', '-'}, {'d'}, {'i'}, {'w'},
        {'shift', 'p'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Yank line 2 with `yy`. Delete lines 3 and 4 using `"_dd` on each '
        .. '(two black hole deletes). Then paste your yank below line 1 with `gg` `p`.',
      initial_content = {
        '-- keep',
        'local result = compute()',
        '-- remove this',
        '-- remove this too',
        '-- keep',
      },
      initial_cursor = { 2, 0 },
      par = 11,
      hints = {
        'Yank first, then each `"_dd` discards a line without affecting your yank.',
        '`yy` `j` `"_dd` `"_dd` `gg` `p` (11 keystrokes: y,y,j,",_,d,d,",_,d,d,g,g,p — 13).',
        'Optimal: `yy` then delete twice with `"_2dd`, then `gg` `p` = y,y,",_,2,d,d,g,g,p = 9 keystrokes.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- keep',
          'local result = compute()',
          '-- keep',
        } },
      },
      expected_keystrokes = {
        {'y'}, {'y'},
        {'j'},
        {'shift', "'"}, {'shift', '-'}, {'d'}, {'d'},
        {'shift', "'"}, {'shift', '-'}, {'d'}, {'d'},
        {'g'}, {'g'},
        {'p'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Yank line 1 with `yy`. On line 3, change `error` to `success` using '
        .. '`"_ciw` followed by typing `success` and `<Esc>`. Then go to line 5 and paste '
        .. 'your original yank with `p`. The `"_c` preserved your yank through the change.',
      initial_content = {
        'status = "complete"',
        '',
        'result = "error"',
        '',
        '-- paste status below:',
      },
      initial_cursor = { 1, 0 },
      par = 18,
      hints = {
        '`"_ciw` changes the word without storing the old word in any register.',
        '`yy`, go to line 3, position on `error`, `"_ciw` type `success` `<Esc>`, go to line 5, `p`.',
        '`"_c{motion}` is the change equivalent of `"_d{motion}` — protects your registers.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'status = "complete"',
          '',
          'result = "success"',
          '',
          '-- paste status below:',
          'status = "complete"',
        } },
      },
      expected_keystrokes = {
        {'y'}, {'y'},
        {'j'}, {'j'},
        {'f'}, {'shift', "'"}, {'l'},
        {'shift', "'"}, {'shift', '-'}, {'c'}, {'i'}, {'w'},
        {'s'}, {'u'}, {'c'}, {'c'}, {'e'}, {'s'}, {'s'},
        {'escape'},
        {'j'}, {'j'},
        {'p'},
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { '"_' },
  xp_base = 110,

  summary = {
    text = 'The black hole register `"_` lets you delete or change text without any side effects '
      .. 'on your registers. This is the key to the common "yank then replace" workflow: yank '
      .. 'what you want, `"_d` the text you don\'t want, then paste your yank. Without `"_`, '
      .. 'the delete would overwrite your yank in the unnamed register.',
    key_takeaways = {
      '`"_d{motion}` deletes into the void — no register is touched',
      '`"_c{motion}` changes without overwriting — ideal for replace workflows',
      'Essential pattern: `yiw` → move → `"_diw` → `P` to replace one word with another',
    },
    next_lesson = '6.6',
  },
}
