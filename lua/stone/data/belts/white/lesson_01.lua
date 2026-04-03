-- stone/data/belts/white/lesson_01.lua
-- Lesson 1.1: The Two Worlds — Normal mode vs Insert mode

return {
  id = '1.1',
  belt = 1,
  lesson = 1,
  title = 'The Two Worlds',
  belt_name = 'white',
  estimated_minutes = 3,
  concepts = { 'normal-mode', 'insert-mode', 'mode-switching' },

  intro = {
    text = 'Vim has two primary modes: Normal mode and Insert mode. '
      .. 'In Normal mode, every key is a command — you move, delete, copy, and paste. '
      .. 'In Insert mode, keys type text just like any other editor. '
      .. 'Press `i` to enter Insert mode, and `Esc` to return to Normal mode. '
      .. 'You will spend most of your time in Normal mode, dipping into Insert mode only to add text.',
    key_takeaways = {
      'Normal mode is for commands, Insert mode is for typing',
      'Press `i` to enter Insert mode',
      'Press `Esc` to return to Normal mode',
      'You start in Normal mode when you open a file',
    },
  },

  exercises = {
    {
      instruction = 'You are in Normal mode. Press `i` to enter Insert mode, then type "Hello" (without quotes) at the beginning of line 1.',
      initial_content = { '' },
      initial_cursor = { 1, 0 },
      par = 6,
      hints = {
        'Press `i` to enter Insert mode — the cursor should not move.',
        'Now type the word Hello.',
        'Optimal: `iHello`',
      },
      validation = {
        { type = 'buffer_match', expected = { 'Hello' } },
      },
      filetype = 'text',
    },
    {
      instruction = 'The buffer contains a sentence with a typo. Enter Insert mode with `i`, fix the word "wrld" to "world", then press `Esc` to return to Normal mode.',
      initial_content = { 'Hello, wrld!' },
      initial_cursor = { 1, 8 },
      par = 9,
      hints = {
        'Your cursor is on the "l" in "wrld". Press `i` to insert before the cursor.',
        'Type "o" to insert the missing letter, then press `Esc`.',
        'Optimal: `io<Esc>`',
      },
      validation = {
        { type = 'buffer_match', expected = { 'Hello, world!' } },
      },
      filetype = 'text',
    },
    {
      instruction = 'Practice switching modes: enter Insert mode, type "vim is powerful", then return to Normal mode. The cursor should end up on the last character you typed.',
      initial_content = { '' },
      initial_cursor = { 1, 0 },
      par = 16,
      hints = {
        'Press `i` to enter Insert mode.',
        'Type: vim is powerful',
        'Press `Esc` to go back to Normal mode.',
      },
      validation = {
        { type = 'buffer_match', expected = { 'vim is powerful' } },
      },
      filetype = 'text',
    },
  },

  keys_introduced = { 'i', '<Esc>' },
  xp_base = 100,

  summary = {
    text = 'You now know the most fundamental concept in Vim: there are two worlds. '
      .. 'Normal mode is your home base — you will always return here. '
      .. 'Insert mode is where you type, but you visit it briefly and leave.',
    key_takeaways = {
      '`i` enters Insert mode, `Esc` returns to Normal mode',
      'Normal mode is the default — always come back to it',
    },
    next_lesson = '1.2',
  },
}
