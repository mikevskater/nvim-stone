-- stone/data/belts/blue/lesson_03.lua
-- Lesson 5.3: Search Options & Highlighting — :set hlsearch :nohlsearch :set incsearch wrapscan

return {
  id = '5.3',
  belt = 5,
  lesson = 3,
  title = 'Search Options & Highlighting',
  belt_name = 'blue',
  estimated_minutes = 4,
  concepts = { 'hlsearch', 'nohlsearch', 'incsearch', 'wrapscan' },

  intro = {
    text = 'Vim has several options that control how search behaves. `hlsearch` highlights all '
      .. 'matches in the buffer so you can see every occurrence at a glance. When the highlights '
      .. 'become distracting, `:nohlsearch` (or `:noh` for short) clears them until the next '
      .. 'search. `incsearch` shows matches incrementally as you type the pattern — you see '
      .. 'results before pressing Enter. Finally, `wrapscan` controls whether search wraps '
      .. 'around from the end of the file back to the beginning. These options are usually set '
      .. 'in your config, but knowing how to toggle them on the fly is essential.',
    key_takeaways = {
      '`:set hlsearch` highlights all matches; `:set nohlsearch` disables it',
      '`:nohlsearch` (or `:noh`) clears current highlights without changing the setting',
      '`:set incsearch` shows matches as you type the search pattern',
      '`:set wrapscan` makes search wrap around the file (on by default)',
    },
    demo = {
      description = 'Watch how `:set hlsearch` lights up matches, then `:noh` clears them.',
      keystrokes = {
        ':', 's', 'e', 't', ' ', 'h', 'l', 's', 'e', 'a', 'r', 'c', 'h', '<CR>',
        '/', 'l', 'o', 'c', 'a', 'l', '<CR>',
        ':', 'n', 'o', 'h', '<CR>',
      },
      initial_content = {
        'local x = 1',
        'local y = 2',
        'local z = x + y',
        'print(z)',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'Enable search highlighting by typing `:set hlsearch` and pressing Enter. '
        .. 'Then search for `return` with `/return<CR>`. Finally, delete the line you land on '
        .. 'with `dd` to remove the early return.',
      initial_content = {
        'function validate(input)',
        '  if input == nil then',
        '    return false',
        '  end',
        '  local trimmed = strip(input)',
        '  if #trimmed == 0 then',
        '    return false',
        '  end',
        '  return true',
        'end',
      },
      initial_cursor = { 1, 0 },
      par = 24,
      hints = {
        'Type `:set hlsearch<CR>` first, then `/return<CR>` to search and highlight.',
        'After searching, your cursor lands on the first `return`. Press `dd` to delete that line.',
        'Optimal: `:set hlsearch<CR>/return<CR>dd` (24 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'function validate(input)',
          '  if input == nil then',
          '  end',
          '  local trimmed = strip(input)',
          '  if #trimmed == 0 then',
          '    return false',
          '  end',
          '  return true',
          'end',
        } },
      },
      expected_keystrokes = {
        {'shift',';'},
        {'s'}, {'e'}, {'t'},
        {'space'},
        {'h'}, {'l'}, {'s'}, {'e'}, {'a'}, {'r'}, {'c'}, {'h'},
        {'enter'},
        {'/'},
        {'r'}, {'e'}, {'t'}, {'u'}, {'r'}, {'n'},
        {'enter'},
        {'d'}, {'d'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Search highlights are cluttering your view. Clear them by typing '
        .. '`:noh` and pressing Enter. Then move to line 5 with `5G` to verify you can '
        .. 'read the code clearly.',
      initial_content = {
        'local http = require("http")',
        'local json = require("json")',
        'local log = require("log")',
        '',
        'function fetch(url)',
        '  local resp = http.get(url)',
        '  local data = json.decode(resp.body)',
        '  log.info("fetched: " .. url)',
        '  return data',
        'end',
      },
      initial_cursor = { 1, 0 },
      par = 7,
      hints = {
        '`:noh` is short for `:nohlsearch` — it clears highlights without changing the setting.',
        'Type `:noh<CR>` to clear, then `5G` to go to line 5.',
        'Optimal: `:noh<CR>5G` (7 keystrokes: :, n, o, h, Enter, 5, G)',
      },
      validation = {
        { type = 'cursor_position', target = { 5, 0 } },
      },
      expected_keystrokes = {
        {'shift',';'},
        {'n'}, {'o'}, {'h'},
        {'enter'},
        {'5'},
        {'shift','g'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Enable incremental search with `:set incsearch` and press Enter. '
        .. 'Then search for `decode` with `/decode<CR>`. Your cursor should land on the '
        .. 'match. With incsearch, you would have seen the match update live as you typed.',
      initial_content = {
        'function parse_response(raw)',
        '  local headers = decode_headers(raw)',
        '  local body = decode_body(raw)',
        '  local status = extract_status(raw)',
        '  return {',
        '    headers = headers,',
        '    body = body,',
        '    status = status,',
        '  }',
        'end',
      },
      initial_cursor = { 1, 0 },
      par = 23,
      hints = {
        'Type `:set incsearch<CR>` first to enable incremental matching.',
        'Then type `/decode<CR>` — with incsearch on, the cursor jumps as you type each letter.',
        'Optimal: `:set incsearch<CR>/decode<CR>` (23 keystrokes)',
      },
      validation = {
        { type = 'cursor_position', target = { 2, 18 } },
      },
      expected_keystrokes = {
        {'shift',';'},
        {'s'}, {'e'}, {'t'},
        {'space'},
        {'i'}, {'n'}, {'c'}, {'s'}, {'e'}, {'a'}, {'r'}, {'c'}, {'h'},
        {'enter'},
        {'/'},
        {'d'}, {'e'}, {'c'}, {'o'}, {'d'}, {'e'},
        {'enter'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Disable wrapscan with `:set nowrapscan` and press Enter. Then search '
        .. 'forward for `end` with `/end<CR>`. Press `n` to cycle through matches. Without '
        .. 'wrapscan, the search stops at the last match instead of wrapping. '
        .. 'Your cursor should be on the last `end` at line 10.',
      initial_content = {
        'function outer()',
        '  for i = 1, 5 do',
        '    if i > 3 then',
        '      break',
        '    end',
        '  end',
        '',
        '  if true then',
        '    print("done")',
        '  end',
        'end',
      },
      initial_cursor = { 1, 0 },
      par = 23,
      hints = {
        'Type `:set nowrapscan<CR>` first, then `/end<CR>` to find the first `end`.',
        'Press `n` repeatedly to move through all `end` matches until you hit the last one.',
        'Optimal: `:set nowrapscan<CR>/end<CR>nn` (23 keystrokes) — lands on line 10 `end`.',
      },
      validation = {
        { type = 'cursor_position', target = { 10, 2 } },
      },
      expected_keystrokes = {
        {'shift',';'},
        {'s'}, {'e'}, {'t'},
        {'space'},
        {'n'}, {'o'}, {'w'}, {'r'}, {'a'}, {'p'}, {'s'}, {'c'}, {'a'}, {'n'},
        {'enter'},
        {'/'},
        {'e'}, {'n'}, {'d'},
        {'enter'},
        {'n'}, {'n'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Combine what you have learned: enable hlsearch with `:set hlsearch<CR>`, '
        .. 'search for `self` with `/self<CR>`, then use `n` three times to reach the fourth occurrence '
        .. 'and change it to `this` using `cw` (change word). The fourth `self` is on line 5.',
      initial_content = {
        'function Widget:new(opts)',
        '  local self = setmetatable({}, Widget)',
        '  self.width = opts.width or 100',
        '  self.height = opts.height or 50',
        '  self.visible = true',
        '  self.label = opts.label or "untitled"',
        '  return self',
        'end',
      },
      initial_cursor = { 1, 0 },
      par = 30,
      hints = {
        'First `:set hlsearch<CR>` to see all matches, then `/self<CR>` to start searching.',
        'Press `n` three times to reach the fourth `self`, then `cwthis<Esc>` to replace it.',
        'Optimal: `:set hlsearch<CR>/self<CR>nnncwthis<Esc>` (30 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'function Widget:new(opts)',
          '  local self = setmetatable({}, Widget)',
          '  self.width = opts.width or 100',
          '  self.height = opts.height or 50',
          '  this.visible = true',
          '  self.label = opts.label or "untitled"',
          '  return self',
          'end',
        } },
      },
      expected_keystrokes = {
        {'shift',';'},
        {'s'}, {'e'}, {'t'},
        {'space'},
        {'h'}, {'l'}, {'s'}, {'e'}, {'a'}, {'r'}, {'c'}, {'h'},
        {'enter'},
        {'/'},
        {'s'}, {'e'}, {'l'}, {'f'},
        {'enter'},
        {'n'}, {'n'}, {'n'},
        {'c'}, {'w'},
        {'t'}, {'h'}, {'i'}, {'s'},
        {'escape'},
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { ':set hlsearch', ':nohlsearch', ':set incsearch', ':set wrapscan' },
  xp_base = 100,

  summary = {
    text = 'Search options let you customize how Vim finds and displays matches. `hlsearch` '
      .. 'gives you a visual overview of all matches, `:noh` clears the clutter when you are '
      .. 'done. `incsearch` provides instant feedback as you type, and `wrapscan` controls '
      .. 'whether search loops around the file. Most Vim users enable all three highlighting '
      .. 'options in their config and use `:noh` (often mapped to a key) to dismiss highlights.',
    key_takeaways = {
      '`:set hlsearch` + `:noh` is the most common search workflow — highlight then dismiss',
      '`:set incsearch` gives live feedback and is strongly recommended in your config',
      '`:set nowrapscan` prevents search from looping — useful when you want to stop at the end',
    },
    next_lesson = '5.4',
  },
}
