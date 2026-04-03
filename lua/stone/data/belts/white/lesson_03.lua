-- stone/data/belts/white/lesson_03.lua
-- Lesson 1.3: Saving & Quitting — :w :q :wq :q! ZZ ZQ

return {
  id = '1.3',
  belt = 1,
  lesson = 3,
  title = 'Saving & Quitting',
  belt_name = 'white',
  estimated_minutes = 3,
  concepts = { 'command-mode', 'save-file', 'quit-vim' },

  intro = {
    text = 'To save or quit, you use Command-line mode. Press `:` in Normal mode to open the command line at the bottom of the screen. '
      .. 'The essential commands are: `:w` (write/save), `:q` (quit), `:wq` (save and quit), and `:q!` (force quit without saving). '
      .. 'Two Normal-mode shortcuts exist: `ZZ` saves and quits, `ZQ` quits without saving. '
      .. 'In this lesson we will practice typing these commands. The sandbox will intercept them so nothing actually closes.',
    key_takeaways = {
      '`:w` saves the file',
      '`:q` quits (fails if unsaved changes exist)',
      '`:wq` saves and quits',
      '`:q!` force-quits without saving',
      '`ZZ` = `:wq`, `ZQ` = `:q!`',
    },
  },

  exercises = {
    {
      instruction = 'This file has been modified. Practice saving by adding the text "saved" on line 2. This simulates what you would do before typing `:w`.',
      initial_content = {
        'server:',
        '  port: 8080',
        '  host: localhost',
      },
      initial_cursor = { 2, 0 },
      par = 10,
      hints = {
        'Press `o` to open a new line below and enter Insert mode.',
        'Type "  status: saved" and press `Esc`.',
        'In real usage, you would then type `:w` to write the file.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'server:',
          '  port: 8080',
          '  status: saved',
          '  host: localhost',
        } },
      },
      filetype = 'yaml',
    },
    {
      instruction = 'Type the command `:wq` followed by Enter. The sandbox will catch it. This is how you save and quit in one step.',
      initial_content = {
        'This file is ready to save.',
        'Type :wq to write and quit.',
      },
      initial_cursor = { 1, 0 },
      par = 4,
      hints = {
        'Press `:` to enter Command-line mode.',
        'Type `wq` and press Enter.',
        'Optimal: `:wq<Enter>`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'This file is ready to save.',
          'Type :wq to write and quit.',
        } },
      },
      filetype = 'text',
    },
    {
      instruction = 'Sometimes you want to abandon your changes. Add the word "mistake" at the end of line 1, then undo it with `u`. This is what you would do instead of `:q!` — revert and keep working.',
      initial_content = {
        'The server config looks correct.',
        'No changes needed here.',
      },
      initial_cursor = { 1, 0 },
      par = 12,
      hints = {
        'Press `A` to append at end of line 1, type " mistake", press `Esc`.',
        'Then press `u` to undo the change.',
        'The buffer should be back to its original state.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'The server config looks correct.',
          'No changes needed here.',
        } },
      },
      filetype = 'text',
    },
  },

  keys_introduced = { ':w', ':q', ':wq', ':q!', 'ZZ', 'ZQ' },
  xp_base = 100,

  summary = {
    text = 'You now know how to save and quit — the commands that have trapped countless beginners. '
      .. 'Remember: `:wq` to save and leave, `:q!` to abandon changes. '
      .. 'In Normal mode, `ZZ` and `ZQ` are the quick equivalents.',
    key_takeaways = {
      '`:w` write, `:q` quit, `:wq` both, `:q!` force quit',
      '`ZZ` = save+quit, `ZQ` = quit without saving',
    },
    next_lesson = '1.4',
  },
}
