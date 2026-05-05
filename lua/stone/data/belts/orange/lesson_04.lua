-- stone/data/belts/orange/lesson_04.lua
-- Lesson 3.4: Tag Text Objects — it at

local C = {
  html_header = {
    '<header>',
    '  <h1>Welcome</h1>',
    '  <p>Read the docs below.</p>',
    '</header>',
  },
  html_span = {
    '<p>Status: <span class="badge">Active</span> since 2024</p>',
  },
  html_list = {
    '<ul>',
    '  <li>Fix login bug</li>',
    '  <li>Buy groceries</li>',
    '  <li>Write unit tests</li>',
    '</ul>',
  },
  html_head = {
    '<head>',
    '  <title>Dashboard - Project Tracker</title>',
    '  <meta charset="utf-8" />',
    '</head>',
  },
  html_button = {
    '<div>',
    '  <button type="submit">Save Changes</button>',
    '</div>',
  },
  html_footer = {
    '<footer>',
    '  <p>Copyright 2024</p>',
    '  <small>All rights reserved</small>',
    '</footer>',
  },
  html_notice = {
    '<div class="notice">',
    '  <strong>Warning:</strong> this action cannot be undone.',
    '</div>',
  },
  html_link = {
    '<nav>',
    '  <a href="/home">home</a>',
    '</nav>',
  },
}

return {
  id = '3.4',
  belt = 3,
  lesson = 4,
  title = 'Tag Text Objects',
  belt_name = 'orange',
  estimated_minutes = 4,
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
    -- 1. cit — change inner tag (heading)
    {
      instruction = 'Change the heading text from "Welcome" to "Getting Started". Your cursor is on '
        .. 'the "W" of "Welcome". Use `cit` to change inner tag contents.',
      initial_content = C.html_header,
      -- '  <h1>Welcome</h1>'
      --      W(6)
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
      expected_keystrokes = {
        {'c'}, {'i'}, {'t'},
        {'shift','g'}, {'e'}, {'t'}, {'t'}, {'i'}, {'n'}, {'g'},
        {'space'},
        {'shift','s'}, {'t'}, {'a'}, {'r'}, {'t'}, {'e'}, {'d'},
        {'escape'},
      },
      filetype = 'html',
    },
    -- 2. cit — change inner tag (button label)
    {
      instruction = 'Change the button label from "Save Changes" to "Submit". Your cursor is inside '
        .. 'the button element on line 2. Use `cit` to change the inner tag content.',
      initial_content = C.html_button,
      -- '  <button type="submit">Save Changes</button>'
      --                           S(24)
      initial_cursor = { 2, 24 },
      par = 10,
      hints = {
        '`cit` replaces the text between the nearest `<button>` and `</button>` tags.',
        'Type "Submit" and press Esc.',
        'Optimal: `citSubmit<Esc>` (10 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '<div>',
          '  <button type="submit">Submit</button>',
          '</div>',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'i'}, {'t'},
        {'shift','s'}, {'u'}, {'b'}, {'m'}, {'i'}, {'t'},
        {'escape'},
      },
      filetype = 'html',
    },
    -- 3. cit — change inner tag (nested, list item)
    {
      instruction = 'Replace the second list item content. Your cursor is on the "B" of "Buy". '
        .. 'Use `cit` to change the inner tag content to "Review pull requests".',
      initial_content = C.html_list,
      -- '  <li>Buy groceries</li>'
      --      B(6)
      initial_cursor = { 3, 6 },
      par = 24,
      hints = {
        '`cit` finds the innermost enclosing tag — here, the `<li>` around the cursor.',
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
      expected_keystrokes = {
        {'c'}, {'i'}, {'t'},
        {'shift','r'}, {'e'}, {'v'}, {'i'}, {'e'}, {'w'},
        {'space'},
        {'p'}, {'u'}, {'l'}, {'l'},
        {'space'},
        {'r'}, {'e'}, {'q'}, {'u'}, {'e'}, {'s'}, {'t'}, {'s'},
        {'escape'},
      },
      filetype = 'html',
    },
    -- 4. dat — delete around tag (span)
    {
      instruction = 'Delete the entire `<span>` element including its tags. Your cursor is inside '
        .. 'the span. Use `dat` to delete around the tag.',
      initial_content = C.html_span,
      -- '<p>Status: <span class="badge">Active</span> since 2024</p>'
      --                                  v(35)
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
      expected_keystrokes = {
        {'d'}, {'a'}, {'t'},
      },
      filetype = 'html',
    },
    -- 5. dat — delete around tag (inline strong)
    {
      instruction = 'Delete the `<strong>Warning:</strong>` element entirely. Your cursor is inside '
        .. 'the strong tag on line 2. Use `dat` to delete the whole element.',
      initial_content = C.html_notice,
      -- '  <strong>Warning:</strong> this action cannot be undone.'
      --            W(10)
      initial_cursor = { 2, 10 },
      par = 3,
      hints = {
        '`dat` removes `<strong>` through `</strong>` including both tags.',
        'The rest of the line (the sentence) stays where it is.',
        'Optimal: `dat` (3 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '<div class="notice">',
          '   this action cannot be undone.',
          '</div>',
        } },
      },
      expected_keystrokes = {
        {'d'}, {'a'}, {'t'},
      },
      filetype = 'html',
    },
    -- 6. dat — delete around tag (small element)
    {
      instruction = 'Remove the `<small>` line from the footer entirely. Your cursor is on the '
        .. '"A" of "All" inside the small tag. Use `dat` to delete the whole element.',
      initial_content = C.html_footer,
      -- '  <small>All rights reserved</small>'
      --          A(9)
      initial_cursor = { 3, 9 },
      par = 3,
      hints = {
        '`dat` removes the whole `<small>...</small>` element including both tags.',
        'Since the tags fit on one line, only that portion of line 3 disappears.',
        'Optimal: `dat` (3 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '<footer>',
          '  <p>Copyright 2024</p>',
          '  ',
          '</footer>',
        } },
      },
      expected_keystrokes = {
        {'d'}, {'a'}, {'t'},
      },
      filetype = 'html',
    },
    -- 7. yit — yank inner tag (title)
    {
      instruction = 'Yank the content of the `<title>` tag for reuse. Your cursor is inside '
        .. 'the title element. Use `yit` to yank the inner tag content.',
      initial_content = C.html_head,
      -- '  <title>Dashboard - Project Tracker</title>'
      --              o(15)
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
      expected_keystrokes = {
        {'y'}, {'i'}, {'t'},
      },
      filetype = 'html',
    },
    -- 8. cit — change inner tag (anchor link)
    {
      instruction = 'Change the link text from "home" to "Dashboard". Your cursor is inside the '
        .. 'anchor tag on line 2. Use `cit` to change the inner tag content.',
      initial_content = C.html_link,
      -- '  <a href="/home">home</a>'
      --                    h(18)
      initial_cursor = { 2, 18 },
      par = 13,
      hints = {
        '`cit` replaces the text between `<a>` and `</a>` tags, leaving the href attribute intact.',
        'Type the new link text and press Esc.',
        'Optimal: `citDashboard<Esc>` (13 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '<nav>',
          '  <a href="/home">Dashboard</a>',
          '</nav>',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'i'}, {'t'},
        {'shift','d'}, {'a'}, {'s'}, {'h'}, {'b'}, {'o'}, {'a'}, {'r'}, {'d'},
        {'escape'},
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
