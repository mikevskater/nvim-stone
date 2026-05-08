-- stone/data/belts/brown/lesson_09.lua
-- Lesson 8.9: Batch Operations — :argdo :bufdo :windo :tabdo :cdo :cfdo

return {
  id = '8.9',
  belt = 8,
  lesson = 9,
  title = 'Batch Operations',
  belt_name = 'brown',
  estimated_minutes = 8,
  concepts = { 'argdo', 'bufdo', 'windo', 'tabdo', 'cdo', 'batch-substitute' },

  intro = {
    text = 'Vim provides `:do` commands that repeat an action across multiple targets. '
      .. '`:bufdo {cmd}` runs a command in every open buffer. `:argdo {cmd}` runs it in every '
      .. 'file in the argument list. `:windo {cmd}` runs it in every visible window. `:tabdo {cmd}` '
      .. 'runs it in every tab page. `:cdo {cmd}` runs it on every quickfix entry. '
      .. 'Combined with `:s` or `:normal`, these let you make the same edit across your entire project.',
    key_takeaways = {
      '`:bufdo {cmd}` runs a command in every open buffer',
      '`:argdo {cmd}` runs a command in every file in the argument list',
      '`:windo {cmd}` runs a command in every visible window',
      '`:cdo {cmd}` runs a command on each quickfix list entry',
      'Common pattern: `:bufdo %s/old/new/ge | update` — substitute and save across all buffers',
    },
    demo = {
      description = 'Watch a batch substitution command being constructed.',
      keystrokes = { ':', 'b', 'u', 'f', 'd', 'o', ' ', '%', 's', '/', 'v', 'a', 'r', '/', 'l', 'e', 't', '/', 'g', 'e', '<CR>' },
      initial_content = {
        '-- Batch operations let you edit',
        '-- across multiple files at once.',
        'var x = 1',
        'var y = 2',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'This file simulates a multi-file edit. Use `:%s/var/const/g` to change '
        .. 'all `var` declarations to `const`. In a real project you would use `:bufdo %s/var/const/ge` '
        .. 'across all buffers, but here we practice the substitution part.',
      initial_content = {
        'var express = require("express")',
        'var app = express()',
        'var port = 3000',
        'var router = express.Router()',
        'var middleware = require("./middleware")',
      },
      initial_cursor = { 1, 0 },
      par = 16,
      hints = {
        'Type `:%s/var/const/g` and press Enter.',
        'The `%` means all lines, `g` means all occurrences on each line.',
        'Every `var` becomes `const`.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'const express = require("express")',
          'const app = express()',
          'const port = 3000',
          'const router = express.Router()',
          'const middleware = require("./middleware")',
        } },
      },
      expected_keystrokes = {
        {'shift', ';'},
        {'shift', '5'},
        {'s'},
        {'/'},
        {'v'}, {'a'}, {'r'},
        {'/'},
        {'c'}, {'o'}, {'n'}, {'s'}, {'t'},
        {'/'},
        {'g'},
        {'enter'},
      },
      filetype = 'javascript',
    },
    {
      instruction = 'Use `:%s/Copyright 2023/Copyright 2024/g` to update the copyright year '
        .. 'on all lines. This simulates what `:argdo %s/Copyright 2023/Copyright 2024/ge` '
        .. 'would do across every file in the argument list.',
      initial_content = {
        '/* Copyright 2023 Acme Corp */',
        '/* All rights reserved */',
        '',
        'function main() {',
        '  // Copyright 2023 - Internal use only',
        '  return init()',
        '}',
      },
      initial_cursor = { 1, 0 },
      par = 37,
      hints = {
        'Type `:%s/Copyright 2023/Copyright 2024/g` and press Enter.',
        'Both copyright lines (1 and 5) get updated.',
        'The `g` flag ensures multiple matches on one line would all be replaced.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '/* Copyright 2024 Acme Corp */',
          '/* All rights reserved */',
          '',
          'function main() {',
          '  // Copyright 2024 - Internal use only',
          '  return init()',
          '}',
        } },
      },
      expected_keystrokes = {
        {'shift', ';'},
        {'shift', '5'},
        {'s'},
        {'/'},
        {'shift', 'c'}, {'o'}, {'p'}, {'y'}, {'r'}, {'i'}, {'g'}, {'h'}, {'t'},
        {'space'},
        {'2'}, {'0'}, {'2'}, {'3'},
        {'/'},
        {'shift', 'c'}, {'o'}, {'p'}, {'y'}, {'r'}, {'i'}, {'g'}, {'h'}, {'t'},
        {'space'},
        {'2'}, {'0'}, {'2'}, {'4'},
        {'/'},
        {'g'},
        {'enter'},
      },
      filetype = 'javascript',
    },
    {
      instruction = 'Use `:%s/localhost:3000/api.example.com/g` to update all API endpoint URLs '
        .. 'from local development to production. This is the kind of edit you would apply across '
        .. 'all buffers with `:bufdo`.',
      initial_content = {
        'const AUTH_URL = "http://localhost:3000/auth"',
        'const DATA_URL = "http://localhost:3000/data"',
        'const USER_URL = "http://localhost:3000/users"',
        'const ADMIN_URL = "http://localhost:3000/admin"',
      },
      initial_cursor = { 1, 0 },
      par = 39,
      hints = {
        'Type `:%s/localhost:3000/api.example.com/g` and press Enter.',
        'All four URLs get updated to the production domain.',
        'In a real project: `:bufdo %s/localhost:3000/api.example.com/ge | update`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'const AUTH_URL = "http://api.example.com/auth"',
          'const DATA_URL = "http://api.example.com/data"',
          'const USER_URL = "http://api.example.com/users"',
          'const ADMIN_URL = "http://api.example.com/admin"',
        } },
      },
      expected_keystrokes = {
        {'shift', ';'},
        {'shift', '5'},
        {'s'},
        {'/'},
        {'l'}, {'o'}, {'c'}, {'a'}, {'l'}, {'h'}, {'o'}, {'s'}, {'t'},
        {'shift', ';'},
        {'3'}, {'0'}, {'0'}, {'0'},
        {'/'},
        {'a'}, {'p'}, {'i'},
        {'.'},
        {'e'}, {'x'}, {'a'}, {'m'}, {'p'}, {'l'}, {'e'},
        {'.'},
        {'c'}, {'o'}, {'m'},
        {'/'},
        {'g'},
        {'enter'},
      },
      filetype = 'javascript',
    },
    {
      instruction = 'Complete the batch command on line 1 by replacing `COMMAND` with the correct '
        .. 'text. The command should substitute `debug` with `info` across all buffers. The full '
        .. 'command is: `bufdo %s/debug/info/ge | update`.',
      initial_content = {
        ':COMMAND',
        '',
        '-- The above command should:',
        '-- 1. Open each buffer',
        '-- 2. Replace "debug" with "info" everywhere',
        '-- 3. Save each buffer',
      },
      initial_cursor = { 1, 1 },
      par = 35,
      hints = {
        'Replace `COMMAND` with `bufdo %s/debug/info/ge | update`.',
        'Use `cw` or `ciW` to change the word, then type the full command.',
        '`e` flag suppresses errors when no match is found in a buffer.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          ':bufdo %s/debug/info/ge | update',
          '',
          '-- The above command should:',
          '-- 1. Open each buffer',
          '-- 2. Replace "debug" with "info" everywhere',
          '-- 3. Save each buffer',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'i'}, {'shift', 'w'},
        {'b'}, {'u'}, {'f'}, {'d'}, {'o'},
        {'space'},
        {'shift', '5'},
        {'s'},
        {'/'},
        {'d'}, {'e'}, {'b'}, {'u'}, {'g'},
        {'/'},
        {'i'}, {'n'}, {'f'}, {'o'},
        {'/'},
        {'g'}, {'e'},
        {'space'},
        {'shift', '\\'},
        {'space'},
        {'u'}, {'p'}, {'d'}, {'a'}, {'t'}, {'e'},
        {'escape'},
      },
      filetype = 'vim',
    },
  },

  keys_introduced = { ':argdo', ':bufdo', ':windo', ':tabdo', ':cdo', ':cfdo' },
  xp_base = 130,

  summary = {
    text = 'Batch operations with `:bufdo`, `:argdo`, `:windo`, and `:cdo` let you apply the same '
      .. 'edit across multiple files, windows, or quickfix entries. The most common pattern is '
      .. '`:bufdo %s/old/new/ge | update` — substitute in every buffer and save. The `e` flag '
      .. 'suppresses errors when a buffer has no matches. These commands turn Vim into a project-wide '
      .. 'refactoring tool.',
    key_takeaways = {
      '`:bufdo {cmd}` runs in every buffer; `:argdo {cmd}` runs in every arg file',
      '`:cdo {cmd}` runs on each quickfix entry — great with `:grep` results',
      'Pattern: `:bufdo %s/old/new/ge | update` — substitute + save everywhere',
      'The `e` flag in `s///ge` prevents errors when no match exists in a file',
    },
    next_lesson = '8.10',
  },
}
