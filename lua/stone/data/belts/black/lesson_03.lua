-- stone/data/belts/black/lesson_03.lua
-- Lesson 10.3: Advanced Motions — %, gd, gD, gf, Ctrl-], Ctrl-t

return {
  id = '10.3',
  belt = 10,
  lesson = 3,
  title = 'Advanced Motions',
  belt_name = 'black',
  estimated_minutes = 9,
  concepts = { 'match-bracket', 'goto-definition', 'goto-file', 'advanced-motions' },

  intro = {
    text = 'Beyond basic word and line motions, Neovim provides powerful structural navigation. '
      .. '`%` jumps between matching brackets (`()`, `[]`, `{}`), which is essential for navigating '
      .. 'nested code. `gd` jumps to the local definition of the word under the cursor, while `gD` '
      .. 'jumps to the global definition (first occurrence in the file). `gf` opens the file whose '
      .. 'name is under the cursor. `Ctrl-]` follows a tag to its definition (when tags are available), '
      .. 'and `Ctrl-t` jumps back from a tag. These motions transform how you read and navigate code.',
    key_takeaways = {
      '`%` jumps to the matching bracket: `(` to `)`, `[` to `]`, `{` to `}`',
      '`gd` goes to the local definition of the identifier under the cursor',
      '`gD` goes to the global (first) definition in the file',
      '`gf` opens the filename under the cursor',
      '`Ctrl-]` follows a tag definition; `Ctrl-t` jumps back',
    },
    demo = {
      description = 'Watch % jumping between matching braces in nested code.',
      keystrokes = { '%', '%', 'j', '%' },
      initial_content = {
        'function process(items) {',
        '  return items.filter((x) => {',
        '    return x.active && (x.score > 50);',
        '  });',
        '}',
      },
      initial_cursor = { 1, 24 },
    },
  },

  exercises = {
    {
      instruction = 'Use `%` to navigate matching brackets. Your cursor starts on the opening '
        .. '`{` of the outer function on line 1. Press `%` to jump to its matching `}` on '
        .. 'line 11. Then press `%` again to jump back to line 1.',
      initial_content = {
        'function createServer(config) {',
        '  const app = express();',
        '',
        '  app.get("/health", (req, res) => {',
        '    res.json({ status: "ok" });',
        '  });',
        '',
        '  app.listen(config.port, () => {',
        '    console.log(`Listening on ${config.port}`);',
        '  });',
        '}',
      },
      initial_cursor = { 1, 30 },
      par = 2,
      hints = {
        'Press `%` while on the `{` at line 1 to jump to the matching `}` at line 11.',
        'Press `%` again to jump back from the `}` to the opening `{` on line 1.',
        'The `%` key toggles between matching bracket pairs.',
      },
      validation = {
        { type = 'cursor_position', expected = { 1, 30 } },
      },
      expected_keystrokes = {
        {'shift', '5'},
        {'shift', '5'},
      },
      filetype = 'javascript',
    },
    {
      instruction = 'Use `gd` to jump to a local definition. Place your cursor on the word '
        .. '`result` on line 7 (inside the return statement), then press `gd` to jump to '
        .. 'where `result` is first defined on line 4.',
      initial_content = {
        'def calculate_total(items):',
        '    tax_rate = 0.08',
        '',
        '    result = sum(item.price for item in items)',
        '    result = result * (1 + tax_rate)',
        '',
        '    return round(result, 2)',
      },
      initial_cursor = { 7, 17 },
      par = 2,
      hints = {
        'Make sure your cursor is on the word `result` on line 7.',
        'Press `gd` — Neovim searches backward for the first local definition of `result`.',
        '`gd` should land you on line 4 where `result` is first assigned.',
      },
      validation = {
        { type = 'cursor_position', expected = { 4, 4 } },
      },
      expected_keystrokes = {
        {'g'}, {'d'},
      },
      filetype = 'python',
    },
    {
      instruction = 'Delete the unnecessary parentheses around `a + b` on line 2. Your cursor '
        .. 'starts on the opening `(`. Delete it with `x`, then use `f)` to find the closing `)` '
        .. 'and delete it with `x` as well. The result should be `  return a + b * 2`.',
      initial_content = {
        'def compute(a, b):',
        '  return (a + b) * 2',
      },
      initial_cursor = { 2, 9 },
      par = 6,
      hints = {
        'Your cursor should be on the `(` before `a`. Press `x` to delete it.',
        'Now find the closing `)` — use `f)` to jump to it, then `x` to delete.',
        'Sequence: `x` (delete `(`), `f)` (find `)`), `x` (delete `)`).',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'def compute(a, b):',
          '  return a + b * 2',
        } },
      },
      expected_keystrokes = {
        {'x'},
        {'f'}, {'shift', '0'},
        {'x'},
      },
      filetype = 'python',
    },
    {
      instruction = 'Use `gD` to go to the first occurrence of a name in the file. Your cursor is '
        .. 'on `DEFAULT_TIMEOUT` on line 10. Press `gD` to jump to its definition on line 1.',
      initial_content = {
        'DEFAULT_TIMEOUT = 30',
        'MAX_RETRIES = 5',
        '',
        'class HttpClient:',
        '    def __init__(self, base_url):',
        '        self.base_url = base_url',
        '        self.session = requests.Session()',
        '',
        '    def get(self, path, timeout=None):',
        '        timeout = timeout or DEFAULT_TIMEOUT',
        '        response = self.session.get(',
        '            self.base_url + path,',
        '            timeout=timeout,',
        '        )',
        '        return response.json()',
      },
      initial_cursor = { 10, 29 },
      par = 2,
      hints = {
        'Make sure your cursor is on `DEFAULT_TIMEOUT` on line 10.',
        'Press `gD` to jump to the global (first) definition in the file.',
        '`gD` searches from the top of the file for the first occurrence of the identifier.',
      },
      validation = {
        { type = 'cursor_position', expected = { 1, 0 } },
      },
      expected_keystrokes = {
        {'g'}, {'shift', 'd'},
      },
      filetype = 'python',
    },
  },

  keys_introduced = { '%', 'gd', 'gD', 'gf', 'Ctrl-]', 'Ctrl-t' },
  xp_base = 130,

  summary = {
    text = 'Advanced motions let you navigate code structurally rather than just spatially. '
      .. '`%` matches brackets so you can jump across nested blocks instantly. `gd` and `gD` '
      .. 'find definitions without leaving Neovim. `gf` opens files referenced in code. These '
      .. 'motions are the building blocks of efficient code reading — combine them with the jump '
      .. 'list (`Ctrl-o`/`Ctrl-i`) from lesson 10.1 for seamless navigation.',
    key_takeaways = {
      '`%` jumps between matching brackets — essential for nested code',
      '`gd` finds the local definition; `gD` finds the global (first) definition',
      '`gf` opens the file path under the cursor',
      '`Ctrl-]` follows tags; `Ctrl-t` jumps back from tags',
    },
    next_lesson = '10.4',
  },
}
