-- stone/data/belts/white/lesson_06.lua
-- Lesson 1.6: Undo & Redo — u <C-r>

local C = {
  lua_fn = {
    'function calculate(a, b)',
    '  local result = a + b',
    '  return result',
    'end',
  },
  yaml_doc = {
    'title: My Document',
    'author: Jane Smith',
    'date: 2024-01-15',
  },
  python_imports = {
    'import os',
    'import sys',
    'import json',
    '',
    'def main():',
    '    pass',
  },
  config = {
    'host = "localhost"',
    'port = 8080',
    'debug = false',
    'timeout = 30',
  },
}

return {
  id = '1.6',
  belt = 1,
  lesson = 6,
  title = 'Undo & Redo',
  belt_name = 'white',
  estimated_minutes = 3,
  concepts = { 'undo', 'redo', 'undo-tree' },

  intro = {
    text = 'Mistakes happen, and Vim makes fixing them effortless. '
      .. 'Press `u` to undo the last change — each Normal-mode command or Insert-mode session '
      .. 'counts as one undo step. Press `Ctrl-r` to redo (reverse the undo). '
      .. 'You can undo and redo repeatedly to walk forward and backward through your edit history. '
      .. 'Vim actually maintains an undo tree, so even branching edits are preserved.',
    key_takeaways = {
      '`u` undoes the last change',
      '`Ctrl-r` redoes (reverses an undo)',
      'Each Normal-mode command is one undo step',
      'Each Insert-mode session (from `i` to `Esc`) is one undo step',
    },
  },

  exercises = {
    -- Exercise 1: Delete a line then undo
    -- dd then u = 3 keystrokes
    {
      instruction = 'Delete line 3 ("date: 2024-01-15") with `dd`, '
        .. 'then press `u` to undo and bring it back.',
      initial_content = C.yaml_doc,
      initial_cursor = { 3, 0 },
      par = 3,
      hints = {
        'First delete the line with `dd`.',
        'Then press `u` to undo the deletion.',
        'Optimal: `ddu`',
      },
      checkpoints = {
        { validation = {
          { type = 'buffer_match', expected = {
            'title: My Document',
            'author: Jane Smith',
          } },
        } },
      },
      validation = {
        { type = 'buffer_match', expected = C.yaml_doc },
      },
      expected_keystrokes = {
        {'d'}, {'d'}, {'u'},
      },
      filetype = 'yaml',
    },
    -- Exercise 2: Delete two lines then undo both
    -- dd dd u u = 6 keystrokes
    {
      instruction = 'Delete line 2 with `dd`, then delete the next line with `dd` again. '
        .. 'Now press `u` twice to undo both deletions.',
      initial_content = C.python_imports,
      initial_cursor = { 2, 0 },
      par = 6,
      hints = {
        'Press `dd` twice to delete two consecutive lines.',
        'Then press `u` twice to restore them both.',
        'Optimal: `dddduu`',
      },
      checkpoints = {
        { validation = {
          { type = 'buffer_match', expected = {
            'import os',
            'import json',
            '',
            'def main():',
            '    pass',
          } },
        } },
      },
      validation = {
        { type = 'buffer_match', expected = C.python_imports },
      },
      expected_keystrokes = {
        {'d'}, {'d'}, {'d'}, {'d'}, {'u'}, {'u'},
      },
      filetype = 'python',
    },
    -- Exercise 3: Delete, undo, then redo
    -- dd u <C-r> = 4 keystrokes
    -- Final state: line 1 deleted
    {
      instruction = 'Delete line 1 with `dd`, then undo with `u`, '
        .. 'then REDO the deletion with `Ctrl-r`. The line should end up deleted.',
      initial_content = C.config,
      initial_cursor = { 1, 0 },
      par = 4,
      hints = {
        'Press `dd` to delete, `u` to undo, then `Ctrl-r` to redo.',
        'Redo re-applies the change that was undone.',
        'Optimal: `ddu<C-r>`',
      },
      checkpoints = {
        -- After dd: line 1 deleted
        { validation = {
          { type = 'buffer_match', expected = {
            'port = 8080',
            'debug = false',
            'timeout = 30',
          } },
        } },
        -- After u: restored to original
        { validation = {
          { type = 'buffer_match', expected = C.config },
        } },
      },
      validation = {
        { type = 'buffer_match', expected = {
          'port = 8080',
          'debug = false',
          'timeout = 30',
        } },
      },
      expected_keystrokes = {
        {'d'}, {'d'}, {'u'}, {'ctrl','r'},
      },
      filetype = 'text',
    },
    -- Exercise 4: Delete a character then undo
    -- x u = 2 keystrokes
    {
      instruction = 'Use `x` to delete the first character of "Hello world", '
        .. 'then press `u` to undo it.',
      initial_content = { 'Hello world' },
      initial_cursor = { 1, 0 },
      par = 2,
      hints = {
        'Press `x` to delete the "H", then `u` to bring it back.',
        '`u` works for any kind of change, not just `dd`.',
        'Optimal: `xu`',
      },
      checkpoints = {
        { validation = {
          { type = 'buffer_match', expected = { 'ello world' } },
        } },
      },
      validation = {
        { type = 'buffer_match', expected = { 'Hello world' } },
      },
      expected_keystrokes = {
        {'x'}, {'u'},
      },
      filetype = 'text',
    },
    -- Exercise 5: Delete 3 lines then undo all 3
    -- dd dd dd u u u = 9 keystrokes
    {
      instruction = 'Delete lines 1 through 3 by pressing `dd` three times. '
        .. 'Then undo all three deletions by pressing `u` three times.',
      initial_content = C.config,
      initial_cursor = { 1, 0 },
      par = 9,
      hints = {
        'Press `dd` three times — each removes one line.',
        'Then press `u` three times to restore all three lines.',
        'Optimal: `dddddduuu`',
      },
      checkpoints = {
        -- After first dd: line 1 gone
        { validation = {
          { type = 'buffer_match', expected = {
            'port = 8080',
            'debug = false',
            'timeout = 30',
          } },
        } },
      },
      validation = {
        { type = 'buffer_match', expected = C.config },
      },
      expected_keystrokes = {
        {'d'}, {'d'}, {'d'}, {'d'}, {'d'}, {'d'},
        {'u'}, {'u'}, {'u'},
      },
      filetype = 'text',
    },
    -- Exercise 6: Delete, undo, redo, undo — back-and-forth
    -- dd u <C-r> u = 5 keystrokes, final state = original
    {
      instruction = 'Practice the undo/redo dance: delete line 2, undo, redo, then undo again. '
        .. 'The buffer should return to its original state.',
      initial_content = C.lua_fn,
      initial_cursor = { 2, 0 },
      par = 5,
      hints = {
        'Sequence: `dd` to delete, `u` to undo, `Ctrl-r` to redo, `u` to undo again.',
        'The final `u` leaves the buffer back in its original state.',
        'Optimal: `ddu<C-r>u`',
      },
      checkpoints = {
        -- After dd: line 2 deleted
        { validation = {
          { type = 'buffer_match', expected = {
            'function calculate(a, b)',
            '  return result',
            'end',
          } },
        } },
        -- After u: restored
        { validation = {
          { type = 'buffer_match', expected = C.lua_fn },
        } },
        -- After Ctrl-r: deleted again
        { validation = {
          { type = 'buffer_match', expected = {
            'function calculate(a, b)',
            '  return result',
            'end',
          } },
        } },
      },
      validation = {
        { type = 'buffer_match', expected = C.lua_fn },
      },
      expected_keystrokes = {
        {'d'}, {'d'}, {'u'}, {'ctrl','r'}, {'u'},
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { 'u', '<C-r>' },
  xp_base = 100,

  summary = {
    text = 'You can now fearlessly experiment with edits. Press `u` to undo any mistake '
      .. 'and `Ctrl-r` to redo if you undo too far. Each command in Normal mode and each '
      .. 'Insert-mode session is a single undo step, so Vim tracks your changes at a '
      .. 'natural granularity.',
    key_takeaways = {
      '`u` undoes the last change — press repeatedly to undo multiple steps',
      '`Ctrl-r` redoes — reverses an undo',
      'You can walk back and forth through your edit history freely',
    },
    next_lesson = '1.7',
  },
}
