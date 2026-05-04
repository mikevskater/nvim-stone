-- stone/data/belts/white/lesson_03.lua
-- Lesson 1.3: Saving & Quitting — :w :q :wq :q! ZZ ZQ

local C = {
  yaml_config = {
    'server:',
    '  host: localhost',
    '  port: 8080',
    '  debug: false',
  },
  todo_list = {
    '# TODO',
    '- Buy groceries',
    '- Walk the dog',
    '- Write code',
  },
  simple_note = {
    'Meeting notes:',
    'Discussed project timeline.',
    'Next meeting: Friday.',
  },
}

return {
  id = '1.3',
  belt = 1,
  lesson = 3,
  title = 'Saving & Quitting',
  belt_name = 'white',
  estimated_minutes = 4,
  concepts = { 'command-mode', 'save-file', 'quit-vim' },

  intro = {
    text = 'To save or quit, you enter Command-line mode by pressing `:` in Normal mode. '
      .. 'A prompt appears at the bottom of the screen where you type a command and press Enter. '
      .. 'The essential commands are: `:w` (write/save), `:q` (quit), `:wq` (save and quit), '
      .. 'and `:q!` (force quit without saving — the `!` overrides the safety check). '
      .. 'Two Normal-mode shortcuts also exist: `ZZ` saves and quits, `ZQ` quits without saving. '
      .. 'In this lesson the sandbox will intercept these commands so nothing actually closes.',
    key_takeaways = {
      '`:` enters Command-line mode from Normal mode',
      '`:w` saves the file, `:q` quits',
      '`:wq` saves and quits in one step',
      '`:q!` force-quits without saving (the bang overrides)',
      '`ZZ` = `:wq`, `ZQ` = `:q!` — Normal-mode shortcuts',
    },
  },

  exercises = {
    -- Exercise 1: Type :w<CR>
    -- Keystrokes: : w <CR> = 3
    {
      instruction = 'Type `:w` followed by Enter to save the file. '
        .. 'The sandbox will intercept the command — nothing will actually be written to disk.',
      initial_content = C.yaml_config,
      initial_cursor = { 1, 0 },
      par = 3,
      hints = {
        'Press `:` to open the command line at the bottom of the screen.',
        'Type `w` and press Enter to execute the write command.',
        'Optimal: `:w<CR>`',
      },
      validation = {
        { type = 'keystroke_sequence', keys = { ':', 'w', '<CR>' } },
      },
      expected_keystrokes = {
        {'shift',';'}, {'w'}, {'enter'},
      },
      filetype = 'yaml',
    },
    -- Exercise 2: Type :q<CR>
    -- Keystrokes: : q <CR> = 3
    {
      instruction = 'Type `:q` followed by Enter to quit. '
        .. 'In a real session this would close Vim, but the sandbox will catch it.',
      initial_content = C.simple_note,
      initial_cursor = { 1, 0 },
      par = 3,
      hints = {
        'Press `:` to enter Command-line mode.',
        'Type `q` and press Enter.',
        'Optimal: `:q<CR>`',
      },
      validation = {
        { type = 'keystroke_sequence', keys = { ':', 'q', '<CR>' } },
      },
      expected_keystrokes = {
        {'shift',';'}, {'q'}, {'enter'},
      },
      filetype = 'text',
    },
    -- Exercise 3: Type :wq<CR>
    -- Keystrokes: : w q <CR> = 4
    {
      instruction = 'Type `:wq` followed by Enter to save and quit in one step. '
        .. 'This is the most common way to leave Vim after editing.',
      initial_content = C.todo_list,
      initial_cursor = { 1, 0 },
      par = 4,
      hints = {
        'Press `:` to enter Command-line mode.',
        'Type `wq` (write then quit) and press Enter.',
        'Optimal: `:wq<CR>`',
      },
      validation = {
        { type = 'keystroke_sequence', keys = { ':', 'w', 'q', '<CR>' } },
      },
      expected_keystrokes = {
        {'shift',';'}, {'w'}, {'q'}, {'enter'},
      },
      filetype = 'text',
    },
    -- Exercise 4: Type :q!<CR>
    -- Keystrokes: : q ! <CR> = 4
    {
      instruction = 'Sometimes you need to abandon changes. Type `:q!` followed by Enter '
        .. 'to force-quit without saving. The `!` tells Vim you really mean it.',
      initial_content = C.yaml_config,
      initial_cursor = { 1, 0 },
      par = 4,
      hints = {
        'Press `:` to enter Command-line mode.',
        'Type `q!` — the exclamation mark overrides the unsaved-changes warning.',
        'Optimal: `:q!<CR>`',
      },
      validation = {
        { type = 'keystroke_sequence', keys = { ':', 'q', '!', '<CR>' } },
      },
      expected_keystrokes = {
        {'shift',';'}, {'q'}, {'shift','1'}, {'enter'},
      },
      filetype = 'yaml',
    },
    -- Exercise 5: Press ZZ
    -- Keystrokes: Z Z = 2
    {
      instruction = 'Press `ZZ` (two capital Z\'s in a row) — this is the Normal-mode '
        .. 'shortcut for `:wq`. No need to enter Command-line mode.',
      initial_content = C.simple_note,
      initial_cursor = { 1, 0 },
      par = 2,
      hints = {
        'Hold Shift and press Z twice quickly.',
        'This is equivalent to typing `:wq<CR>` but faster.',
        'Optimal: `ZZ`',
      },
      validation = {
        { type = 'keystroke_sequence', keys = { 'Z', 'Z' } },
      },
      expected_keystrokes = {
        {'shift','z'}, {'shift','z'},
      },
      filetype = 'text',
    },
    -- Exercise 6: Press ZQ
    -- Keystrokes: Z Q = 2
    {
      instruction = 'Press `ZQ` — this is the Normal-mode shortcut for `:q!`. '
        .. 'It quits without saving, no command line needed.',
      initial_content = C.todo_list,
      initial_cursor = { 1, 0 },
      par = 2,
      hints = {
        'Hold Shift and press Z then Q.',
        'This is equivalent to typing `:q!<CR>` but faster.',
        'Optimal: `ZQ`',
      },
      validation = {
        { type = 'keystroke_sequence', keys = { 'Z', 'Q' } },
      },
      expected_keystrokes = {
        {'shift','z'}, {'shift','q'},
      },
      filetype = 'text',
    },
  },

  keys_introduced = { ':w', ':q', ':wq', ':q!', 'ZZ', 'ZQ' },
  xp_base = 100,

  summary = {
    text = 'You now know how to save and quit — the commands that have trapped countless '
      .. 'beginners. Remember: `:wq` (or `ZZ`) to save and leave, `:q!` (or `ZQ`) to '
      .. 'abandon changes. The `:w` command on its own saves without quitting, which is '
      .. 'useful when you want to keep editing.',
    key_takeaways = {
      '`:w` write, `:q` quit, `:wq` both, `:q!` force quit',
      '`ZZ` = save and quit, `ZQ` = quit without saving',
      'The `:` key enters Command-line mode from Normal mode',
    },
    next_lesson = '1.4',
  },
}
