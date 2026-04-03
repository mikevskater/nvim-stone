-- stone/data/belts/yellow/lesson_13.lua
-- Lesson 2.13: Real Scenario: Refactor Names — cw . n *

return {
  id = '2.13',
  belt = 2,
  lesson = 13,
  title = 'Real Scenario: Refactor Names',
  belt_name = 'yellow',
  estimated_minutes = 5,
  concepts = { 'rename-variable', 'dot-repeat-applied', 'search-and-change' },

  intro = {
    text = 'Renaming variables and functions is one of the most common editing tasks. Vim makes this '
      .. 'fast with a powerful workflow: place your cursor on the word, press `*` to search for it, '
      .. 'then `cw` to change the first occurrence. Now `n` finds the next match and `.` repeats the '
      .. 'change. You get `n.n.n.` — a rapid-fire rename across the file with full control over which '
      .. 'occurrences to change. This is faster than search-and-replace for small, targeted renames.',
    key_takeaways = {
      '`*` searches for the word under the cursor',
      '`cw` changes a word — type the new name and press Escape',
      '`n` jumps to the next match, `.` repeats the last change',
      '`n.n.n.` gives you interactive, controlled renaming',
    },
  },

  exercises = {
    {
      instruction = 'Rename the variable `tmp` to `result` throughout this function. Your cursor is '
        .. 'on the first `tmp` (line 2). Use `cw` to change it to `result`, press Escape, then use '
        .. '`n.` to change each remaining occurrence.',
      initial_content = {
        'function parse_response(raw)',
        '  local tmp = json.decode(raw)',
        '  tmp.timestamp = os.time()',
        '  tmp.parsed = true',
        '  if tmp.error then',
        '    log.warn("Parse error: " .. tmp.error)',
        '    return nil',
        '  end',
        '  return tmp',
        'end',
      },
      initial_cursor = { 2, 8 },
      par = 16,
      hints = {
        'Press `cw` to delete "tmp" and enter insert mode, type `result`, then press Escape.',
        'Now press `n` to jump to the next "tmp" and `.` to repeat the change.',
        'Repeat `n.` for each remaining `tmp`. There are 5 more after the first.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'function parse_response(raw)',
          '  local result = json.decode(raw)',
          '  result.timestamp = os.time()',
          '  result.parsed = true',
          '  if result.error then',
          '    log.warn("Parse error: " .. result.error)',
          '    return nil',
          '  end',
          '  return result',
          'end',
        } },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Rename the function `getData` to `fetchData` at all three call sites. Your cursor '
        .. 'is on the first `getData` (line 5). Use `*` to search for it, then `cw` to change it. '
        .. 'Use `n.` to fix the remaining calls.',
      initial_content = {
        'const api = require("./api");',
        '',
        'async function loadDashboard() {',
        '  const users = await api.getData("/users");',
        '  const posts = await api.getData("/posts");',
        '  const stats = await api.getData("/stats");',
        '  return { users, posts, stats };',
        '}',
      },
      initial_cursor = { 4, 30 },
      par = 17,
      hints = {
        'Press `*` to search for "getData", which jumps to the next match.',
        'Use `cw` to change that occurrence to `fetchData`, then Escape.',
        'Use `n.` for each remaining match. Remember `*` already set up the search.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'const api = require("./api");',
          '',
          'async function loadDashboard() {',
          '  const users = await api.fetchData("/users");',
          '  const posts = await api.fetchData("/posts");',
          '  const stats = await api.fetchData("/stats");',
          '  return { users, posts, stats };',
          '}',
        } },
      },
      filetype = 'javascript',
    },
    {
      instruction = 'Rename the parameter `cb` to `callback` in this function. Your cursor is on '
        .. 'the `cb` in the function signature (line 1). Change all 4 occurrences using the `cw` + `n.` '
        .. 'workflow.',
      initial_content = {
        'function retry(fn, attempts, cb)',
        '  for i = 1, attempts do',
        '    local ok, err = pcall(fn)',
        '    if ok then',
        '      cb(nil, true)',
        '      return',
        '    end',
        '  end',
        '  cb("max retries exceeded")',
        'end',
      },
      initial_cursor = { 1, 30 },
      par = 14,
      hints = {
        'Press `cw` to change this `cb` to `callback`, then Escape.',
        'Use `n` to jump to the next `cb` and `.` to repeat the change.',
        'There are 3 more `cb` occurrences after the first one.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'function retry(fn, attempts, callback)',
          '  for i = 1, attempts do',
          '    local ok, err = pcall(fn)',
          '    if ok then',
          '      callback(nil, true)',
          '      return',
          '    end',
          '  end',
          '  callback("max retries exceeded")',
          'end',
        } },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Rename the class attribute `self.name` to `self.label` in this Python method. '
        .. 'Your cursor is on the first `name` after `self.` (line 3). Change all 3 usages.',
      initial_content = {
        'class Widget:',
        '    def __init__(self, name, width, height):',
        '        self.name = name',
        '        self.width = width',
        '        self.height = height',
        '',
        '    def render(self):',
        '        title = self.name.upper()',
        '        border = "-" * len(self.name)',
        '        return f"{border}\\n{title}\\n{border}"',
      },
      initial_cursor = { 3, 13 },
      par = 14,
      hints = {
        'Use `cw` to change "name" to "label", press Escape.',
        'Be careful: the parameter `name` on line 2 should NOT be changed.',
        'Use `n` to find the next match. Skip any you do not want with `n` alone; apply with `n.`.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'class Widget:',
          '    def __init__(self, name, width, height):',
          '        self.label = name',
          '        self.width = width',
          '        self.height = height',
          '',
          '    def render(self):',
          '        title = self.label.upper()',
          '        border = "-" * len(self.label)',
          '        return f"{border}\\n{title}\\n{border}"',
        } },
      },
      filetype = 'python',
    },
  },

  keys_introduced = { 'cw', '.', 'n', '*' },
  xp_base = 100,

  summary = {
    text = 'The `*` then `cw` then `n.n.n.` workflow is one of the most practical patterns in Vim. '
      .. 'It gives you the speed of search-and-replace with the precision of manual editing — you '
      .. 'decide at each match whether to apply the change or skip it.',
    key_takeaways = {
      '`*` + `cw` + `n.` is the interactive rename workflow',
      'Skip unwanted matches with `n` alone; apply with `.`',
      'This works for any word-level renaming across a file',
    },
    next_lesson = '2.14',
  },
}
