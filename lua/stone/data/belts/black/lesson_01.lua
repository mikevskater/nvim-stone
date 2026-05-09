-- stone/data/belts/black/lesson_01.lua
-- Lesson 10.1: Jump List Navigation — Ctrl-o, Ctrl-i, :jumps

return {
  id = '10.1',
  belt = 10,
  lesson = 1,
  title = 'Jump List Navigation',
  belt_name = 'black',
  estimated_minutes = 8,
  concepts = { 'jump-list', 'ctrl-o', 'ctrl-i', 'jumps-command' },

  intro = {
    text = 'Every time you make a "jump" — a search, a `G` command, a `:` line address, or similar — '
      .. 'Neovim records where you were in the jump list. `Ctrl-o` takes you back to the previous '
      .. 'jump position, and `Ctrl-i` moves you forward again. This lets you bounce between distant '
      .. 'parts of a file (or even across files) without losing your place. Use `:jumps` to see the '
      .. 'full list of recorded positions.',
    key_takeaways = {
      '`Ctrl-o` jumps backward through the jump list (older positions)',
      '`Ctrl-i` jumps forward through the jump list (newer positions)',
      '`:jumps` displays the full jump list with file, line, and column',
      'Searches (`/`, `?`), `G`, `gg`, `%`, marks, and `:` line jumps all create jump entries',
      'The jump list persists across the current session, even across buffers',
    },
    demo = {
      description = 'Watch jumping to different locations and then navigating back with Ctrl-o.',
      keystrokes = { 'g', 'g', 'G', '<C-o>', '<C-o>' },
      initial_content = {
        'def connect(host, port):',
        '    sock = socket.create_connection((host, port))',
        '    return sock',
        '',
        'def send_message(sock, data):',
        '    payload = json.dumps(data)',
        '    sock.sendall(payload.encode())',
        '',
        'def close(sock):',
        '    sock.shutdown(socket.SHUT_RDWR)',
        '    sock.close()',
      },
      initial_cursor = { 5, 0 },
    },
  },

  exercises = {
    {
      instruction = 'You are editing a Python module. Jump to the last line with `G`, then jump '
        .. 'back to where you started with `Ctrl-o`. Your cursor should end up on line 1.',
      initial_content = {
        'class EventEmitter:',
        '    def __init__(self):',
        '        self.listeners = {}',
        '',
        '    def on(self, event, callback):',
        '        if event not in self.listeners:',
        '            self.listeners[event] = []',
        '        self.listeners[event].append(callback)',
        '',
        '    def emit(self, event, *args):',
        '        for cb in self.listeners.get(event, []):',
        '            cb(*args)',
      },
      initial_cursor = { 1, 0 },
      par = 3,
      hints = {
        'Press `G` to jump to the last line of the file.',
        'Press `Ctrl-o` to jump back to your previous position (line 1).',
        'Sequence: `G` then `Ctrl-o` — you should land back on line 1, column 0.',
      },
      validation = {
        { type = 'cursor_position', expected = { 1, 0 } },
      },
      expected_keystrokes = {
        {'shift', 'g'},
        {'ctrl', 'o'},
      },
      filetype = 'python',
    },
    {
      instruction = 'Navigate this JavaScript file by searching. Use `/export` to jump to the '
        .. 'export line, then press `Ctrl-o` to return to the starting position on line 3.',
      initial_content = {
        'import { readFile } from "fs/promises";',
        '',
        'async function loadConfig(path) {',
        '  const raw = await readFile(path, "utf-8");',
        '  return JSON.parse(raw);',
        '}',
        '',
        'function validateConfig(config) {',
        '  if (!config.host) throw new Error("missing host");',
        '  if (!config.port) throw new Error("missing port");',
        '  return true;',
        '}',
        '',
        'export { loadConfig, validateConfig };',
      },
      initial_cursor = { 3, 0 },
      par = 10,
      hints = {
        'Type `/export<CR>` to search for "export" — this creates a jump list entry.',
        'Press `Ctrl-o` to jump back to line 3 where you started.',
        'Sequence: `/export` `<CR>` then `Ctrl-o` to get back to line 3.',
      },
      validation = {
        { type = 'cursor_position', expected = { 3, 0 } },
      },
      expected_keystrokes = {
        {'/'},
        {'e'}, {'x'}, {'p'}, {'o'}, {'r'}, {'t'},
        {'enter'},
        {'ctrl', 'o'},
      },
      filetype = 'javascript',
    },
    {
      instruction = 'Practice multiple jumps. Start on line 1. Jump to line 8 with `8G`, then '
        .. 'to line 15 with `15G`, then use `Ctrl-o` to go back to line 8, and `Ctrl-o` again '
        .. 'to return to line 1.',
      initial_content = {
        'local M = {}',
        '',
        'function M.setup(opts)',
        '  M.config = vim.tbl_deep_extend("force", M.defaults, opts or {})',
        'end',
        '',
        '--- Parse a buffer into tokens.',
        'function M.parse(bufnr)',
        '  local lines = vim.api.nvim_buf_get_lines(bufnr, 0, -1, false)',
        '  local tokens = {}',
        '  for i, line in ipairs(lines) do',
        '    for word in line:gmatch("%S+") do',
        '      table.insert(tokens, { line = i, text = word })',
        '    end',
        '  end',
        '  return tokens',
        'end',
        '',
        'return M',
      },
      initial_cursor = { 1, 0 },
      par = 8,
      hints = {
        'Type `8G` to jump to line 8, then `15G` to jump to line 15.',
        'Now press `Ctrl-o` once to go back to line 8, then `Ctrl-o` again to return to line 1.',
        'Full sequence: `8G` `15G` `Ctrl-o` `Ctrl-o` — you end on line 1.',
      },
      validation = {
        { type = 'cursor_position', expected = { 1, 0 } },
      },
      expected_keystrokes = {
        {'8'}, {'shift', 'g'},
        {'1'}, {'5'}, {'shift', 'g'},
        {'ctrl', 'o'},
        {'ctrl', 'o'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Use `Ctrl-i` to move forward in the jump list. Start on line 1, jump to '
        .. 'line 10 with `10G`, press `Ctrl-o` to go back to line 1, then press `Ctrl-i` to '
        .. 'return forward to line 10.',
      initial_content = {
        'from dataclasses import dataclass',
        '',
        '@dataclass',
        'class Point:',
        '    x: float',
        '    y: float',
        '',
        '    def distance_to(self, other: "Point") -> float:',
        '        dx = self.x - other.x',
        '        dy = self.y - other.y',
        '        return (dx ** 2 + dy ** 2) ** 0.5',
        '',
        '    def translate(self, dx: float, dy: float) -> "Point":',
        '        return Point(self.x + dx, self.y + dy)',
      },
      initial_cursor = { 1, 0 },
      par = 6,
      hints = {
        'First `10G` to jump to line 10, creating a jump list entry.',
        'Press `Ctrl-o` to jump back to line 1, then `Ctrl-i` to jump forward to line 10.',
        'Sequence: `10G` `Ctrl-o` `Ctrl-i` — you end on line 10.',
      },
      validation = {
        { type = 'cursor_position', expected = { 10, 0 } },
      },
      expected_keystrokes = {
        {'1'}, {'0'}, {'shift', 'g'},
        {'ctrl', 'o'},
        {'ctrl', 'i'},
      },
      filetype = 'python',
    },
  },

  keys_introduced = { 'Ctrl-o', 'Ctrl-i', ':jumps' },
  xp_base = 120,

  summary = {
    text = 'The jump list is one of Neovim\'s most powerful navigation features. Every search, '
      .. 'line jump, or mark command records your position. `Ctrl-o` and `Ctrl-i` let you move '
      .. 'backward and forward through these positions effortlessly, even across files. Use '
      .. '`:jumps` to inspect the list when you need to understand your navigation history.',
    key_takeaways = {
      '`Ctrl-o` moves to the previous (older) position in the jump list',
      '`Ctrl-i` moves to the next (newer) position in the jump list',
      '`:jumps` shows the full jump list with line numbers and file paths',
      'Searches, `G` commands, marks, and `:` addresses all create jump entries',
    },
    next_lesson = '10.2',
  },
}
