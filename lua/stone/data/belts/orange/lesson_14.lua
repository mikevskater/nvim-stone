-- stone/data/belts/orange/lesson_14.lua
-- Lesson 3.14: Real Scenario: Markdown (Capstone)

return {
  id = '3.14',
  belt = 3,
  lesson = 14,
  title = 'Real Scenario: Markdown',
  belt_name = 'orange',
  estimated_minutes = 6,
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
    {
      instruction = 'This paragraph has been written as one very long line. Your cursor is on it. '
        .. 'Use `gqip` to reformat the paragraph so it wraps at a reasonable width.',
      initial_content = {
        '# Installation Guide',
        '',
        'Before you begin installation, make sure you have the latest version of Node.js installed on your system. You will also need npm or yarn as a package manager. The recommended approach is to use a version manager like nvm so that you can easily switch between Node versions for different projects.',
        '',
        '## Requirements',
        '',
        '- Node.js 18+',
        '- npm 9+ or yarn 1.22+',
      },
      initial_cursor = { 3, 0 },
      par = 4,
      hints = {
        '`gq` is the format operator. It needs a motion or text object to know what to format.',
        '`ip` selects the inner paragraph — all contiguous non-blank lines around the cursor.',
        'Optimal: `gqip` (4 keystrokes: g, q, i, p) reformats the long line into wrapped text.',
      },
      validation = {
        { type = 'cursor_position', expected = { row = 3, col = 0 } },
      },
      filetype = 'markdown',
    },
    {
      instruction = 'The heading on line 1 should be a level-2 heading (`##`) instead of level-1 '
        .. '(`#`). Your cursor is at the start of the line. Use `I#<Esc>` to insert another `#` '
        .. 'before the existing one, turning `# Config Options` into `## Config Options`.',
      initial_content = {
        '# Config Options',
        '',
        'These settings control the behavior of the build pipeline.',
        '',
        '## Timeouts',
        '',
        'All timeouts are specified in milliseconds.',
      },
      initial_cursor = { 1, 0 },
      par = 3,
      hints = {
        'You need to add one `#` character — the existing space after `#` stays.',
        '`I` enters Insert mode at the first non-blank character of the line.',
        'Optimal: `I#<Esc>` (3 keystrokes: I, #, Esc) — the original space is preserved.',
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
      filetype = 'markdown',
    },
    {
      instruction = 'This list needs to be indented one level to become a sub-list. Your cursor is '
        .. 'on the first item (line 5). Use `>ip` to indent the entire block of list items.',
      initial_content = {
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
      initial_cursor = { 5, 0 },
      par = 3,
      hints = {
        '`>` is the indent operator and `ip` is the inner paragraph text object.',
        '`>ip` indents all contiguous non-blank lines as a group.',
        'Optimal: `>ip` (3 keystrokes: >, i, p) indents lines 5-8.',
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
      filetype = 'markdown',
    },
    {
      instruction = 'This Markdown file has an embedded HTML card component that needs updating. '
        .. 'Your cursor is inside the `<h3>` tag content on line 2. Use `cit` to change the title '
        .. 'from "Old Title" to "Getting Started", then move to line 3 and use `ci"` to change '
        .. 'the image source from "/img/placeholder.png" to "/img/hero.png".',
      initial_content = {
        '<div class="card">',
        '  <h3>Old Title</h3>',
        '  <img src="/img/placeholder.png" alt="Card image" />',
        '  <p>This is the card description.</p>',
        '</div>',
      },
      initial_cursor = { 2, 8 },
      par = 37,
      hints = {
        '`cit` changes the inner tag content — it removes "Old Title" and enters Insert mode.',
        'After typing the new title and pressing Esc, move to line 3 and use `ci"` on the src attribute.',
        'Optimal: `citGetting Started<Esc>jci"/img/hero.png<Esc>` '
          .. '(37 keystrokes: c,i,t, 15 chars, Esc, j, c,i,", 13 chars, Esc)',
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
