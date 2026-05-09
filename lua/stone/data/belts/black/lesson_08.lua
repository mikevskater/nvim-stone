-- stone/data/belts/black/lesson_08.lua
-- Lesson 10.8: Undo Branches — u, Ctrl-r, g-, g+, :earlier, :later, :undolist

return {
  id = '10.8',
  belt = 10,
  lesson = 8,
  title = 'Undo Branches',
  belt_name = 'black',
  estimated_minutes = 8,
  concepts = { 'undo-branches', 'undo-time-travel', 'g-minus', 'g-plus', 'earlier-later' },

  intro = {
    text = 'Vim\'s undo system is not a simple linear stack — it is a full tree. Every time you '
      .. 'undo some changes and then type something new, Vim creates a new branch in the undo tree '
      .. 'rather than discarding the undone changes. `u` and `Ctrl-r` walk the current branch, but '
      .. '`g-` and `g+` walk the tree chronologically, visiting every state your buffer has ever been '
      .. 'in. The `:earlier` and `:later` commands let you time-travel by duration: `:earlier 5m` '
      .. 'restores the buffer to its state 5 minutes ago. `:undolist` shows all leaf nodes of the undo '
      .. 'tree. This is one of Vim\'s most underappreciated features.',
    key_takeaways = {
      '`u` undoes the last change; `Ctrl-r` redoes it (linear branch)',
      '`g-` goes to the chronologically older text state (across branches)',
      '`g+` goes to the chronologically newer text state (across branches)',
      '`:earlier 5m` / `:later 10s` time-travel by duration',
      '`:undolist` shows all leaf nodes of the undo tree',
    },
    demo = {
      description = 'Watch undo and redo navigate a change, then a new branch is created.',
      keystrokes = { 'A', ' world', '<Esc>', 'u', 'A', ' earth', '<Esc>' },
      initial_content = {
        'hello',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'Practice basic undo. This function has a bug — someone added `return nil` on '
        .. 'line 3. Delete that entire line using `dd`, then undo the deletion with `u` to restore it, '
        .. 'then redo the deletion with `Ctrl-r` to remove it again. The final buffer should have '
        .. 'the line removed.',
      initial_content = {
        'function validate(input)',
        '  if input == nil then',
        '  return nil',
        '    return false',
        '  end',
        '  return true',
        'end',
      },
      initial_cursor = { 3, 0 },
      par = 4,
      hints = {
        'Press `dd` to delete line 3, then `u` to undo, then `Ctrl-r` to redo the deletion.',
        'The net result is the same as `dd` alone — the exercise teaches the undo/redo cycle.',
        'Optimal: `dd` `u` `<C-r>` — 4 keystrokes (dd counts as 2, u as 1, Ctrl-r as 1).',
      },
      checkpoints = {
        -- After dd: line removed
        { validation = {
          { type = 'buffer_match', expected = {
            'function validate(input)',
            '  if input == nil then',
            '    return false',
            '  end',
            '  return true',
            'end',
          } },
        } },
        -- After u: line restored
        { validation = {
          { type = 'buffer_match', expected = {
            'function validate(input)',
            '  if input == nil then',
            '  return nil',
            '    return false',
            '  end',
            '  return true',
            'end',
          } },
        } },
      },
      validation = {
        { type = 'buffer_match', expected = {
          'function validate(input)',
          '  if input == nil then',
          '    return false',
          '  end',
          '  return true',
          'end',
        } },
      },
      expected_keystrokes = {
        {'d'}, {'d'},
        {'u'},
        {'ctrl', 'r'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Simulate working with undo branches. First, change `width` on line 1 to `w`. '
        .. 'Then undo that change with `u`. Now create a new undo branch by changing `width` to '
        .. '`size` instead. The original "change to w" branch is preserved in the undo tree but '
        .. 'your final buffer should show `size`.',
      initial_content = {
        'local width = 800',
        'local height = 600',
        'local depth = 100',
      },
      initial_cursor = { 1, 6 },
      par = 12,
      hints = {
        'Use `cw` to change `width` to `w`, press `<Esc>`, then `u` to undo.',
        'Now the cursor is back on `width`. Use `cw` again and type `size` instead.',
        'Optimal: `cw` `w` `<Esc>` `u` `cw` `size` `<Esc>` (12 keystrokes).',
      },
      checkpoints = {
        -- After first cw: width changed to w
        { validation = {
          { type = 'buffer_match', expected = {
            'local w = 800',
            'local height = 600',
            'local depth = 100',
          } },
        } },
        -- After u: restored to original
        { validation = {
          { type = 'buffer_match', expected = {
            'local width = 800',
            'local height = 600',
            'local depth = 100',
          } },
        } },
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local size = 800',
          'local height = 600',
          'local depth = 100',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'w'},
        {'w'},
        {'escape'},
        {'u'},
        {'c'}, {'w'},
        {'s'}, {'i'}, {'z'}, {'e'},
        {'escape'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'The `:earlier` command can reference change counts. Use normal editing to fix '
        .. 'this config: change `debug` to `release` on line 2 and change `false` to `true` on line 3. '
        .. 'These are two separate undo-able changes that build your undo history.',
      initial_content = {
        '-- Build configuration',
        'local mode = "debug"',
        'local optimize = false',
        'local target = "linux"',
      },
      initial_cursor = { 2, 14 },
      par = 18,
      hints = {
        'On line 2, use `ci"` to change inside quotes, type `release`, press `<Esc>`.',
        'Move to line 3 with `j`, find `false`, use `cw` to change it to `true`.',
        'Optimal: `ci"` `release` `<Esc>` `j` `$` `bcw` `true` `<Esc>` (18 keystrokes).',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- Build configuration',
          'local mode = "release"',
          'local optimize = true',
          'local target = "linux"',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'i'}, {'shift', "'"},
        {'r'}, {'e'}, {'l'}, {'e'}, {'a'}, {'s'}, {'e'},
        {'escape'},
        {'j'},
        {'shift', '4'},
        {'b'}, {'c'}, {'w'},
        {'t'}, {'r'}, {'u'}, {'e'},
        {'escape'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Complete this reference card. Replace each `???` with the correct command. '
        .. 'Line 2: `g-` visits the previous chronological state. Line 3: `g+` visits the next '
        .. 'chronological state. Line 4: `:earlier 5m` restores the buffer to 5 minutes ago.',
      initial_content = {
        '-- Undo Branch Quick Reference:',
        '-- ??? = previous chronological state',
        '-- ??? = next chronological state',
        '-- ??? = buffer state 5 minutes ago',
        '-- :undolist = show all undo tree leaves',
      },
      initial_cursor = { 2, 3 },
      par = 28,
      hints = {
        'Replace `???` on line 2 with `g-`, line 3 with `g+`, line 4 with `:earlier 5m`.',
        'Use `cW` to change each `???`, then move to the next line with `j`.',
        'Position on each `???` and change it: line 2 -> `g-`, line 3 -> `g+`, line 4 -> `:earlier 5m`.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- Undo Branch Quick Reference:',
          '-- g- = previous chronological state',
          '-- g+ = next chronological state',
          '-- :earlier 5m = buffer state 5 minutes ago',
          '-- :undolist = show all undo tree leaves',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'shift', 'w'},
        {'g'}, {'-'},
        {'escape'},
        {'j'},
        {'shift', 'b'}, {'c'}, {'shift', 'w'},
        {'g'}, {'shift', '='},
        {'escape'},
        {'j'},
        {'shift', 'b'}, {'c'}, {'shift', 'w'},
        {'shift', ';'}, {'e'}, {'a'}, {'r'}, {'l'}, {'i'}, {'e'}, {'r'},
        {'space'},
        {'5'}, {'m'},
        {'escape'},
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { 'u', 'Ctrl-r', 'g-', 'g+', ':earlier', ':later', ':undolist' },
  xp_base = 130,

  summary = {
    text = 'Vim\'s undo system is a tree, not a stack. When you undo and then make a new change, '
      .. 'the old branch is preserved — nothing is ever lost. `u` and `Ctrl-r` navigate the current '
      .. 'branch linearly, while `g-` and `g+` walk chronologically across all branches. '
      .. '`:earlier` and `:later` let you time-travel by duration or change count. Use `:undolist` '
      .. 'to see all leaf nodes. Combined with persistent undo (`:set undofile`), your entire editing '
      .. 'history survives across sessions.',
    key_takeaways = {
      '`u` / `Ctrl-r` navigate the current undo branch linearly',
      '`g-` / `g+` walk chronologically across all undo branches',
      '`:earlier 5m` / `:later 10s` time-travel by duration',
      '`:undolist` shows all leaf nodes of the undo tree',
    },
    next_lesson = '10.9',
  },
}
