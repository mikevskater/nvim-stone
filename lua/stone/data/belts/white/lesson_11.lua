-- stone/data/belts/white/lesson_11.lua
-- Lesson 1.11: Sentence & Paragraph Jumps — ( ) { }

return {
  id = '1.11',
  belt = 1,
  lesson = 11,
  title = 'Sentence & Paragraph Jumps',
  belt_name = 'white',
  estimated_minutes = 3,
  concepts = { 'paragraph-forward', 'paragraph-backward', 'sentence-forward', 'sentence-backward' },

  intro = {
    text = '`}` jumps to the next blank line (paragraph boundary), `{` to the previous. `)` and `(` move by sentence. In code, paragraph motions are especially useful because functions are separated by blank lines.',
    key_takeaways = {
      '`}` and `{` move by paragraph (blank-line boundaries)',
      '`)` and `(` move by sentence',
    },
  },

  exercises = {
    {
      instruction = "Your cursor is on line 1. Use `}` to jump to the first blank line.",
      initial_content = {
        'function greet(name)',
        '  return "Hello, " .. name',
        'end',
        '',
        'function farewell(name)',
        '  return "Goodbye, " .. name',
        'end',
        '',
        'function ask(question)',
        '  return question .. "?"',
        'end',
      },
      initial_cursor = { 1, 0 },
      par = 1,
      hints = {
        "`}` jumps forward to the next blank line.",
      },
      validation = {
        { type = 'cursor_position', expected = { row = 4, col = 0 } },
      },
    },
    {
      instruction = "Your cursor is on line 4. Press `}` again to jump to the next paragraph boundary.",
      initial_content = {
        'function greet(name)',
        '  return "Hello, " .. name',
        'end',
        '',
        'function farewell(name)',
        '  return "Goodbye, " .. name',
        'end',
        '',
        'function ask(question)',
        '  return question .. "?"',
        'end',
      },
      initial_cursor = { 4, 0 },
      par = 1,
      hints = {
        "Press `}` to jump to the next blank line.",
      },
      validation = {
        { type = 'cursor_position', expected = { row = 8, col = 0 } },
      },
    },
    {
      instruction = "Your cursor is on line 8. Use `{` to jump back to the previous paragraph boundary.",
      initial_content = {
        'function greet(name)',
        '  return "Hello, " .. name',
        'end',
        '',
        'function farewell(name)',
        '  return "Goodbye, " .. name',
        'end',
        '',
        'function ask(question)',
        '  return question .. "?"',
        'end',
      },
      initial_cursor = { 8, 0 },
      par = 1,
      hints = {
        "`{` jumps backward to the previous blank line.",
      },
      validation = {
        { type = 'cursor_position', expected = { row = 4, col = 0 } },
      },
    },
  },

  keys_introduced = { '(', ')', '{', '}' },
  xp_base = 100,

  summary = {
    text = 'Paragraph motions let you jump between logical blocks separated by blank lines.',
    key_takeaways = {
      '`}` and `{` jump by blank-line-delimited blocks',
      'Combine with counts: `3}` jumps forward three paragraphs',
    },
    next_lesson = '1.12',
  },
}
