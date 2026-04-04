-- stone/data/belts/diamond/lesson_12.lua
-- Lesson 11.12: Neovim-Specific Motions — vim.fs.find(), vim.fs.parents(), vim.snippet

return {
  id = '11.12',
  belt = 11,
  lesson = 12,
  title = 'Neovim-Specific Motions',
  belt_name = 'diamond',
  estimated_minutes = 9,
  concepts = { 'vim-fs-find', 'vim-fs-parents', 'vim-snippet', 'neovim-utilities' },

  intro = {
    text = 'Neovim ships with powerful built-in Lua utilities that many users never discover. '
      .. '`vim.fs.find()` searches for files by name or pattern starting from a given path, '
      .. '`vim.fs.parents()` iterates over all parent directories of a path (perfect for finding '
      .. 'project roots), and `vim.snippet` provides native snippet expansion without plugins. '
      .. 'These APIs let you build sophisticated file-finding helpers and editor tooling using '
      .. 'nothing but the standard Neovim runtime.',
    key_takeaways = {
      '`vim.fs.find(names, opts)` searches upward or downward for files matching names or a function',
      '`vim.fs.parents(path)` returns an iterator over every parent directory up to the filesystem root',
      '`vim.snippet.expand(body)` expands an LSP-style snippet string at the cursor',
      'Combine `vim.fs.parents()` with `vim.fs.find()` to locate project root markers like `.git`',
      'These utilities replace many common plugin dependencies with zero-config built-ins',
    },
    demo = {
      description = 'Watch writing a project root finder using vim.fs.parents and vim.fs.find.',
      keystrokes = { 'o', 'l', 'o', 'c', 'a', 'l', ' ', 'r', 'o', 'o', 't', ' ', '=', ' ', 'v', 'i', 'm', '.', 'f', 's', '.', 'f', 'i', 'n', 'd', '(', '{', ' ', '"', '.', 'g', 'i', 't', '"', ' ', '}', ',', ' ', '{', '}', ')', '<Esc>' },
      initial_content = {
        '-- Find the project root by searching for common markers',
        'local function find_project_root()',
      },
      initial_cursor = { 2, 0 },
    },
  },

  exercises = {
    {
      instruction = 'Write a Lua function that uses `vim.fs.find` to locate the nearest `.git` '
        .. 'directory. Replace the `-- TODO` comment on line 4 with the correct `vim.fs.find` call. '
        .. 'Use the path argument and search upward.',
      initial_content = {
        'local M = {}',
        '',
        'function M.find_git_root(start_path)',
        '  -- TODO: find .git directory',
        '  if #results > 0 then',
        '    return vim.fs.dirname(results[1])',
        '  end',
        '  return nil',
        'end',
        '',
        'return M',
      },
      initial_cursor = { 4, 0 },
      par = 77,
      hints = {
        'Delete the TODO line with `cc` to change the entire line.',
        'Type: `  local results = vim.fs.find(".git", { path = start_path, upward = true })`',
        'The `upward = true` option tells vim.fs.find to search parent directories.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local M = {}',
          '',
          'function M.find_git_root(start_path)',
          '  local results = vim.fs.find(".git", { path = start_path, upward = true })',
          '  if #results > 0 then',
          '    return vim.fs.dirname(results[1])',
          '  end',
          '  return nil',
          'end',
          '',
          'return M',
        } },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Complete this function that walks parent directories to find a project root '
        .. 'marker. Replace the `-- TODO` on line 5 with a `for` loop using `vim.fs.parents()` '
        .. 'that checks each directory for any of the marker files.',
      initial_content = {
        'local markers = { ".git", "Makefile", "package.json", "Cargo.toml" }',
        '',
        'local function find_root(start)',
        '  local path = start or vim.fn.getcwd()',
        '  -- TODO: iterate parents and check for markers',
        '    for _, marker in ipairs(markers) do',
        '      if vim.fn.isdirectory(dir .. "/" .. marker) == 1',
        '        or vim.fn.filereadable(dir .. "/" .. marker) == 1 then',
        '        return dir',
        '      end',
        '    end',
        '  end',
        '  return nil',
        'end',
      },
      initial_cursor = { 5, 0 },
      par = 40,
      hints = {
        'Delete the TODO line with `cc` and type the for loop.',
        'Type: `  for dir in vim.fs.parents(path) do`',
        '`vim.fs.parents(path)` returns an iterator yielding each parent directory.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local markers = { ".git", "Makefile", "package.json", "Cargo.toml" }',
          '',
          'local function find_root(start)',
          '  local path = start or vim.fn.getcwd()',
          '  for dir in vim.fs.parents(path) do',
          '    for _, marker in ipairs(markers) do',
          '      if vim.fn.isdirectory(dir .. "/" .. marker) == 1',
          '        or vim.fn.filereadable(dir .. "/" .. marker) == 1 then',
          '        return dir',
          '      end',
          '    end',
          '  end',
          '  return nil',
          'end',
        } },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Configure a snippet expansion helper. Replace the `-- TODO` on line 5 with '
        .. 'a call to `vim.snippet.expand(body)` that expands the snippet string passed to the function.',
      initial_content = {
        'local M = {}',
        '',
        '--- Expand a snippet at the current cursor position.',
        'function M.expand_snippet(body)',
        '  -- TODO: expand the snippet',
        'end',
        '',
        '--- Common snippets for Lua development.',
        'M.lua_snippets = {',
        '  fn = "local function ${1:name}(${2:args})\\n  ${0}\\nend",',
        '  req = "local ${1:mod} = require(\\"${2:module}\\")",',
        '  ife = "if ${1:condition} then\\n  ${2}\\nelse\\n  ${0}\\nend",',
        '}',
        '',
        'return M',
      },
      initial_cursor = { 5, 0 },
      par = 30,
      hints = {
        'Delete the TODO line with `cc` to replace it.',
        'Type: `  vim.snippet.expand(body)`',
        '`vim.snippet.expand()` takes an LSP-style snippet string and expands it at the cursor.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local M = {}',
          '',
          '--- Expand a snippet at the current cursor position.',
          'function M.expand_snippet(body)',
          '  vim.snippet.expand(body)',
          'end',
          '',
          '--- Common snippets for Lua development.',
          'M.lua_snippets = {',
          '  fn = "local function ${1:name}(${2:args})\\n  ${0}\\nend",',
          '  req = "local ${1:mod} = require(\\"${2:module}\\")",',
          '  ife = "if ${1:condition} then\\n  ${2}\\nelse\\n  ${0}\\nend",',
          '}',
          '',
          'return M',
        } },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Build a file finder that combines `vim.fs.find` with a filter function. '
        .. 'Replace the `-- TODO` on line 4 with a `vim.fs.find` call that uses a function predicate '
        .. 'to find all `.lua` files under the given directory. The function should check that '
        .. 'the name ends with `.lua`.',
      initial_content = {
        'local M = {}',
        '',
        'function M.find_lua_files(dir)',
        '  -- TODO: find all .lua files using a function predicate',
        '  return files',
        'end',
        '',
        'function M.find_test_files(dir)',
        '  local lua_files = M.find_lua_files(dir)',
        '  return vim.tbl_filter(function(f)',
        '    return f:match("_spec%.lua$") or f:match("_test%.lua$")',
        '  end, lua_files)',
        'end',
        '',
        'return M',
      },
      initial_cursor = { 4, 0 },
      par = 105,
      hints = {
        'Delete the TODO line with `cc` and type the vim.fs.find call.',
        'Use a function predicate: `function(name) return name:match("%.lua$") end`',
        'Full line: `  local files = vim.fs.find(function(name) return name:match("%.lua$") end, { path = dir, type = "file" })`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local M = {}',
          '',
          'function M.find_lua_files(dir)',
          '  local files = vim.fs.find(function(name) return name:match("%.lua$") end, { path = dir, type = "file" })',
          '  return files',
          'end',
          '',
          'function M.find_test_files(dir)',
          '  local lua_files = M.find_lua_files(dir)',
          '  return vim.tbl_filter(function(f)',
          '    return f:match("_spec%.lua$") or f:match("_test%.lua$")',
          '  end, lua_files)',
          'end',
          '',
          'return M',
        } },
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { 'vim.fs.find', 'vim.fs.parents', 'vim.snippet.expand' },
  xp_base = 130,

  summary = {
    text = 'Neovim provides powerful file-system and snippet utilities out of the box. '
      .. '`vim.fs.find()` replaces external file-search dependencies with upward/downward search '
      .. 'and function predicates. `vim.fs.parents()` makes project root detection trivial by '
      .. 'iterating parent directories. `vim.snippet.expand()` gives you native LSP snippet '
      .. 'expansion without any plugins. These built-in APIs are the foundation of efficient '
      .. 'Neovim-specific tooling.',
    key_takeaways = {
      '`vim.fs.find(names, { path = ..., upward = true })` searches parent directories for files',
      '`vim.fs.find(fn, { path = ..., type = "file" })` accepts a function predicate for flexible matching',
      '`vim.fs.parents(path)` yields each parent directory up to the root',
      '`vim.snippet.expand(body)` expands LSP snippet strings at the cursor position',
    },
    next_lesson = '11.13',
  },
}
