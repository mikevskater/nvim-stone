-- stone/data/belts/white/lesson_12.lua
-- Lesson 1.12: Putting It Together — White Belt capstone

return {
  id = '1.12',
  belt = 1,
  lesson = 12,
  title = 'Putting It Together',
  belt_name = 'white',
  estimated_minutes = 5,
  concepts = { 'combined-navigation', 'mode-switching', 'word-motions-applied', 'file-nav-applied', 'search-applied' },

  intro = {
    text = 'Time to combine everything from the White Belt. These exercises require mode switching, insertion, deletion, and navigation. There is no single right way — but efficient solutions use fewer keystrokes.',
    key_takeaways = {
      'Real editing combines motions, mode switches, and operators fluidly',
      'Think destination first, then pick the fastest motion',
    },
  },

  exercises = {
    {
      instruction = "Fix the typo: 'fucntion' should be 'function'. Use search to find it, then correct it.",
      initial_content = {
        'local M = {}',
        '',
        '--- Create a new handler',
        '--- @param name string',
        'fucntion M.create(name)',
        '  return { name = name, active = true }',
        'end',
        '',
        'return M',
      },
      initial_cursor = { 1, 0 },
      par = 15,
      hints = {
        "Use `/fucntion` then Enter to jump to the typo.",
        "Use `cw` to change the word, type `function`, press Escape.",
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local M = {}',
          '',
          '--- Create a new handler',
          '--- @param name string',
          'function M.create(name)',
          '  return { name = name, active = true }',
          'end',
          '',
          'return M',
        } },
      },
    },
    {
      instruction = "Navigate to line 6, go to end of line, and append: ' -- default values'",
      initial_content = {
        'local M = {}',
        '',
        'function M.create(name)',
        '  return {',
        '    name = name,',
        '    active = true,',
        '  }',
        'end',
        '',
        'return M',
      },
      initial_cursor = { 1, 0 },
      par = 14,
      hints = {
        "Use `6G` to jump to line 6, then `A` to append at end of line.",
        "Type ` -- default values` (with leading space) then press Escape.",
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local M = {}',
          '',
          'function M.create(name)',
          '  return {',
          '    name = name,',
          '    active = true, -- default values',
          '  }',
          'end',
          '',
          'return M',
        } },
      },
    },
    {
      instruction = "Delete the two blank lines (lines 4 and 6) so only code lines remain.",
      initial_content = {
        'local a = 1',
        'local b = 2',
        'local c = 3',
        '',
        'local d = 4',
        '',
        'local e = 5',
      },
      initial_cursor = { 1, 0 },
      par = 6,
      hints = {
        "Use `4G` to jump to line 4, then `dd` to delete.",
        "The next blank line is now below — press `dd` again.",
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local a = 1',
          'local b = 2',
          'local c = 3',
          'local d = 4',
          'local e = 5',
        } },
      },
    },
  },

  keys_introduced = {},
  xp_base = 100,

  summary = {
    text = 'Congratulations — you have completed the White Belt! You can now switch modes, insert and delete text, navigate by character, word, line, paragraph, and file, and use search to jump anywhere.',
    key_takeaways = {
      'Vim editing is about composing small, precise actions',
      'Practice these basics until they become automatic',
    },
    next_lesson = nil,
  },
}
