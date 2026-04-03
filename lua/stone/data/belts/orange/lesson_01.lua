-- stone/data/belts/orange/lesson_01.lua
-- Lesson 3.1: Word Text Objects — iw aw iW aW

return {
  id = '3.1',
  belt = 3,
  lesson = 1,
  title = 'Word Text Objects',
  belt_name = 'orange',
  estimated_minutes = 4,
  concepts = { 'word-text-object', 'WORD-text-object', 'inner-vs-around' },

  intro = {
    text = 'Text objects let you operate on structured chunks of text regardless of where your cursor sits '
      .. 'within them. `iw` ("inner word") selects the word under the cursor — no surrounding spaces. '
      .. '`aw` ("a word") selects the word plus one adjacent space. The uppercase variants `iW` and `aW` '
      .. 'work on WORDs — sequences of non-blank characters — so punctuation like hyphens and dots are '
      .. 'included. Combined with operators like `c`, `d`, and `y`, text objects are faster than motions '
      .. 'because you don\'t need to position your cursor at the start of the target first.',
    key_takeaways = {
      '`iw` selects the word under the cursor (inner word, no surrounding space)',
      '`aw` selects the word plus one adjacent space (a word)',
      '`iW`/`aW` work on WORDs (non-blank sequences including punctuation)',
      'Text objects work from anywhere inside the target — no need to be at the start',
    },
  },

  exercises = {
    {
      instruction = 'Rename the variable `count` to `total` in the assignment. Your cursor is in the '
        .. 'middle of "count". Use `ciw` to change the inner word, then type the replacement.',
      initial_content = {
        'def summarize(items):',
        '    count = len(items)',
        '    return f"{count} items found"',
      },
      initial_cursor = { 2, 7 },
      par = 9,
      hints = {
        'You need to change the word under the cursor. A text object works from any position inside the word.',
        '`ciw` deletes the word under the cursor and enters Insert mode — then type "total".',
        'Optimal: `ciwtotal<Esc>` (9 keystrokes: c, i, w, t, o, t, a, l, Esc)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'def summarize(items):',
          '    total = len(items)',
          '    return f"{count} items found"',
        } },
      },
      filetype = 'python',
    },
    {
      instruction = 'Delete the word "very " (including the trailing space) from the comment. '
        .. 'Your cursor is on the "v" of "very". Use `daw` to delete the word and its surrounding space.',
      initial_content = {
        '-- This function is very important for the pipeline',
        'local function process(data)',
        '  return transform(data)',
        'end',
      },
      initial_cursor = { 1, 23 },
      par = 3,
      hints = {
        '`daw` deletes "a word" — the word plus one adjacent space.',
        'Unlike `dw`, `daw` handles spacing cleanly so you don\'t end up with double spaces.',
        'Optimal: `daw` (3 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- This function is important for the pipeline',
          'local function process(data)',
          '  return transform(data)',
          'end',
        } },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Delete the WORD "user.profile.name" without the surrounding spaces. Your cursor is '
        .. 'on the period between "user" and "profile". Use `diW` to delete the entire dotted path.',
      initial_content = {
        'const label = user.profile.name || "Anonymous";',
      },
      initial_cursor = { 1, 18 },
      par = 3,
      hints = {
        'A WORD is any sequence of non-blank characters. Dots and periods are part of the WORD.',
        '`diW` deletes the inner WORD — the whole "user.profile.name" without surrounding spaces.',
        'Optimal: `diW` (3 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'const label =  || "Anonymous";',
        } },
      },
      filetype = 'javascript',
    },
    {
      instruction = 'Yank the word "server" without deleting it. Your cursor is on the "r" '
        .. 'of "server". Use `yiw` to yank the inner word into the default register.',
      initial_content = {
        'local server = connect("db01")',
        'local client = nil',
      },
      initial_cursor = { 1, 8 },
      par = 3,
      hints = {
        '`yiw` yanks the word under the cursor without deleting it or moving the cursor.',
        'The yanked text will be in the default register, ready to paste with `p` or `P`.',
        'Optimal: `yiw` (3 keystrokes)',
      },
      validation = {
        { type = 'cursor_position', expected = { row = 1, col = 6 } },
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { 'iw', 'aw', 'iW', 'aW' },
  xp_base = 100,

  summary = {
    text = 'Word text objects free you from having to position your cursor at the start of a word before '
      .. 'operating on it. `iw` and `aw` handle regular words, while `iW` and `aW` handle WORDs that '
      .. 'include punctuation. Combined with any operator, they make editing precise and fast.',
    key_takeaways = {
      '`ciw` changes a word from anywhere inside it — the most common rename shortcut',
      '`daw` deletes a word and cleans up surrounding whitespace',
      '`iW`/`aW` treat punctuated tokens like `user.name` as a single unit',
    },
    next_lesson = '3.2',
  },
}
