-- stone/data/belts/blue/lesson_10.lua
-- Lesson 5.10: The Global Command — :g/pattern/command :g! :v

return {
  id = '5.10',
  belt = 5,
  lesson = 10,
  title = 'The Global Command',
  belt_name = 'blue',
  estimated_minutes = 6,
  concepts = { 'global-command', 'global-inverse', 'global-delete', 'global-with-commands' },

  intro = {
    text = 'The `:g` (global) command is one of Vim\'s most powerful features. It executes an Ex '
      .. 'command on every line matching a pattern. The syntax is `:g/pattern/command`. For example, '
      .. '`:g/TODO/d` deletes every line containing "TODO". The inverse forms `:g!` and `:v` operate '
      .. 'on lines that do NOT match the pattern. You can combine `:g` with any Ex command: `d` to '
      .. 'delete, `normal` to run normal-mode keystrokes, `s` to substitute, `m` to move lines, '
      .. 'and much more. This turns a multi-step editing task into a single command.',
    key_takeaways = {
      '`:g/pattern/command` runs command on every line matching pattern',
      '`:g!/pattern/command` or `:v/pattern/command` runs on non-matching lines',
      '`:g/pattern/d` is the classic way to delete all matching lines',
      '`:g/pattern/normal @q` runs a macro on every matching line',
    },
    demo = {
      description = 'Watch `:g/console.log/d` remove all debug logging statements at once.',
      keystrokes = { ':', 'g', '/', 'c', 'o', 'n', 's', 'o', 'l', 'e', '.', 'l', 'o', 'g', '/', 'd', '<CR>' },
      initial_content = {
        'function fetchUsers(url) {',
        '  console.log("fetching:", url);',
        '  const response = await fetch(url);',
        '  console.log("status:", response.status);',
        '  const data = await response.json();',
        '  console.log("users:", data.length);',
        '  return data;',
        '}',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'Use `:g/--/d` to delete all comment lines (lines containing `--`) '
        .. 'from this Lua configuration file.',
      initial_content = {
        '-- Database configuration',
        'local config = {}',
        '-- Host defaults to localhost',
        'config.host = "localhost"',
        '-- Standard PostgreSQL port',
        'config.port = 5432',
        'config.database = "app_production"',
        '-- Connection pool size',
        'config.pool_size = 10',
        'return config',
      },
      initial_cursor = { 1, 0 },
      par = 8,
      hints = {
        'The `:g` command can target lines by pattern and apply any Ex command.',
        'Type `:g/--/d` to delete every line that contains `--`.',
        'Optimal: `:g/--/d<CR>` (8 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local config = {}',
          'config.host = "localhost"',
          'config.port = 5432',
          'config.database = "app_production"',
          'config.pool_size = 10',
          'return config',
        } },
      },
      expected_keystrokes = {
        {'shift',';'},
        {'g'},
        {'/'},
        {'-'}, {'-'},
        {'/'},
        {'d'},
        {'enter'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Use `:g/^$/d` to delete all blank lines from this Python file.',
      initial_content = {
        'import os',
        'import sys',
        '',
        'def connect(host, port):',
        '    sock = socket.create_connection((host, port))',
        '    return sock',
        '',
        '',
        'def disconnect(sock):',
        '    sock.close()',
        '',
        'def main():',
        '    conn = connect("localhost", 8080)',
        '    disconnect(conn)',
      },
      initial_cursor = { 1, 0 },
      par = 8,
      hints = {
        'An empty line matches the pattern `^$` (start of line immediately followed by end).',
        'Type `:g/^$/d` to delete all blank lines.',
        'Optimal: `:g/^$/d<CR>` (8 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'import os',
          'import sys',
          'def connect(host, port):',
          '    sock = socket.create_connection((host, port))',
          '    return sock',
          'def disconnect(sock):',
          '    sock.close()',
          'def main():',
          '    conn = connect("localhost", 8080)',
          '    disconnect(conn)',
        } },
      },
      expected_keystrokes = {
        {'shift',';'},
        {'g'},
        {'/'},
        {'shift','6'},
        {'shift','4'},
        {'/'},
        {'d'},
        {'enter'},
      },
      filetype = 'python',
    },
    {
      instruction = 'Use `:v/return/d` to keep ONLY the lines that contain `return`. '
        .. 'The `:v` command deletes lines that do NOT match the pattern.',
      initial_content = {
        'function get_name(user)',
        '  if not user then',
        '    return nil',
        '  end',
        '  local name = user.first .. " " .. user.last',
        '  return name',
        'end',
        '',
        'function get_age(user)',
        '  if not user then',
        '    return -1',
        '  end',
        '  return os.time() - user.born',
        'end',
      },
      initial_cursor = { 1, 0 },
      par = 12,
      hints = {
        '`:v/pattern/command` is the inverse of `:g` — it acts on lines NOT matching pattern.',
        'Type `:v/return/d` to delete every line that does not contain `return`.',
        'Optimal: `:v/return/d<CR>` (12 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '    return nil',
          '  return name',
          '    return -1',
          '  return os.time() - user.born',
        } },
      },
      expected_keystrokes = {
        {'shift',';'},
        {'v'},
        {'/'},
        {'r'}, {'e'}, {'t'}, {'u'}, {'r'}, {'n'},
        {'/'},
        {'d'},
        {'enter'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Use `:g/TODO/normal 0f:lD` to truncate every TODO line at the colon, '
        .. 'removing the description but keeping the `TODO` marker. The `normal` command '
        .. 'executes normal-mode keystrokes on each matching line: `0` goes to start, '
        .. '`f:` finds the colon, `l` moves past it, and `D` deletes to end of line.',
      initial_content = {
        'function setup()',
        '  load_config()       -- TODO: handle missing config file',
        '  init_database()     -- TODO: add retry logic',
        '  start_server()',
        '  register_routes()   -- TODO: validate route handlers',
        '  log("ready")',
        'end',
      },
      initial_cursor = { 1, 0 },
      par = 21,
      hints = {
        '`:g` can run `normal` to execute normal-mode commands on matching lines.',
        'The command `0f:lD` goes to column 0, finds `:`, moves right, and deletes to end.',
        'Optimal: `:g/TODO/normal 0f:lD<CR>` (21 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'function setup()',
          '  load_config()       -- TODO:',
          '  init_database()     -- TODO:',
          '  start_server()',
          '  register_routes()   -- TODO:',
          '  log("ready")',
          'end',
        } },
      },
      expected_keystrokes = {
        {'shift',';'},
        {'g'},
        {'/'},
        {'shift','t'}, {'shift','o'}, {'shift','d'}, {'shift','o'},
        {'/'},
        {'n'}, {'o'}, {'r'}, {'m'}, {'a'}, {'l'},
        {'space'},
        {'0'},
        {'f'},
        {'shift',';'},
        {'l'},
        {'shift','d'},
        {'enter'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Use `:g/^\\s*#/d` to delete all lines that start with a `#` comment '
        .. '(possibly preceded by whitespace) from this shell script.',
      initial_content = {
        '#!/bin/bash',
        '# Deploy script for production',
        'set -euo pipefail',
        '',
        '# Build the project',
        'npm run build',
        '',
        '# Run tests before deploying',
        'npm test',
        '',
        '# Copy files to server',
        'rsync -avz dist/ server:/var/www/',
        'echo "Deploy complete"',
      },
      initial_cursor = { 1, 0 },
      par = 11,
      hints = {
        '`^\\s*#` matches lines where `#` appears at the start, optionally preceded by spaces.',
        'Type `:g/^\\s*#/d` to remove all comment lines.',
        'Optimal: `:g/^\\s*#/d<CR>` (11 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'set -euo pipefail',
          '',
          'npm run build',
          '',
          'npm test',
          '',
          'rsync -avz dist/ server:/var/www/',
          'echo "Deploy complete"',
        } },
      },
      expected_keystrokes = {
        {'shift',';'},
        {'g'},
        {'/'},
        {'shift','6'},
        {'\\'}, {'s'},
        {'shift','8'},
        {'shift','3'},
        {'/'},
        {'d'},
        {'enter'},
      },
      filetype = 'sh',
    },
  },

  keys_introduced = { ':g/pattern/command', ':g!', ':v' },
  xp_base = 120,

  summary = {
    text = 'The global command `:g` is like a surgical tool for bulk editing. Whether you need to '
      .. 'delete matching lines, run substitutions, or apply normal-mode edits across many lines, '
      .. '`:g` handles it in a single command. Its inverse `:v` (or `:g!`) targets non-matching '
      .. 'lines, which is perfect for filtering down to just what you need.',
    key_takeaways = {
      '`:g/pattern/d` deletes all lines matching a pattern in one stroke',
      '`:v/pattern/d` keeps only the lines that match (deletes non-matches)',
      '`:g/pattern/normal <keys>` runs normal-mode commands on every matching line',
    },
    next_lesson = '5.11',
  },
}
