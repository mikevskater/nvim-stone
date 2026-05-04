-- stone/data/belts/white/lesson_02.lua
-- Lesson 1.2: Moving Around — h j k l navigation

local C = {
  code_block = {
    'function setup()',
    '  local width = 80',
    '  local height = 24',
    '  local title = "App"',
    '  return { width, height, title }',
    'end',
  },
  prose = {
    'The quick brown fox jumps',
    'over the lazy dog near the',
    'old stone wall beside the',
    'river that flows to the sea',
    'under the bright blue sky',
  },
  grid = {
    'A B C D E F G H',
    'I J K L M N O P',
    'Q R S T U V W X',
    'Y Z 1 2 3 4 5 6',
  },
}

return {
  id = '1.2',
  belt = 1,
  lesson = 2,
  title = 'Moving Around',
  belt_name = 'white',
  estimated_minutes = 5,
  concepts = { 'hjkl-movement', 'cursor-navigation' },

  intro = {
    text = 'In Normal mode, the keys `h`, `j`, `k`, and `l` move the cursor. '
      .. '`h` moves left, `j` moves down, `k` moves up, and `l` moves right. '
      .. 'These keys sit on the home row of a QWERTY keyboard, so your fingers '
      .. 'never leave their resting position. It feels strange at first, but with '
      .. 'practice this becomes faster than reaching for arrow keys.',
    key_takeaways = {
      '`h` = left, `l` = right (think: h is on the left side, l is on the right)',
      '`j` = down, `k` = up (think: j hangs below the line, k kicks upward)',
      'Stay on the home row — avoid arrow keys',
      'These motions work everywhere in Vim, not just in files',
    },
  },

  exercises = {
    -- Exercise 1: Move down 4 lines with j
    -- From {1,0} to row 5: j j j j = 4
    {
      instruction = 'Move down to line 5 using the `j` key. Each press of `j` moves one line down.',
      initial_content = C.prose,
      initial_cursor = { 1, 0 },
      par = 4,
      hints = {
        'Press `j` to move one line down. You need to reach line 5.',
        'You are on line 1, so you need four presses of `j`.',
        'Optimal: `jjjj`',
      },
      validation = {
        { type = 'cursor_position', expected = { row = 5 } },
      },
      expected_keystrokes = {
        {'j'}, {'j'}, {'j'}, {'j'},
      },
      filetype = 'text',
    },
    -- Exercise 2: Move right 10 columns with l
    -- From {1,0} to col 10: l x 10 = 10
    {
      instruction = 'Move right to column 10 using the `l` key. '
        .. 'Each press of `l` moves one character to the right.',
      initial_content = C.prose,
      initial_cursor = { 1, 0 },
      par = 10,
      hints = {
        'Press `l` repeatedly to move right along the line.',
        'You need to reach column 10 — that is 10 presses of `l`.',
        'Optimal: `llllllllll` (10 times)',
      },
      validation = {
        { type = 'cursor_position', expected = { row = 1, col = 10 } },
      },
      expected_keystrokes = {
        {'l'}, {'l'}, {'l'}, {'l'}, {'l'}, {'l'}, {'l'}, {'l'}, {'l'}, {'l'},
      },
      filetype = 'text',
    },
    -- Exercise 3: Move up 5 lines with k
    -- From {6,0} to row 1: k x 5 = 5
    {
      instruction = 'You are on line 6. Move up to line 1 using the `k` key.',
      initial_content = C.code_block,
      initial_cursor = { 6, 0 },
      par = 5,
      hints = {
        'Press `k` to move one line up.',
        'You are on line 6 and need to reach line 1 — that is 5 presses.',
        'Optimal: `kkkkk`',
      },
      validation = {
        { type = 'cursor_position', expected = { row = 1 } },
      },
      expected_keystrokes = {
        {'k'}, {'k'}, {'k'}, {'k'}, {'k'},
      },
      filetype = 'lua',
    },
    -- Exercise 4: Move left 10 columns with h
    -- From {1,15} to col 5: h x 10 = 10
    {
      instruction = 'You are at column 15. Move left to column 5 using the `h` key.',
      initial_content = C.prose,
      initial_cursor = { 1, 15 },
      par = 10,
      hints = {
        'Press `h` to move one character to the left.',
        'You need to move from column 15 to column 5 — that is 10 presses.',
        'Optimal: `hhhhhhhhhh` (10 times)',
      },
      validation = {
        { type = 'cursor_position', expected = { row = 1, col = 5 } },
      },
      expected_keystrokes = {
        {'h'}, {'h'}, {'h'}, {'h'}, {'h'}, {'h'}, {'h'}, {'h'}, {'h'}, {'h'},
      },
      filetype = 'text',
    },
    -- Exercise 5: Navigate to row 3, col 4 (the 'S' in grid)
    -- From {1,0}: j j l l l l = 6
    {
      instruction = 'Navigate to the letter "S" in the grid — it is on line 3, column 4. '
        .. 'Combine `j` and `l` to reach it.',
      initial_content = C.grid,
      initial_cursor = { 1, 0 },
      par = 6,
      hints = {
        'You need to go down 2 lines and right 4 columns.',
        'Press `j` twice then `l` four times (or mix them in any order).',
        'Optimal: `jjllll`',
      },
      validation = {
        { type = 'cursor_position', expected = { row = 3, col = 4 } },
      },
      expected_keystrokes = {
        {'j'}, {'j'},
        {'l'}, {'l'}, {'l'}, {'l'},
      },
      filetype = 'text',
    },
    -- Exercise 6: Navigate from {6,0} to {2,8}
    -- k k k k l l l l l l l l = 4 + 8 = 12
    {
      instruction = 'Navigate from line 6 to line 2, column 8. The target is the "w" '
        .. 'in "width" on the second line of the code.',
      initial_content = C.code_block,
      initial_cursor = { 6, 0 },
      par = 12,
      hints = {
        'You need to move up 4 lines and right 8 columns.',
        'Use `k` to go up, then `l` to go right.',
        'Optimal: `kkkkllllllll`',
      },
      validation = {
        { type = 'cursor_position', expected = { row = 2, col = 8 } },
      },
      expected_keystrokes = {
        {'k'}, {'k'}, {'k'}, {'k'},
        {'l'}, {'l'}, {'l'}, {'l'}, {'l'}, {'l'}, {'l'}, {'l'},
      },
      filetype = 'lua',
    },
    -- Exercise 7: Navigate from {4,20} to {1,0}
    -- k k k = 3 up, h x 20 = 20 left. Total = 23
    {
      instruction = 'Navigate from line 4, column 20 all the way to line 1, column 0. '
        .. 'This is a long journey — later you will learn faster ways to do this.',
      initial_content = C.prose,
      initial_cursor = { 4, 20 },
      par = 23,
      hints = {
        'Move up with `k` (3 times) and left with `h` (20 times).',
        'Later you will learn motions like `gg` and `0` that make this instant.',
        'Optimal: `kkk` then `h` twenty times (23 keystrokes total)',
      },
      validation = {
        { type = 'cursor_position', expected = { row = 1, col = 0 } },
      },
      expected_keystrokes = {
        {'k'}, {'k'}, {'k'},
        {'h'}, {'h'}, {'h'}, {'h'}, {'h'}, {'h'}, {'h'}, {'h'}, {'h'}, {'h'},
        {'h'}, {'h'}, {'h'}, {'h'}, {'h'}, {'h'}, {'h'}, {'h'}, {'h'}, {'h'},
      },
      filetype = 'text',
    },
  },

  keys_introduced = { 'h', 'j', 'k', 'l' },
  xp_base = 100,

  summary = {
    text = 'You can now move in all four directions without leaving the home row. '
      .. 'These four keys are the foundation of all Vim navigation. '
      .. 'Every advanced motion you will learn later builds on top of h j k l.',
    key_takeaways = {
      '`h` left, `j` down, `k` up, `l` right',
      'Stay on the home row — speed comes from not reaching for arrow keys',
      'Later lessons will teach much faster ways to navigate',
    },
    next_lesson = '1.3',
  },
}
