-- stone/data/belts/orange/lesson_14.lua
-- Lesson 3.14: Real Scenario: Markdown (Capstone)

local C = {
  md_install = {
    '# Installation Guide',
    '',
    'Before you begin installation, make sure you have the latest version of Node.js installed on your system. You will also need npm or yarn as a package manager. The recommended approach is to use a version manager like nvm so that you can easily switch between Node versions for different projects.',
    '',
    '## Requirements',
    '',
    '- Node.js 18+',
    '- npm 9+ or yarn 1.22+',
  },
  md_heading = {
    '# Config Options',
    '',
    'These settings control the behavior of the build pipeline.',
    '',
    '## Timeouts',
    '',
    'All timeouts are specified in milliseconds.',
  },
  md_features = {
    '## Features',
    '',
    '- Core modules:',
    '',
    '- Event bus for pub/sub messaging',
    '- State manager with persistence',
    '- JSON serializer with validation',
    '- File system abstraction layer',
    '',
    '- Optional plugins:',
  },
  md_card = {
    '<div class="card">',
    '  <h3>Old Title</h3>',
    '  <img src="/img/placeholder.png" alt="Card image" />',
    '  <p>This is the card description.</p>',
    '</div>',
  },
  md_link = {
    'See the [official guide](https://example.com/old-guide) for more details.',
  },
  md_code = {
    '# Example',
    '',
    'Run this command:',
    '',
    'echo "hello world"',
  },
  md_quote = {
    '# Ideas',
    '',
    '> this is a great idea',
    '> we should totally build it',
    '',
    '## Next steps',
  },
  md_table = {
    '| Name  | Role    |',
    '| Alice | admin   |',
    '| Bob   | editor  |',
    '| Carol | viewer  |',
  },
}

return {
  id = '3.14',
  belt = 3,
  lesson = 14,
  title = 'Real Scenario: Markdown',
  belt_name = 'orange',
  estimated_minutes = 7,
  concepts = { 'markdown-editing', 'text-object-mastery', 'visual-mode-mastery', 'capstone' },

  intro = {
    text = 'This capstone lesson brings together everything you have learned in the Orange Belt. '
      .. 'You will edit a real Markdown document using text objects, visual modes, operators, and '
      .. 'the dot command. Markdown mixes prose, code, HTML snippets, and lists — so every skill '
      .. 'you have built gets tested. Think of this as a timed code review on a documentation file: '
      .. 'fix formatting, restructure content, and clean up embedded HTML.',
    key_takeaways = {
      '`gqip` reformats a paragraph to fit within textwidth',
      'Visual line mode + replacement edits heading levels',
      '`>ip` indents a paragraph for nested list formatting',
      '`cit` and `ci"` edit embedded HTML inside Markdown',
    },
  },

  exercises = {
    -- 1. gqip — reformat paragraph
    {
      instruction = 'This paragraph has been written as one very long line. Your cursor is on it. '
        .. 'Use `gqip` to reformat the paragraph so it wraps at a reasonable width.',
      initial_content = C.md_install,
      initial_cursor = { 3, 0 },
      par = 4,
      hints = {
        '`gq` is the format operator. It needs a motion or text object to know what to format.',
        '`ip` selects the inner paragraph — all contiguous non-blank lines around the cursor.',
        'Optimal: `gqip` (4 keystrokes)',
      },
      validation = {
        { type = 'cursor_position', expected = { row = 3, col = 0 } },
      },
      expected_keystrokes = {
        {'g'}, {'q'}, {'i'}, {'p'},
      },
      filetype = 'markdown',
    },
    -- 2. I# — add heading level
    {
      instruction = 'The heading on line 1 should be a level-2 heading (`##`) instead of level-1 '
        .. '(`#`). Your cursor is at the start of the line. Use `I#<Esc>` to insert another `#` '
        .. 'before the existing one, turning `# Config Options` into `## Config Options`.',
      initial_content = C.md_heading,
      initial_cursor = { 1, 0 },
      par = 3,
      hints = {
        'You need to add one `#` character — the existing space after `#` stays.',
        '`I` enters Insert mode at the first non-blank character of the line.',
        'Optimal: `I#<Esc>` (3 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '## Config Options',
          '',
          'These settings control the behavior of the build pipeline.',
          '',
          '## Timeouts',
          '',
          'All timeouts are specified in milliseconds.',
        } },
      },
      expected_keystrokes = {
        {'shift','i'},
        {'shift','3'},
        {'escape'},
      },
      filetype = 'markdown',
    },
    -- 3. >ip — indent list paragraph
    {
      instruction = 'This list needs to be indented one level to become a sub-list. Your cursor is '
        .. 'on the first item (line 5). Use `>ip` to indent the entire block of list items.',
      initial_content = C.md_features,
      initial_cursor = { 5, 0 },
      par = 3,
      hints = {
        '`>` is the indent operator and `ip` is the inner paragraph text object.',
        '`>ip` indents all contiguous non-blank lines as a group.',
        'Optimal: `>ip` (3 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '## Features',
          '',
          '- Core modules:',
          '',
          '    - Event bus for pub/sub messaging',
          '    - State manager with persistence',
          '    - JSON serializer with validation',
          '    - File system abstraction layer',
          '',
          '- Optional plugins:',
        } },
      },
      expected_keystrokes = {
        {'shift','.'}, {'i'}, {'p'},
      },
      filetype = 'markdown',
    },
    -- 4. ci] — change markdown link text
    {
      instruction = 'Change the link text from "official guide" to "user manual". Your cursor is '
        .. 'inside the link-text brackets on line 1. Use `ci[` to change the bracket contents.',
      initial_content = C.md_link,
      -- 'See the [official guide](https://example.com/old-guide) for more details.'
      --           o(9)
      initial_cursor = { 1, 9 },
      par = 15,
      hints = {
        '`ci[` changes the text between square brackets.',
        'Type "user manual" and press Esc.',
        'Optimal: `ci[user manual<Esc>` (15 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'See the [user manual](https://example.com/old-guide) for more details.',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'i'}, {'['},
        {'u'}, {'s'}, {'e'}, {'r'},
        {'space'},
        {'m'}, {'a'}, {'n'}, {'u'}, {'a'}, {'l'},
        {'escape'},
      },
      filetype = 'markdown',
    },
    -- 5. ci( — change URL in markdown link
    {
      instruction = 'Now fix the URL too — change it to `https://example.com/manual`. Your cursor '
        .. 'is just after the last exercise finished; move to inside the parens first if needed. '
        .. 'Use `f(` then `ci(` to replace the URL.',
      initial_content = {
        'See the [official guide](https://example.com/old-guide) for more details.',
      },
      initial_cursor = { 1, 9 },
      par = 32,
      hints = {
        '`f(` jumps forward to the next `(` on the line.',
        'Then `ci(` changes the inner parentheses content.',
        'Optimal: `f(ci(https://example.com/manual<Esc>` (32 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'See the [official guide](https://example.com/manual) for more details.',
        } },
      },
      expected_keystrokes = {
        {'f'}, {'shift','9'},
        {'c'}, {'i'}, {'shift','9'},
        {'h'}, {'t'}, {'t'}, {'p'}, {'s'},
        {'shift',';'},
        {'/'}, {'/'},
        {'e'}, {'x'}, {'a'}, {'m'}, {'p'}, {'l'}, {'e'},
        {'.'},
        {'c'}, {'o'}, {'m'},
        {'/'},
        {'m'}, {'a'}, {'n'}, {'u'}, {'a'}, {'l'},
        {'escape'},
      },
      filetype = 'markdown',
    },
    -- 6. V3j> — indent quoted lines (convert to code block indentation)
    {
      instruction = 'Indent the quote lines (3-4) by one level. Use `Vj>` to select and indent them.',
      initial_content = C.md_quote,
      initial_cursor = { 3, 0 },
      par = 3,
      hints = {
        '`Vj` selects lines 3-4 linewise. `>` indents them one shiftwidth.',
        'You need `V` (line visual), `j` to extend down one line, then `>`.',
        'Optimal: `Vj>` (3 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '# Ideas',
          '',
          '    > this is a great idea',
          '    > we should totally build it',
          '',
          '## Next steps',
        } },
      },
      expected_keystrokes = {
        {'shift','v'}, {'j'}, {'shift','.'},
      },
      filetype = 'markdown',
    },
    -- 7. Ctrl-v + I — prepend to all table rows (create code block)
    {
      instruction = 'Convert the table rows (lines 1-4) into a fenced code block indent by adding '
        .. 'four spaces to the start of each line. Use `<C-v>` on line 1 col 0, `3j` to extend '
        .. 'down, then `I    <Esc>` to insert four spaces.',
      initial_content = C.md_table,
      initial_cursor = { 1, 0 },
      par = 9,
      hints = {
        '`<C-v>3j` selects a 1-column x 4-row block at col 0.',
        '`I    <Esc>` inserts 4 spaces at the start of every selected line.',
        'Optimal: `<C-v>3jI    <Esc>` (9 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '    | Name  | Role    |',
          '    | Alice | admin   |',
          '    | Bob   | editor  |',
          '    | Carol | viewer  |',
        } },
      },
      expected_keystrokes = {
        {'ctrl','v'}, {'3'}, {'j'},
        {'shift','i'},
        {'space'}, {'space'}, {'space'}, {'space'},
        {'escape'},
      },
      filetype = 'markdown',
    },
    -- 8. cit + ci" combo on embedded HTML (checkpointed)
    {
      instruction = 'This Markdown file has an embedded HTML card component that needs updating. '
        .. 'Your cursor is inside the `<h3>` tag content on line 2. Use `cit` to change the title '
        .. 'from "Old Title" to "Getting Started", then move to line 3 and use `ci"` to change '
        .. 'the image source from "/img/placeholder.png" to "/img/hero.png".',
      initial_content = C.md_card,
      -- '  <h3>Old Title</h3>'
      --          d(8)
      initial_cursor = { 2, 8 },
      par = 37,
      hints = {
        '`cit` changes the inner tag content — it removes "Old Title" and enters Insert mode.',
        'After typing the new title and pressing Esc, move to line 3 and use `ci"` on the src attribute.',
        'Optimal: `citGetting Started<Esc>jci"/img/hero.png<Esc>` (37 keystrokes)',
      },
      checkpoints = {
        { validation = {
          { type = 'buffer_match', expected = {
            '<div class="card">',
            '  <h3>Getting Started</h3>',
            '  <img src="/img/placeholder.png" alt="Card image" />',
            '  <p>This is the card description.</p>',
            '</div>',
          } },
        } },
      },
      validation = {
        { type = 'buffer_match', expected = {
          '<div class="card">',
          '  <h3>Getting Started</h3>',
          '  <img src="/img/hero.png" alt="Card image" />',
          '  <p>This is the card description.</p>',
          '</div>',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'i'}, {'t'},
        {'shift','g'}, {'e'}, {'t'}, {'t'}, {'i'}, {'n'}, {'g'},
        {'space'},
        {'shift','s'}, {'t'}, {'a'}, {'r'}, {'t'}, {'e'}, {'d'},
        {'escape'},
        {'j'},
        {'c'}, {'i'}, {'shift','\''},
        {'/'},
        {'i'}, {'m'}, {'g'},
        {'/'},
        {'h'}, {'e'}, {'r'}, {'o'},
        {'.'},
        {'p'}, {'n'}, {'g'},
        {'escape'},
      },
      filetype = 'html',
    },
  },

  keys_introduced = { 'gqip', 'cit', 'ci"', '>ip', 'I' },
  xp_base = 150,

  summary = {
    text = 'Congratulations — you have completed the Orange Belt! You have mastered text objects, '
      .. 'visual modes, and the composable editing model that makes Vim unique. You can now edit '
      .. 'HTML, JSON, Markdown, and code with precision using a small set of powerful, combinable '
      .. 'commands. The Green Belt will introduce registers, macros, marks, and window management '
      .. '— the tools that turn you from a capable editor into an efficient one.',
    key_takeaways = {
      'Operators + text objects = composable editing (small vocabulary, huge capability)',
      'Tag text objects (`cit`, `dat`) make HTML editing fast',
      'Brace and bracket text objects map directly to structured data formats',
      'The dot command, visual modes, and text objects together solve most editing tasks',
    },
    next_lesson = nil,
  },
}
