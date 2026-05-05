-- stone/data/belts/green/lesson_05.lua
-- Lesson 4.5: Repeat Last Insert — Ctrl-a

return {
  id = '4.5',
  belt = 4,
  lesson = 5,
  title = 'Repeat Last Insert',
  belt_name = 'green',
  estimated_minutes = 4,
  concepts = { 'insert-ctrl-a', 'repeat-insert-text' },

  intro = {
    text = '`Ctrl-a` in insert mode re-inserts the text you typed during your last insert session. '
      .. 'If you previously entered insert mode, typed "hello world", and pressed `Esc`, then the '
      .. 'next time you\'re in insert mode, `Ctrl-a` will type "hello world" again automatically. '
      .. 'This is different from the `.` (dot) command — dot repeats the entire last edit (including '
      .. 'the operator that entered insert mode), while `Ctrl-a` only repeats the inserted text itself. '
      .. 'It\'s perfect for typing the same string in multiple places without yanking to a register.',
    key_takeaways = {
      '`Ctrl-a` re-inserts the last inserted text while in insert mode',
      'Different from `.` — only repeats the text, not the enter-insert command',
      'Works regardless of how you entered insert mode (i, a, o, etc.)',
      'Great for repeating identifiers, tags, or patterns without registers',
    },
    demo = {
      description = 'Watch how Ctrl-a repeats previously inserted text.',
      keystrokes = { 'i', 'f', 'o', 'o', '<Esc>', 'o', '<C-a>', '<Esc>' },
      initial_content = {
        '',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'You previously inserted "TODO: " in the last insert session (it\'s in the insert '
        .. 'register). Enter insert mode with `I` on line 1, then use `Ctrl-a` to re-insert "TODO: ", '
        .. 'then press `Esc`. Do the same for line 2.',
      initial_content = {
        'fix the login bug',
        'update the tests',
      },
      initial_cursor = { 1, 0 },
      last_insert_text = 'TODO: ',
      par = 10,
      hints = {
        '`I` enters insert mode at the first non-blank character of the line.',
        '`Ctrl-a` in insert mode types whatever you last inserted.',
        'Optimal: `I<C-a><Esc>jI<C-a><Esc>` (10 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'TODO: fix the login bug',
          'TODO: update the tests',
        } },
      },
      expected_keystrokes = {
        {'shift','i'}, {'ctrl','a'}, {'escape'},
        {'j'},
        {'shift','i'}, {'ctrl','a'}, {'escape'},
      },
      filetype = 'text',
    },
    {
      instruction = 'You just typed "className" in an insert session (it\'s the last insert text). '
        .. 'Now you need to use it again on line 2 inside the quotes. Move to line 2, position '
        .. 'inside the quotes, enter insert mode, and use `Ctrl-a` to paste it.',
      initial_content = {
        'const className = "sidebar-panel"',
        'document.querySelector("")',
      },
      initial_cursor = { 1, 0 },
      last_insert_text = 'className',
      par = 9,
      hints = {
        'Move to line 2, position cursor between the quotes, then enter insert mode.',
        '`j` to go down, `f"` to find the first quote, `l` to go inside, `i` to insert.',
        'Then `<C-a><Esc>` to repeat "className". Optimal: `jf"li<C-a><Esc>` (9 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'const className = "sidebar-panel"',
          'document.querySelector("className")',
        } },
      },
      expected_keystrokes = {
        {'j'},
        {'f'}, {'shift','\''},
        {'l'},
        {'i'},
        {'ctrl','a'},
        {'escape'},
      },
      filetype = 'javascript',
    },
    {
      instruction = 'You last inserted "  - ". Use `o` to open new lines below the current line '
        .. 'and `Ctrl-a` to repeat the bullet prefix on each, adding "item two" and "item three".',
      initial_content = {
        'Shopping list:',
        '  - item one',
      },
      initial_cursor = { 2, 0 },
      last_insert_text = '  - ',
      par = 26,
      hints = {
        '`o` opens a new line below and enters insert mode.',
        '`Ctrl-a` inserts "  - " then you type the item name.',
        'Optimal: `o<C-a>item two<Esc>o<C-a>item three<Esc>` (26 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'Shopping list:',
          '  - item one',
          '  - item two',
          '  - item three',
        } },
      },
      expected_keystrokes = {
        {'o'},
        {'ctrl','a'},
        {'i'}, {'t'}, {'e'}, {'m'},
        {'space'},
        {'t'}, {'w'}, {'o'},
        {'escape'},
        {'o'},
        {'ctrl','a'},
        {'i'}, {'t'}, {'e'}, {'m'},
        {'space'},
        {'t'}, {'h'}, {'r'}, {'e'}, {'e'},
        {'escape'},
      },
      filetype = 'text',
    },
  },

  keys_introduced = { '<C-a>' },
  xp_base = 100,

  summary = {
    text = '`Ctrl-a` gives you a quick way to repeat your last inserted text — like a clipboard for '
      .. 'your most recent typing. It\'s lighter than registers for one-off repetitions and works '
      .. 'naturally when you\'re already in insert mode.',
    key_takeaways = {
      '`Ctrl-a` repeats last inserted text — no register setup needed',
      'Combine with `o` or `O` to quickly add repeated-prefix lines',
      'Use `.` for repeating the full edit action, `Ctrl-a` for just the text',
    },
    next_lesson = '4.6',
  },
}
