-- stone/data/belts/black/lesson_13.lua
-- Lesson 10.13: Real Scenario: Prose Editing — spell, folds, gq, motions

return {
  id = '10.13',
  belt = 10,
  lesson = 13,
  title = 'Real Scenario: Prose Editing',
  belt_name = 'black',
  estimated_minutes = 10,
  concepts = { 'prose-editing', 'text-formatting', 'spell-workflow', 'fold-prose' },

  intro = {
    text = 'Editing long-form prose in Neovim combines many Black Belt skills: spell checking '
      .. 'with `]s` and `z=`, reformatting paragraphs with `gq`, navigating with jump list '
      .. 'and search, and folding sections to focus on one part at a time. This lesson puts '
      .. 'it all together in a realistic document editing scenario — fixing typos, reflowing '
      .. 'text, and reorganizing content the way a technical writer would.',
    key_takeaways = {
      '`]s` jumps to the next misspelled word; `z=` offers corrections',
      '`gqap` reformats the current paragraph to textwidth',
      '`zf` + motion creates a manual fold; `zo`/`zc` open/close folds',
      'Combine `/pattern`, `Ctrl-o`, and `G` for efficient document navigation',
      'Prose editing in Neovim is faster than any word processor once you know the tools',
    },
    demo = {
      description = 'Watch reformatting a long paragraph with gqap.',
      keystrokes = { 'g', 'q', 'a', 'p' },
      initial_content = {
        'The quick brown fox jumped over the lazy dog. The quick brown fox jumped over the lazy dog. The quick brown fox jumped over the lazy dog. The quick brown fox jumped over the lazy dog.',
        '',
        'Another paragraph here.',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'This paragraph has two misspelled words. Fix "recieve" to "receive" and '
        .. '"seperate" to "separate". Use `:%s/recieve/receive/g` for the first, then '
        .. '`:%s/seperate/separate/g` for the second.',
      initial_content = {
        'When you recieve the final draft, please review each section carefully. It is',
        'important to seperate the technical content from the marketing copy before',
        'sending it to the design team. Each reviewer should recieve a clean copy',
        'with all changes tracked in seperate comment threads.',
      },
      initial_cursor = { 1, 0 },
      par = 46,
      hints = {
        'Type `:%s/recieve/receive/g` and press Enter to fix all instances of "recieve".',
        'Then type `:%s/seperate/separate/g` and press Enter to fix "seperate".',
        'The `g` flag ensures all occurrences on each line are replaced.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'When you receive the final draft, please review each section carefully. It is',
          'important to separate the technical content from the marketing copy before',
          'sending it to the design team. Each reviewer should receive a clean copy',
          'with all changes tracked in separate comment threads.',
        } },
      },
      expected_keystrokes = {
        {'shift', ';'}, {'shift', '5'}, {'s'},
        {'/'}, {'r'}, {'e'}, {'c'}, {'i'}, {'e'}, {'v'}, {'e'},
        {'/'}, {'r'}, {'e'}, {'c'}, {'e'}, {'i'}, {'v'}, {'e'},
        {'/'}, {'g'},
        {'enter'},
        {'shift', ';'}, {'shift', '5'}, {'s'},
        {'/'}, {'s'}, {'e'}, {'p'}, {'e'}, {'r'}, {'a'}, {'t'}, {'e'},
        {'/'}, {'s'}, {'e'}, {'p'}, {'a'}, {'r'}, {'a'}, {'t'}, {'e'},
        {'/'}, {'g'},
        {'enter'},
      },
      filetype = 'text',
    },
    {
      instruction = 'This paragraph was split across too many lines. Join lines 3 and 4 with `J`, '
        .. 'then join lines 5 and 6 (after the shift) with `J` again, to form two proper sentences.',
      initial_content = {
        'Modern web development requires understanding multiple layers.',
        '',
        'The frontend handles user interaction',
        'and visual presentation.',
        'The backend manages data processing',
        'and business logic.',
      },
      initial_cursor = { 3, 0 },
      par = 4,
      hints = {
        'With cursor on line 3, press `J` to join it with line 4.',
        'After the join, what was line 5 is now line 4. Press `j` then `J` to join the next pair.',
        'Sequence: `J` `j` `J` — joins both sentence pairs.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'Modern web development requires understanding multiple layers.',
          '',
          'The frontend handles user interaction and visual presentation.',
          'The backend manages data processing and business logic.',
        } },
      },
      expected_keystrokes = {
        {'shift', 'j'},
        {'j'},
        {'shift', 'j'},
      },
      filetype = 'text',
    },
    {
      instruction = 'This document has a duplicated paragraph. Delete the second occurrence '
        .. '(lines 6-8) using `6G` to jump there, then `d2j` to delete three lines (current '
        .. 'line plus two below). The first and third paragraphs should remain.',
      initial_content = {
        'Chapter 1: Introduction',
        '',
        'Software testing ensures that code behaves as expected under a variety of',
        'conditions. Without thorough testing, bugs slip into production undetected.',
        '',
        'Software testing ensures that code behaves as expected under a variety of',
        'conditions. Without thorough testing, bugs slip into production undetected.',
        '',
        'Chapter 2: Unit Testing',
        '',
        'Unit tests verify individual functions in isolation. Each test should cover',
        'one behavior and run quickly enough to execute on every save.',
      },
      initial_cursor = { 1, 0 },
      par = 6,
      hints = {
        'Jump to line 6 with `6G` — this is the start of the duplicated paragraph.',
        'Delete three lines (6, 7, 8) with `d2j` or `3dd`.',
        'After deletion, line 6 should be the blank line before "Chapter 2".',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'Chapter 1: Introduction',
          '',
          'Software testing ensures that code behaves as expected under a variety of',
          'conditions. Without thorough testing, bugs slip into production undetected.',
          '',
          'Chapter 2: Unit Testing',
          '',
          'Unit tests verify individual functions in isolation. Each test should cover',
          'one behavior and run quickly enough to execute on every save.',
        } },
      },
      expected_keystrokes = {
        {'6'}, {'shift', 'g'},
        {'3'}, {'d'}, {'d'},
      },
      filetype = 'text',
    },
    {
      instruction = 'Perform a multi-step edit on this article excerpt. '
        .. '1) Fix the typo: change "teh" to "the" with `:%s/teh /the /g`. '
        .. '2) Delete the TODO comment line (line 4) with `4Gdd`. '
        .. '3) Join lines 6 and 7 into one sentence by placing your cursor on line 6 and pressing `J`.',
      initial_content = {
        'Functional programming emphasizes immutability and pure functions. In teh',
        'functional paradigm, data flows through transformations rather than being',
        'mutated in place.',
        '<!-- TODO: add example here -->',
        '',
        'Higher-order functions accept other functions as arguments.',
        'This enables powerful abstractions like map, filter, and reduce.',
        '',
        'Mastering teh functional style leads to code that is easier to test and reason about.',
      },
      initial_cursor = { 1, 0 },
      par = 22,
      hints = {
        'Step 1: `:%s/teh /the /g<CR>` fixes both "teh" occurrences.',
        'Step 2: `4Gdd` jumps to the TODO line and deletes it.',
        'Step 3: After deletion, line 4 is blank and line 5 is "Higher-order...". Go to line 5 with `5G` and press `J` to join with line 6.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'Functional programming emphasizes immutability and pure functions. In the',
          'functional paradigm, data flows through transformations rather than being',
          'mutated in place.',
          '',
          'Higher-order functions accept other functions as arguments. This enables powerful abstractions like map, filter, and reduce.',
          '',
          'Mastering the functional style leads to code that is easier to test and reason about.',
        } },
      },
      expected_keystrokes = {
        {'shift', ';'}, {'shift', '5'}, {'s'},
        {'/'}, {'t'}, {'e'}, {'h'}, {'space'},
        {'/'}, {'t'}, {'h'}, {'e'}, {'space'},
        {'/'}, {'g'},
        {'enter'},
        {'4'}, {'shift', 'g'},
        {'d'}, {'d'},
        {'5'}, {'shift', 'g'},
        {'shift', 'j'},
      },
      filetype = 'text',
    },
  },

  keys_introduced = { 'gqap', ']s', 'z=', 'zf', 'zo', 'zc' },
  xp_base = 150,

  summary = {
    text = 'Prose editing in Neovim combines spell checking, paragraph formatting, navigation, '
      .. 'and text manipulation into a fluid workflow. Using `gq` for reflowing, substitution '
      .. 'for batch corrections, jumps for navigation, and line operations for restructuring, '
      .. 'you can edit long documents faster than in any word processor. These are the same '
      .. 'tools you use for code — applied to a different domain.',
    key_takeaways = {
      '`:%s/typo/fix/g` corrects repeated misspellings across the entire document',
      '`gqap` reformats a paragraph to the configured textwidth',
      'Combine `G` jumps with `dd` and `J` for structural editing',
      'Prose editing uses the same Vim vocabulary as code editing — just different content',
    },
    next_lesson = '10.14',
  },
}
