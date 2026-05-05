-- stone/data/belts/orange/lesson_12.lua
-- Lesson 3.12: Real Scenario: Edit HTML — cit dat ci" visual block

local C = {
  html_nav = {
    '<nav class="main-nav">',
    '  <ul>',
    '    <li><a href="/home">Home</a></li>',
    '    <li><a href="/settings">Settings</a></li>',
    '    <li><a href="/logout">Logout</a></li>',
    '  </ul>',
    '</nav>',
  },
  html_form = {
    '<div class="form-group">',
    '  <label for="email">Email Address</label>',
    '  <input type="email" id="email" name="email" />',
    '  <p class="help-text">We will never share your email.</p>',
    '</div>',
  },
  html_header = {
    '<header>',
    '  <img src="/img/old-banner.jpg" alt="Site Logo" />',
    '  <h1>Welcome</h1>',
    '</header>',
  },
  html_card = {
    '<div class="card">',
    '  <h2>Setup Guide</h2>',
    '  <a href="/guide">Click here</a>',
    '  <button class="btn-sm">Submit</button>',
    '</div>',
  },
  html_section = {
    '<section>',
    '  <h2>Overview</h2>',
    '  <p>Lorem ipsum dolor sit amet.</p>',
    '  <footer>Posted 2024</footer>',
    '</section>',
  },
  html_table = {
    '<table>',
    '  <tr><td>Name</td><td>Alice</td></tr>',
    '  <tr><td>Age</td><td>30</td></tr>',
    '  <tr><td>City</td><td>Paris</td></tr>',
    '</table>',
  },
  html_input = {
    '<form>',
    '  <input type="text" name="username" value="guest" />',
    '</form>',
  },
  html_script = {
    '<head>',
    '  <script src="./old/legacy.js"></script>',
    '</head>',
  },
}

return {
  id = '3.12',
  belt = 3,
  lesson = 12,
  title = 'Real Scenario: Edit HTML',
  belt_name = 'orange',
  estimated_minutes = 6,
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
    -- 1. cit — change nav link text
    {
      instruction = 'The navigation link text needs updating. Your cursor is inside the `<a>` tag '
        .. 'content on line 3. Use `cit` to change "Home" to "Dashboard".',
      initial_content = C.html_nav,
      -- '    <li><a href="/home">Home</a></li>'
      --                            H(25)
      initial_cursor = { 3, 26 },
      par = 13,
      hints = {
        '`cit` works from anywhere inside the tag content — it finds the enclosing tags automatically.',
        '`cit` deletes "Home" and enters Insert mode between the `<a>` tags.',
        'Optimal: `citDashboard<Esc>` (13 keystrokes)',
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
      expected_keystrokes = {
        {'c'}, {'i'}, {'t'},
        {'shift','d'}, {'a'}, {'s'}, {'h'}, {'b'}, {'o'}, {'a'}, {'r'}, {'d'},
        {'escape'},
      },
      filetype = 'html',
    },
    -- 2. cit — change td content in table
    {
      instruction = 'Change the city from "Paris" to "Tokyo" on line 4. Your cursor is inside '
        .. 'the second `<td>` of the City row. Use `cit` to change the inner tag content.',
      initial_content = C.html_table,
      -- '  <tr><td>City</td><td>Paris</td></tr>'
      --                        P(23)
      initial_cursor = { 4, 23 },
      par = 9,
      hints = {
        '`cit` finds the innermost enclosing tag pair — here the `<td>` around "Paris".',
        'Type "Tokyo" and press Esc.',
        'Optimal: `citTokyo<Esc>` (9 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '<table>',
          '  <tr><td>Name</td><td>Alice</td></tr>',
          '  <tr><td>Age</td><td>30</td></tr>',
          '  <tr><td>City</td><td>Tokyo</td></tr>',
          '</table>',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'i'}, {'t'},
        {'shift','t'}, {'o'}, {'k'}, {'y'}, {'o'},
        {'escape'},
      },
      filetype = 'html',
    },
    -- 3. dat — delete p element
    {
      instruction = 'The help text paragraph is no longer needed. Your cursor is on the opening `<p>` '
        .. 'tag on line 4. Use `dat` to delete the entire `<p>` element including its tags.',
      initial_content = C.html_form,
      initial_cursor = { 4, 3 },
      par = 3,
      hints = {
        '`dat` deletes "a tag" — the full element from `<p ...>` to `</p>` inclusive.',
        'It works from anywhere inside the tag or its content.',
        'Optimal: `dat` (3 keystrokes)',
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
      expected_keystrokes = {
        {'d'}, {'a'}, {'t'},
      },
      filetype = 'html',
    },
    -- 4. dat — delete footer element
    {
      instruction = 'Remove the `<footer>` element from the section. Your cursor is inside the '
        .. 'footer tag on line 4. Use `dat` to delete the whole element.',
      initial_content = C.html_section,
      -- '  <footer>Posted 2024</footer>'
      --            P(10)
      initial_cursor = { 4, 10 },
      par = 3,
      hints = {
        '`dat` deletes `<footer>` through `</footer>` including both tags.',
        'Your cursor can be anywhere inside the footer content.',
        'Optimal: `dat` (3 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '<section>',
          '  <h2>Overview</h2>',
          '  <p>Lorem ipsum dolor sit amet.</p>',
          '  ',
          '</section>',
        } },
      },
      expected_keystrokes = {
        {'d'}, {'a'}, {'t'},
      },
      filetype = 'html',
    },
    -- 5. ci" — change attribute value (img src)
    {
      instruction = 'The image source path is wrong. Your cursor is inside the `src` attribute value '
        .. 'on line 2. Use `ci"` to change the path to `/img/logo-v2.png`.',
      initial_content = C.html_header,
      -- '  <img src="/img/old-banner.jpg" alt="Site Logo" />'
      --              /(13)
      initial_cursor = { 2, 16 },
      par = 20,
      hints = {
        '`ci"` changes the text inside the nearest double quotes.',
        'It will replace "/img/old-banner.jpg" and put you in Insert mode.',
        'Optimal: `ci"/img/logo-v2.png<Esc>` (20 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '<header>',
          '  <img src="/img/logo-v2.png" alt="Site Logo" />',
          '  <h1>Welcome</h1>',
          '</header>',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'i'}, {'shift','\''},
        {'/'}, {'i'}, {'m'}, {'g'},
        {'/'}, {'l'}, {'o'}, {'g'}, {'o'},
        {'-'},
        {'v'}, {'2'},
        {'.'},
        {'p'}, {'n'}, {'g'},
        {'escape'},
      },
      filetype = 'html',
    },
    -- 6. ci" — change attribute value (input value)
    {
      instruction = 'Change the default `value` from "guest" to "anonymous". Your cursor is inside '
        .. 'the `value` attribute string on line 2. Use `ci"`.',
      initial_content = C.html_input,
      -- '  <input type="text" name="username" value="guest" />'
      --                                              g(45)
      initial_cursor = { 2, 45 },
      par = 13,
      hints = {
        '`ci"` targets the quoted string the cursor is currently inside.',
        'Type "anonymous" and press Esc.',
        'Optimal: `ci"anonymous<Esc>` (13 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '<form>',
          '  <input type="text" name="username" value="anonymous" />',
          '</form>',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'i'}, {'shift','\''},
        {'a'}, {'n'}, {'o'}, {'n'}, {'y'}, {'m'}, {'o'}, {'u'}, {'s'},
        {'escape'},
      },
      filetype = 'html',
    },
    -- 7. ci" — replace script src
    {
      instruction = 'Update the script path from `./old/legacy.js` to `./dist/main.js`. Your cursor '
        .. 'is inside the `src` attribute on line 2. Use `ci"` to replace it.',
      initial_content = C.html_script,
      -- '  <script src="./old/legacy.js"></script>'
      --                 .(16)
      initial_cursor = { 2, 16 },
      par = 18,
      hints = {
        '`ci"` clears the text between the nearest quote pair.',
        'Type the new path and press Esc.',
        'Optimal: `ci"./dist/main.js<Esc>` (18 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '<head>',
          '  <script src="./dist/main.js"></script>',
          '</head>',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'i'}, {'shift','\''},
        {'.'}, {'/'}, {'d'}, {'i'}, {'s'}, {'t'},
        {'/'},
        {'m'}, {'a'}, {'i'}, {'n'},
        {'.'},
        {'j'}, {'s'},
        {'escape'},
      },
      filetype = 'html',
    },
    -- 8. cit + ci" combined (checkpointed)
    {
      instruction = 'The link text "Click here" inside the `<a>` tag is vague. Your cursor is on '
        .. 'line 3 inside the anchor. Use `cit` to change the `<a>` content to "View guide", '
        .. 'then move to line 4 and use `ci"` to change the button class from "btn-sm" to "btn-lg".',
      initial_content = C.html_card,
      -- '  <a href="/guide">Click here</a>'
      --                     c(22)
      initial_cursor = { 3, 22 },
      par = 26,
      hints = {
        '`cit` changes the text between the `<a>` tags — type the new link text.',
        'After Esc, move to line 4 with `j`, reset to line start with `^`, then `ci"` for the attribute value.',
        'Optimal: `citView guide<Esc>j^ci"btn-lg<Esc>` (26 keystrokes)',
      },
      checkpoints = {
        { validation = {
          { type = 'buffer_match', expected = {
            '<div class="card">',
            '  <h2>Setup Guide</h2>',
            '  <a href="/guide">View guide</a>',
            '  <button class="btn-sm">Submit</button>',
            '</div>',
          } },
        } },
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
      expected_keystrokes = {
        {'c'}, {'i'}, {'t'},
        {'shift','v'}, {'i'}, {'e'}, {'w'},
        {'space'},
        {'g'}, {'u'}, {'i'}, {'d'}, {'e'},
        {'escape'},
        {'j'},
        {'shift','6'},
        {'c'}, {'i'}, {'shift','\''},
        {'b'}, {'t'}, {'n'},
        {'-'},
        {'l'}, {'g'},
        {'escape'},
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
