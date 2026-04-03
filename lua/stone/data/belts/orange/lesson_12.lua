-- stone/data/belts/orange/lesson_12.lua
-- Lesson 3.12: Real Scenario: Edit HTML — cit dat ci" visual block

return {
  id = '3.12',
  belt = 3,
  lesson = 12,
  title = 'Real Scenario: Edit HTML',
  belt_name = 'orange',
  estimated_minutes = 5,
  concepts = { 'html-editing', 'tag-operations', 'attribute-editing' },

  intro = {
    text = 'HTML is one of the most common formats you will edit, and Vim\'s tag text objects make it '
      .. 'surprisingly pleasant. `cit` ("change inner tag") replaces the content between matching '
      .. 'HTML tags. `dat` ("delete a tag") removes the entire element including its opening and '
      .. 'closing tags. `ci"` changes attribute values inside quotes. Combined with visual block mode '
      .. 'for multi-line attribute edits, you can reshape HTML faster than any GUI editor.',
    key_takeaways = {
      '`cit` changes the content between matching HTML tags',
      '`dat` deletes an entire HTML element including its tags',
      '`ci"` changes an attribute value inside double quotes',
      'Visual block mode edits the same column across multiple lines',
    },
  },

  exercises = {
    {
      instruction = 'The navigation link text needs updating. Your cursor is inside the `<a>` tag '
        .. 'content on line 3. Use `cit` to change "Home" to "Dashboard".',
      initial_content = {
        '<nav class="main-nav">',
        '  <ul>',
        '    <li><a href="/home">Home</a></li>',
        '    <li><a href="/settings">Settings</a></li>',
        '    <li><a href="/logout">Logout</a></li>',
        '  </ul>',
        '</nav>',
      },
      initial_cursor = { 3, 26 },
      par = 13,
      hints = {
        '`cit` works from anywhere inside the tag content — it finds the enclosing tags automatically.',
        '`cit` deletes "Home" and enters Insert mode between the `<a>` tags.',
        'Optimal: `citDashboard<Esc>` (13 keystrokes: c, i, t, D, a, s, h, b, o, a, r, d, Esc)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '<nav class="main-nav">',
          '  <ul>',
          '    <li><a href="/home">Dashboard</a></li>',
          '    <li><a href="/settings">Settings</a></li>',
          '    <li><a href="/logout">Logout</a></li>',
          '  </ul>',
          '</nav>',
        } },
      },
      filetype = 'html',
    },
    {
      instruction = 'The help text paragraph is no longer needed. Your cursor is on the opening `<p>` '
        .. 'tag on line 4. Use `dat` to delete the entire `<p>` element including its tags.',
      initial_content = {
        '<div class="form-group">',
        '  <label for="email">Email Address</label>',
        '  <input type="email" id="email" name="email" />',
        '  <p class="help-text">We will never share your email.</p>',
        '</div>',
      },
      initial_cursor = { 4, 3 },
      par = 3,
      hints = {
        '`dat` deletes "a tag" — the full element from `<p ...>` to `</p>` inclusive.',
        'It works from anywhere inside the tag or its content.',
        'Optimal: `dat` (3 keystrokes: d, a, t)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '<div class="form-group">',
          '  <label for="email">Email Address</label>',
          '  <input type="email" id="email" name="email" />',
          '  ',
          '</div>',
        } },
      },
      filetype = 'html',
    },
    {
      instruction = 'The image source path is wrong. Your cursor is inside the `src` attribute value '
        .. 'on line 2. Use `ci"` to change the path to `/img/logo-v2.png`.',
      initial_content = {
        '<header>',
        '  <img src="/img/old-banner.jpg" alt="Site Logo" />',
        '  <h1>Welcome</h1>',
        '</header>',
      },
      initial_cursor = { 2, 16 },
      par = 20,
      hints = {
        '`ci"` changes the text inside the nearest double quotes.',
        'It will replace "/img/old-banner.jpg" and put you in Insert mode.',
        'Optimal: `ci"/img/logo-v2.png<Esc>` (20 keystrokes: c, i, ", 16 chars, Esc)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '<header>',
          '  <img src="/img/logo-v2.png" alt="Site Logo" />',
          '  <h1>Welcome</h1>',
          '</header>',
        } },
      },
      filetype = 'html',
    },
    {
      instruction = 'The link text "Click here" inside the `<a>` tag is vague. Your cursor is on '
        .. 'line 3 inside the anchor. Use `cit` to change the `<a>` content to "View guide", '
        .. 'then move to line 4 and use `ci"` to change the button class from "btn-sm" to "btn-lg".',
      initial_content = {
        '<div class="card">',
        '  <h2>Setup Guide</h2>',
        '  <a href="/guide">Click here</a>',
        '  <button class="btn-sm">Submit</button>',
        '</div>',
      },
      initial_cursor = { 3, 22 },
      par = 25,
      hints = {
        '`cit` changes the text between the `<a>` tags — type the new link text.',
        'After Esc, move to line 4 and use `ci"` to change the class attribute value.',
        'Optimal: `citView guide<Esc>jci"btn-lg<Esc>` '
          .. '(25 keystrokes: c,i,t + 10 chars + Esc + j + c,i," + 6 chars + Esc)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '<div class="card">',
          '  <h2>Setup Guide</h2>',
          '  <a href="/guide">View guide</a>',
          '  <button class="btn-lg">Submit</button>',
          '</div>',
        } },
      },
      filetype = 'html',
    },
  },

  keys_introduced = { 'cit', 'dat', 'ci"', '<C-v>' },
  xp_base = 130,

  summary = {
    text = 'HTML editing in Vim is fast once you know the tag text objects. `cit` and `dat` handle '
      .. 'tag content and entire elements, while `ci"` makes quick work of attribute values. For '
      .. 'repetitive edits across multiple lines, the dot command or visual block mode keeps things '
      .. 'efficient.',
    key_takeaways = {
      '`cit` changes tag content — works from anywhere between the tags',
      '`dat` removes the entire element, opening tag through closing tag',
      '`ci"` is the go-to command for changing attribute values in HTML',
      'Combine `f>` + insert + `j.` for adding attributes to multiple tags',
    },
    next_lesson = '3.13',
  },
}
