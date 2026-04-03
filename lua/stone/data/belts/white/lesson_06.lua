-- stone/data/belts/white/lesson_06.lua
-- Lesson 1.6: Undo & Redo — u Ctrl-r

return {
  id = '1.6',
  belt = 1,
  lesson = 6,
  title = 'Undo & Redo',
  belt_name = 'white',
  estimated_minutes = 3,
  concepts = { 'undo', 'redo', 'undo-tree' },

  intro = {
    text = 'Made a mistake? Press `u` to undo the last change. '
      .. 'Changed your mind about the undo? Press `Ctrl-r` to redo. '
      .. 'Vim remembers a full tree of changes, so you can undo and redo many steps back and forth. '
      .. 'One important detail: everything you type in a single Insert mode session counts as one undo step.',
    key_takeaways = {
      '`u` undoes the last change',
      '`Ctrl-r` redoes (reverses an undo)',
      'Each Insert mode session is one undo step',
      'You can undo many times in a row',
    },
  },

  exercises = {
    {
      instruction = 'This function has been broken by a bad edit. The word "result" was changed to "banana". Use `u` to undo and restore the original code.',
      initial_content = {
        'function calculate(a, b)',
        '  local banana = a + b',
        '  return banana',
        'end',
      },
      initial_cursor = { 1, 0 },
      par = 1,
      hints = {
        'Press `u` to undo the last change.',
        'The buffer should revert to its previous state.',
        'Optimal: `u`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'function calculate(a, b)',
          '  local result = a + b',
          '  return result',
          'end',
        } },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Delete line 2 with `dd`, then immediately undo the deletion with `u` to bring it back.',
      initial_content = {
        'title: My Document',
        'author: Jane Smith',
        'date: 2026-01-15',
      },
      initial_cursor = { 2, 0 },
      par = 4,
      hints = {
        'Press `dd` to delete the current line.',
        'Press `u` to undo and restore the line.',
        'Optimal: `ddu`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'title: My Document',
          'author: Jane Smith',
          'date: 2026-01-15',
        } },
      },
      filetype = 'yaml',
    },
    {
      instruction = 'Delete lines 2 and 3 using `dd` twice. Then use `u` twice to undo both deletions, restoring all lines.',
      initial_content = {
        'import os',
        'import sys',
        'import json',
        '',
        'def main():',
        '    pass',
      },
      initial_cursor = { 2, 0 },
      par = 6,
      hints = {
        'Press `dd` twice to delete lines 2 and 3.',
        'Press `u` twice to undo both deletions.',
        'Optimal: `dddduuu` — wait, `dddd` deletes two lines, then `uu` undoes both.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'import os',
          'import sys',
          'import json',
          '',
          'def main():',
          '    pass',
        } },
      },
      filetype = 'python',
    },
  },

  keys_introduced = { 'u', '<C-r>' },
  xp_base = 100,

  summary = {
    text = 'Undo and redo are your safety net. No matter what you do, `u` can take it back. '
      .. 'This frees you to experiment boldly — try a change, and if it does not work, just undo.',
    key_takeaways = {
      '`u` to undo, `Ctrl-r` to redo',
      'Experiment freely — undo is always there',
    },
    next_lesson = '1.7',
  },
}
