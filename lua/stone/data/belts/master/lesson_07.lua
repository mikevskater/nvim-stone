-- stone/data/belts/master/lesson_07.lua
-- Lesson 12.7: Multi-file Refactoring

return {
  id = '12.7',
  belt = 12,
  lesson = 7,
  title = 'Multi-file Refactoring',
  belt_name = 'master',
  estimated_minutes = 10,
  concepts = { 'cdo', 'cfdo', 'argdo', 'quickfix-pipeline', 'multi-file-substitution' },

  intro = {
    text = 'Multi-file refactoring in Vim revolves around two pipelines: the quickfix list '
      .. 'and the argument list. After populating the quickfix list (via `:grep`, `:vimgrep`, '
      .. 'or an LSP), `:cdo` executes a command on every quickfix entry, while `:cfdo` runs '
      .. 'once per file. The argument list (`:args`) paired with `:argdo` provides a similar '
      .. 'workflow for an explicit set of files. Combine these with `:s`, macros, or `:normal` '
      .. 'to rename functions, update imports, and perform sweeping codebase changes — all '
      .. 'without leaving Vim.',
    key_takeaways = {
      '`:cdo s/old/new/g` runs a substitution on every quickfix entry',
      '`:cfdo %s/old/new/ge | update` processes each file once and saves',
      '`:argdo %s/old/new/ge | update` substitutes across the argument list',
      '`:cdo normal @q` applies a macro to every quickfix match',
      'Always add the `e` flag to suppress "pattern not found" errors',
    },
    demo = {
      description = 'Watch `:cfdo %s/getData/fetchData/ge | update` rename a function across files.',
      keystrokes = { ':', 'c', 'f', 'd', 'o', ' ', '%', 's', '/', 'g', 'e', 't', 'D', 'a', 't', 'a',
        '/', 'f', 'e', 't', 'c', 'h', 'D', 'a', 't', 'a', '/', 'g', 'e', ' ', '|', ' ', 'u', 'p',
        'd', 'a', 't', 'e', '<CR>' },
      initial_content = {
        'import { getData } from "./api";',
        '',
        'export function loadUser() {',
        '  const user = getData("/users/me");',
        '  return user;',
        '}',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'You have quickfix results showing uses of `getUserName`. Use `:cdo` to rename '
        .. 'it to `fetchUserName` across all entries. Replace the TODO comment with the correct '
        .. '`:cdo` command.',
      initial_content = {
        '-- Quickfix-driven rename workflow',
        '-- Step 1: :vimgrep /getUserName/ **/*.lua',
        '-- Step 2: Run the substitution on every entry',
        '-- TODO: replace with :cdo command',
        '',
        '-- Verification: all instances renamed',
        'local name = fetchUserName(user_id)',
        'local display = "User: " .. fetchUserName(current)',
      },
      initial_cursor = { 4, 0 },
      par = 55,
      hints = {
        'Use `cc` to replace the TODO line.',
        'Type: `:cdo s/getUserName/fetchUserName/g`',
        'This runs the substitution on every quickfix entry.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- Quickfix-driven rename workflow',
          '-- Step 1: :vimgrep /getUserName/ **/*.lua',
          '-- Step 2: Run the substitution on every entry',
          ':cdo s/getUserName/fetchUserName/g',
          '',
          '-- Verification: all instances renamed',
          'local name = fetchUserName(user_id)',
          'local display = "User: " .. fetchUserName(current)',
        } },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Complete the `:cfdo` command that renames the `HttpClient` class to `ApiClient` '
        .. 'in each file and writes the changes. Replace the placeholder on line 3.',
      initial_content = {
        '-- Multi-file class rename using :cfdo',
        '-- Processes each file once (more efficient than :cdo for multiple matches per file)',
        ':cfdo REPLACE_ME',
        '',
        '-- Expected result in each file:',
        'from api_client import ApiClient',
        '',
        'class UserService:',
        '    def __init__(self):',
        '        self.client = ApiClient(base_url="https://api.example.com")',
      },
      initial_cursor = { 3, 6 },
      par = 48,
      hints = {
        'Position cursor on `REPLACE_ME` and use `cW` to change the word.',
        'Type: `%s/HttpClient/ApiClient/ge | update` then `<Esc>`.',
        'The `e` flag prevents errors when a file has no match; `update` saves only if changed.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- Multi-file class rename using :cfdo',
          '-- Processes each file once (more efficient than :cdo for multiple matches per file)',
          ':cfdo %s/HttpClient/ApiClient/ge | update',
          '',
          '-- Expected result in each file:',
          'from api_client import ApiClient',
          '',
          'class UserService:',
          '    def __init__(self):',
          '        self.client = ApiClient(base_url="https://api.example.com")',
        } },
      },
      filetype = 'python',
    },
    {
      instruction = 'Write an `:argdo` command to update the copyright year from 2023 to 2024 in all '
        .. 'files in the argument list. Replace the TODO line with the full command.',
      initial_content = {
        '# Bulk copyright update across project files',
        '# Step 1: :args **/*.py',
        '# Step 2: Run substitution across all args',
        '# TODO: argdo command here',
        '',
        '# After running, each file header should read:',
        '# Copyright (c) 2024 Acme Corp. All rights reserved.',
      },
      initial_cursor = { 4, 0 },
      par = 38,
      hints = {
        'Use `cc` to replace the TODO comment.',
        'Type: `:argdo %s/2023/2024/ge | update` — targeting just the year is sufficient.',
        'The `e` flag is important: not every file may contain the pattern.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '# Bulk copyright update across project files',
          '# Step 1: :args **/*.py',
          '# Step 2: Run substitution across all args',
          ':argdo %s/2023/2024/ge | update',
          '',
          '# After running, each file header should read:',
          '# Copyright (c) 2024 Acme Corp. All rights reserved.',
        } },
      },
      filetype = 'python',
    },
    {
      instruction = 'Perform the actual refactoring: rename `handleRequest` to `processRequest` on '
        .. 'lines 2, 6, and 9. Use a single `:%s` command or manual edits.',
      initial_content = {
        'const express = require("express");',
        'function handleRequest(req, res) {',
        '  const data = parseBody(req);',
        '  res.json({ ok: true, data });',
        '}',
        'app.get("/api/users", handleRequest);',
        '',
        '// Route configuration',
        'app.post("/api/orders", handleRequest);',
      },
      initial_cursor = { 2, 9 },
      par = 40,
      hints = {
        'Use `:%s/handleRequest/processRequest/g<CR>` to replace all occurrences at once.',
        'Alternatively, use `*` on `handleRequest` then `cgn` + `processRequest` + `<Esc>` then `.` twice.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'const express = require("express");',
          'function processRequest(req, res) {',
          '  const data = parseBody(req);',
          '  res.json({ ok: true, data });',
          '}',
          'app.get("/api/users", processRequest);',
          '',
          '// Route configuration',
          'app.post("/api/orders", processRequest);',
        } },
      },
      filetype = 'javascript',
    },
  },

  keys_introduced = { ':cdo', ':cfdo', ':argdo', ':args', ':update' },
  xp_base = 155,

  summary = {
    text = 'Multi-file refactoring in Vim chains together quickfix or argument lists with batch '
      .. 'commands. `:cdo` runs per quickfix entry (ideal for targeted changes), `:cfdo` runs per '
      .. 'file (efficient when multiple matches exist per file), and `:argdo` works across the '
      .. 'argument list. The `e` flag in substitutions prevents errors on files without matches, '
      .. 'and piping to `| update` saves only modified buffers. Combined with macros via '
      .. '`:cdo normal @q`, these tools let you perform complex refactors across an entire '
      .. 'codebase without leaving Vim.',
    key_takeaways = {
      '`:cdo` runs a command on each quickfix entry; `:cfdo` runs once per file',
      '`:argdo` operates on every file in the argument list',
      'Always use the `e` flag: `%s/old/new/ge` avoids errors on non-matching files',
      'Pipe to `| update` to auto-save only changed buffers',
    },
    next_lesson = '12.8',
  },
}
