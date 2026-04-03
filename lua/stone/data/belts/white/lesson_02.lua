-- stone/data/belts/white/lesson_02.lua
-- Lesson 1.2: Moving Around — h j k l navigation

return {
  id = '1.2',
  belt = 1,
  lesson = 2,
  title = 'Moving Around',
  belt_name = 'white',
  estimated_minutes = 4,
  concepts = { 'hjkl-movement', 'cursor-navigation' },

  intro = {
    text = 'In Normal mode, `h` `j` `k` `l` move the cursor: '
      .. '`h` moves left, `j` moves down, `k` moves up, and `l` moves right. '
      .. 'These keys sit on the home row of a QWERTY keyboard, so your fingers never leave their resting position. '
      .. 'It feels strange at first, but within a day it becomes second nature.',
    key_takeaways = {
      '`h` = left, `j` = down, `k` = up, `l` = right',
      'These are on the home row — much faster than arrow keys',
      'You must be in Normal mode for hjkl to work',
    },
  },

  exercises = {
    {
      instruction = 'Move the cursor down to line 5 using `j`. Your cursor starts on line 1.',
      initial_content = {
        'Line one: the quick brown fox',
        'Line two: jumps over the lazy dog',
        'Line three: pack my box with five',
        'Line four: dozen liquor jugs',
        'Line five: the end of the passage',
      },
      initial_cursor = { 1, 0 },
      par = 4,
      hints = {
        'Press `j` to move down one line.',
        'Keep pressing `j` until you reach line 5.',
        'Optimal: `jjjj` (four presses of j)',
      },
      validation = {
        { type = 'cursor_position', expected = { row = 5 } },
      },
      filetype = 'text',
    },
    {
      instruction = 'Navigate to the word "treasure" on line 3, column 22. Use `j` to go down and `l` to go right.',
      initial_content = {
        'The old map showed a path',
        'through the dark forest and',
        'finally revealed the treasure',
        'buried beneath the ancient oak.',
      },
      initial_cursor = { 1, 0 },
      par = 23,
      hints = {
        'First press `j` twice to reach line 3.',
        'Then press `l` repeatedly to reach column 22.',
        'Optimal: `jj` then `l` 21 times to reach the "t" in "treasure"',
      },
      validation = {
        { type = 'cursor_position', expected = { row = 3, col = 22 } },
      },
      filetype = 'text',
    },
    {
      instruction = 'Starting from line 4, move up to line 1 using `k`, then move right to column 10 using `l`.',
      initial_content = {
        'function greet(name)',
        '  local msg = "Hello"',
        '  print(msg .. name)',
        'end',
      },
      initial_cursor = { 4, 0 },
      par = 13,
      hints = {
        'Press `k` three times to reach line 1.',
        'Press `l` ten times to reach column 10.',
        'Optimal: `kkk` then `llllllllll`',
      },
      validation = {
        { type = 'cursor_position', expected = { row = 1, col = 10 } },
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { 'h', 'j', 'k', 'l' },
  xp_base = 100,

  summary = {
    text = 'You can now navigate without ever touching the arrow keys. '
      .. 'This might feel slow right now, but hjkl is the foundation of Vim speed. '
      .. 'Later you will learn motions that jump words, sentences, and entire paragraphs.',
    key_takeaways = {
      '`h` left, `j` down, `k` up, `l` right',
      'Stay in Normal mode to navigate',
    },
    next_lesson = '1.3',
  },
}
