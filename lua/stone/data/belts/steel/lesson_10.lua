-- stone/data/belts/steel/lesson_10.lua
-- Lesson 9.10: Command-Line Register Access — Ctrl-r Ctrl-w, Ctrl-r Ctrl-a, Ctrl-r ", Ctrl-r /

return {
  id = '9.10',
  belt = 9,
  lesson = 10,
  title = 'Command-Line Register Access',
  belt_name = 'steel',
  estimated_minutes = 7,
  concepts = { 'cmdline-register', 'ctrl-r-word', 'ctrl-r-WORD', 'ctrl-r-yank', 'ctrl-r-search' },

  intro = {
    text = 'While on the command line (`:` or `/`), you can insert register contents with `Ctrl-r`. '
      .. '`Ctrl-r "` inserts the default (yank) register. `Ctrl-r /` inserts the last search pattern. '
      .. '`Ctrl-r Ctrl-w` inserts the word under the cursor. `Ctrl-r Ctrl-a` inserts the WORD under '
      .. 'the cursor. `Ctrl-r a` inserts register `a`. This lets you build commands dynamically '
      .. 'from buffer content without retyping.',
    key_takeaways = {
      '`Ctrl-r "` — insert yank register contents on command line',
      '`Ctrl-r /` — insert last search pattern on command line',
      '`Ctrl-r Ctrl-w` — insert word under cursor on command line',
      '`Ctrl-r Ctrl-a` — insert WORD under cursor on command line',
      '`Ctrl-r {a-z}` — insert named register contents',
    },
    demo = {
      description = 'Watch Ctrl-r Ctrl-w inserting the cursor word into a substitution command.',
      keystrokes = { ':', 's', '/', '<C-r>', '<C-w>', '/', 'n', 'e', 'w', '/', '<CR>' },
      initial_content = {
        'old_function()',
        'old_variable = 1',
        'old_constant = true',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'Fix the reference card. Line 2: change `Ctrl-w` to `Ctrl-r Ctrl-w` (you need '
        .. 'Ctrl-r first). Line 3: change `Ctrl-a` to `Ctrl-r Ctrl-a`. Line 4: change `Ctrl-y` '
        .. 'to `Ctrl-r "`.',
      initial_content = {
        '-- Command-line register access:',
        'Ctrl-w   : insert word under cursor',
        'Ctrl-a   : insert WORD under cursor',
        'Ctrl-y   : insert yank register',
        'Ctrl-r / : insert last search pattern',
      },
      initial_cursor = { 2, 0 },
      par = 30,
      hints = {
        'Line 2: change `Ctrl-w` to `Ctrl-r Ctrl-w`. Line 3: change `Ctrl-a` to `Ctrl-r Ctrl-a`.',
        'Line 4: change `Ctrl-y` to `Ctrl-r "`.',
        'Use `cW` or `ct ` to change each shortcut, then type the correct one.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- Command-line register access:',
          'Ctrl-r Ctrl-w   : insert word under cursor',
          'Ctrl-r Ctrl-a   : insert WORD under cursor',
          'Ctrl-r "   : insert yank register',
          'Ctrl-r / : insert last search pattern',
        } },
      },
      expected_keystrokes = {
        {'i'},
        {'shift', 'c'}, {'t'}, {'r'}, {'l'}, {'-'}, {'r'}, {'space'},
        {'escape'},
        {'j'},
        {'shift', 'i'},
        {'shift', 'c'}, {'t'}, {'r'}, {'l'}, {'-'}, {'r'}, {'space'},
        {'escape'},
        {'j'},
        {'h'},
        {'s'},
        {'r'}, {'space'}, {'shift', "'"},
        {'escape'},
      },
      filetype = 'text',
    },
    {
      instruction = 'Complete the workflow description. Replace `SHORTCUT` on each line with the '
        .. 'correct `Ctrl-r` combination for the described action.',
      initial_content = {
        '-- Workflow: search and replace word under cursor',
        '-- Step 1: Place cursor on the word to replace',
        '-- Step 2: Type :s/ then SHORTCUT to insert the word',
        '-- Step 3: Type /replacement/ and press Enter',
        '-- The SHORTCUT for cursor word is: Ctrl-r Ctrl-w',
      },
      initial_cursor = { 3, 24 },
      par = 12,
      hints = {
        'Line 3: replace `SHORTCUT` with `Ctrl-r Ctrl-w`.',
        'Line 5: the answer is already shown — `SHORTCUT` on line 3 is the one to fix.',
        'Use `cw` or `cW` to change SHORTCUT, type `Ctrl-r Ctrl-w`.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- Workflow: search and replace word under cursor',
          '-- Step 1: Place cursor on the word to replace',
          '-- Step 2: Type :s/ then Ctrl-r Ctrl-w to insert the word',
          '-- Step 3: Type /replacement/ and press Enter',
          '-- The SHORTCUT for cursor word is: Ctrl-r Ctrl-w',
        } },
      },
      expected_keystrokes = {
        {'w'},
        {'c'}, {'w'},
        {'shift', 'c'}, {'t'}, {'r'}, {'l'}, {'-'}, {'r'}, {'space'},
        {'shift', 'c'}, {'t'}, {'r'}, {'l'}, {'-'}, {'w'},
        {'escape'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Match the register access shortcuts to their register sources. Fix the '
        .. 'descriptions: line 2 inserts from the "yank" register, line 3 from the "search" '
        .. 'register, line 4 from a "named" register.',
      initial_content = {
        '-- What each Ctrl-r variant inserts:',
        'Ctrl-r "   →  search register',
        'Ctrl-r /   →  named register a',
        'Ctrl-r a   →  yank register',
      },
      initial_cursor = { 2, 14 },
      par = 24,
      hints = {
        'The descriptions are mismatched. `"` = yank register, `/` = search register, `a` = named register.',
        'Swap the descriptions to match the correct shortcuts.',
        'Line 2 should say "yank register", line 3 "search register", line 4 "named register a".',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- What each Ctrl-r variant inserts:',
          'Ctrl-r "   →  yank register',
          'Ctrl-r /   →  search register',
          'Ctrl-r a   →  named register a',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'w'},
        {'y'}, {'a'}, {'n'}, {'k'},
        {'escape'},
        {'j'},
        {'c'}, {'i'}, {'w'},
        {'s'}, {'e'}, {'a'}, {'r'}, {'c'}, {'h'},
        {'escape'},
        {'shift', '4'},
        {'h'},
        {'shift', 'd'},
        {'j'},
        {'b'}, {'b'},
        {'c'}, {'w'},
        {'n'}, {'a'}, {'m'}, {'e'}, {'d'},
        {'escape'},
        {'shift', 'a'},
        {'space'},
        {'a'},
        {'escape'},
      },
      filetype = 'text',
    },
  },

  keys_introduced = { 'Ctrl-r Ctrl-w', 'Ctrl-r Ctrl-a', 'Ctrl-r "', 'Ctrl-r /' },
  xp_base = 120,

  summary = {
    text = 'Command-line register access with `Ctrl-r` lets you dynamically insert text into '
      .. 'commands. `Ctrl-r Ctrl-w` grabs the word under the cursor — perfect for search and '
      .. 'replace workflows. `Ctrl-r "` pastes from the yank register. `Ctrl-r /` reuses the '
      .. 'last search pattern. This eliminates manual retyping and reduces errors.',
    key_takeaways = {
      '`Ctrl-r Ctrl-w` — word under cursor (most used for `:s/word/new/`)',
      '`Ctrl-r "` — yank register; `Ctrl-r /` — last search pattern',
      '`Ctrl-r {a-z}` — any named register',
      'Works on both `:` command line and `/` search line',
    },
    next_lesson = '9.11',
  },
}
