-- stone/data/belts/orange/lesson_04.lua
-- Lesson 3.4: Tag Text Objects — it at

return {
  id = '3.4',
  belt = 3,
  lesson = 4,
  title = 'Tag Text Objects',
  belt_name = 'orange',
  estimated_minutes = 3,
  concepts = { 'tag-text-object', 'inner-tag', 'around-tag' },

  intro = {
    text = 'Tag text objects work with XML/HTML-style tags. `it` ("inner tag") selects the content '
      .. 'between the opening and closing tags, while `at` ("a tag") selects everything including the '
      .. 'tags themselves. This means `cit` lets you rewrite the content of an element, `dat` removes '
      .. 'the element entirely, and `yit` copies just the content. These work with any matching tag pair '
      .. '— `<div>`, `<span>`, `<li>`, custom components, even nested tags.',
    key_takeaways = {
      '`it` selects the content between matching open/close tags',
      '`at` selects the entire element including the tags',
      'Works with any HTML/XML tag pair, including nested structures',
      'Combine with `c`, `d`, `y` for fast HTML/JSX editing',
    },
  },

  exercises = {
    {
      instruction = 'Change the heading text from "Welcome" to "Getting Started". Your cursor is on '
        .. 'the "W" of "Welcome". Use `cit` to change inner tag contents.',
      initial_content = {
        '<header>',
        '  <h1>Welcome</h1>',
        '  <p>Read the docs below.</p>',
        '</header>',
      },
      initial_cursor = { 2, 6 },
      par = 19,
      hints = {
        '`cit` deletes the text between the nearest enclosing tags and enters Insert mode.',
        'After `cit`, type "Getting Started" then press Esc.',
        'Optimal: `citGetting Started<Esc>` (19 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '<header>',
          '  <h1>Getting Started</h1>',
          '  <p>Read the docs below.</p>',
          '</header>',
        } },
      },
      filetype = 'html',
    },
    {
      instruction = 'Delete the entire `<span>` element including its tags. Your cursor is inside '
        .. 'the span. Use `dat` to delete around the tag.',
      initial_content = {
        '<p>Status: <span class="badge">Active</span> since 2024</p>',
      },
      initial_cursor = { 1, 35 },
      par = 3,
      hints = {
        '`dat` deletes the complete element — opening tag, content, and closing tag.',
        'The surrounding text "Status: " and " since 2024" will remain.',
        'Optimal: `dat` (3 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '<p>Status:  since 2024</p>',
        } },
      },
      filetype = 'html',
    },
    {
      instruction = 'Replace the list item content. Your cursor is on the "B" of "Buy". '
        .. 'Use `cit` to change the inner tag content, then type "Review pull requests".',
      initial_content = {
        '<ul>',
        '  <li>Fix login bug</li>',
        '  <li>Buy groceries</li>',
        '  <li>Write unit tests</li>',
        '</ul>',
      },
      initial_cursor = { 3, 6 },
      par = 24,
      hints = {
        '`dit` deletes the text between <li> and </li>, leaving the tags intact.',
        '`cit` deletes the content and puts you in Insert mode — type the new text.',
        'Optimal: `citReview pull requests<Esc>` (24 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '<ul>',
          '  <li>Fix login bug</li>',
          '  <li>Review pull requests</li>',
          '  <li>Write unit tests</li>',
          '</ul>',
        } },
      },
      filetype = 'html',
    },
    {
      instruction = 'Yank the content of the `<title>` tag for reuse. Your cursor is inside '
        .. 'the title element. Use `yit` to yank the inner tag content.',
      initial_content = {
        '<head>',
        '  <title>Dashboard - Project Tracker</title>',
        '  <meta charset="utf-8" />',
        '</head>',
      },
      initial_cursor = { 2, 15 },
      par = 3,
      hints = {
        '`yit` yanks the text between the opening and closing tags.',
        'The yanked text "Dashboard - Project Tracker" will be in the default register.',
        'Optimal: `yit` (3 keystrokes)',
      },
      validation = {
        { type = 'cursor_position', expected = { row = 2, col = 9 } },
      },
      filetype = 'html',
    },
  },

  keys_introduced = { 'it', 'at' },
  xp_base = 100,

  summary = {
    text = 'Tag text objects make HTML and JSX editing a breeze. `cit` to rewrite element content, '
      .. '`dat` to remove entire elements, `yit` to copy content — these let you work at the semantic '
      .. 'level of your markup instead of counting characters and angle brackets.',
    key_takeaways = {
      '`cit` rewrites tag content from anywhere inside the element',
      '`dat` removes the complete element (tags + content)',
      '`yit` copies just the content between tags',
    },
    next_lesson = '3.5',
  },
}
