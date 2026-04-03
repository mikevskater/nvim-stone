-- stone/data/belts/blue/lesson_12.lua
-- Lesson 5.12: Real Scenario: Codebase-Wide Refactor (Capstone) — :vimgrep quickfix :cdo

return {
  id = '5.12',
  belt = 5,
  lesson = 12,
  title = 'Real Scenario: Codebase-Wide Refactor',
  belt_name = 'blue',
  estimated_minutes = 8,
  concepts = { 'vimgrep', 'quickfix-list', 'cdo-substitute', 'codebase-refactor' },

  intro = {
    text = 'In real projects, refactoring spans multiple files. Vim\'s `:vimgrep` command searches '
      .. 'across files and populates the quickfix list with results. You can then use `:cdo` to '
      .. 'execute a command on every quickfix entry — such as a substitution. The workflow is: '
      .. '`:vimgrep /pattern/ files` to find matches, `:copen` to review them, and '
      .. '`:cdo s/old/new/g` to apply changes everywhere. Combined with the regex, capture groups, '
      .. 'and global commands you learned in this belt, you can perform surgical codebase-wide '
      .. 'refactors entirely from within Vim.',
    key_takeaways = {
      '`:vimgrep /pattern/ **/*.ext` searches for a pattern across files',
      '`:copen` opens the quickfix list to review matches',
      '`:cdo s/old/new/g` applies a substitution to every quickfix entry',
      'Combine capture groups, `:g`, and `:cdo` for complex multi-file refactors',
    },
    demo = {
      description = 'Watch a rename from `getData` to `fetchData` across multiple quickfix entries.',
      keystrokes = {
        ':', 'c', 'd', 'o', ' ', 's', '/', 'g', 'e', 't', 'D', 'a', 't', 'a',
        '/', 'f', 'e', 't', 'c', 'h', 'D', 'a', 't', 'a', '/', 'g', '<CR>',
      },
      initial_content = {
        'api.js|10| const result = getData(url);',
        'api.js|15| export { getData };',
        'app.js|3| import { getData } from "./api";',
        'app.js|8| const users = getData("/users");',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'This buffer simulates a JavaScript module. Use `:%s/createElement/h/g` '
        .. 'to rename the verbose `createElement` calls to a short alias `h` throughout '
        .. 'the file. This is a common refactor when adopting JSX alternatives.',
      initial_content = {
        'import { createElement } from "react";',
        '',
        'function Header() {',
        '  return createElement("div", null,',
        '    createElement("h1", null, "Welcome"),',
        '    createElement("p", null, "Get started below"),',
        '  );',
        '}',
        '',
        'function Footer() {',
        '  return createElement("span", null, "2025 Acme Corp");',
        '}',
      },
      initial_cursor = { 1, 0 },
      par = 22,
      hints = {
        'A single `:%s` command with the `g` flag can replace all occurrences in the file.',
        'Type `:%s/createElement/h/g<CR>` to rename every occurrence.',
        'Optimal: `:%s/createElement/h/g<CR>` (22 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'import { h } from "react";',
          '',
          'function Header() {',
          '  return h("div", null,',
          '    h("h1", null, "Welcome"),',
          '    h("p", null, "Get started below"),',
          '  );',
          '}',
          '',
          'function Footer() {',
          '  return h("span", null, "2025 Acme Corp");',
          '}',
        } },
      },
      filetype = 'javascript',
    },
    {
      instruction = 'Use a substitution with a capture group to convert all `console.log("...")` '
        .. 'calls to `logger.debug("...")`. The command is `:%s/console\\.log(/logger.debug(/g`.',
      initial_content = {
        'function processOrder(order) {',
        '  console.log("received order:", order.id);',
        '  const validated = validate(order);',
        '  console.log("validation result:", validated.ok);',
        '  if (!validated.ok) {',
        '    console.log("rejecting order:", order.id);',
        '    return null;',
        '  }',
        '  console.log("saving order:", order.id);',
        '  return save(order);',
        '}',
      },
      initial_cursor = { 1, 0 },
      par = 34,
      hints = {
        'You need to escape the dot in `console.log` so it matches a literal period.',
        'Type `:%s/console\\.log(/logger.debug(/g<CR>` to swap the method calls.',
        'Optimal: `:%s/console\\.log(/logger.debug(/g<CR>` (34 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'function processOrder(order) {',
          '  logger.debug("received order:", order.id);',
          '  const validated = validate(order);',
          '  logger.debug("validation result:", validated.ok);',
          '  if (!validated.ok) {',
          '    logger.debug("rejecting order:", order.id);',
          '    return null;',
          '  }',
          '  logger.debug("saving order:", order.id);',
          '  return save(order);',
          '}',
        } },
      },
      filetype = 'javascript',
    },
    {
      instruction = 'Use a capture group to convert `var` declarations to `const`. '
        .. 'Run `:%s/var \\(\\w\\+\\)/const \\1/g` to capture the variable name and reuse it. '
        .. 'This uses `\\(` and `\\)` for groups and `\\1` for the backreference.',
      initial_content = {
        'var express = require("express");',
        'var router = express.Router();',
        'var db = require("./database");',
        'var auth = require("./middleware/auth");',
        '',
        'router.get("/users", auth, function(req, res) {',
        '  var users = db.query("SELECT * FROM users");',
        '  res.json(users);',
        '});',
      },
      initial_cursor = { 1, 0 },
      par = 28,
      hints = {
        'Capture groups in Vim use `\\(` and `\\)`. The backreference `\\1` inserts the match.',
        'The pattern `var \\(\\w\\+\\)` captures the variable name after `var `.',
        'Optimal: `:%s/var \\(\\w\\+\\)/const \\1/g<CR>` (28 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'const express = require("express");',
          'const router = express.Router();',
          'const db = require("./database");',
          'const auth = require("./middleware/auth");',
          '',
          'router.get("/users", auth, function(req, res) {',
          '  const users = db.query("SELECT * FROM users");',
          '  res.json(users);',
          '});',
        } },
      },
      filetype = 'javascript',
    },
    {
      instruction = 'Combine `:g` with `:s` to change only lines containing `level` — '
        .. 'replace `"info"` with `"debug"` on those lines only. '
        .. 'Use `:g/level/s/"info"/"debug"/g`.',
      initial_content = {
        'config.name = "app"',
        'config.level = "info"',
        'config.format = "info: %s"',
        'config.backup_level = "info"',
        'config.output = "info.log"',
        'config.fallback_level = "info"',
      },
      initial_cursor = { 1, 0 },
      par = 28,
      hints = {
        '`:g/pattern/s/old/new/g` first matches lines, then substitutes only on those lines.',
        'Type `:g/level/s/"info"/"debug"/g<CR>` to target only level-related lines.',
        'Optimal: `:g/level/s/"info"/"debug"/g<CR>` (28 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'config.name = "app"',
          'config.level = "debug"',
          'config.format = "info: %s"',
          'config.backup_level = "debug"',
          'config.output = "info.log"',
          'config.fallback_level = "debug"',
        } },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Perform a multi-step refactor. First use `:%s/HttpClient/ApiClient/g` to '
        .. 'rename the class. Then use `:g/\\/\\//d` to remove all single-line comments '
        .. '(lines containing `//`). Two separate commands.',
      initial_content = {
        '// HttpClient module',
        'class HttpClient {',
        '  // Create a new instance',
        '  constructor(baseUrl) {',
        '    this.baseUrl = baseUrl;',
        '    this.client = new HttpClient.adapter();',
        '  }',
        '',
        '  // Send a GET request',
        '  async get(path) {',
        '    return this.client.fetch(this.baseUrl + path);',
        '  }',
        '}',
        '// Export for use in other modules',
        'module.exports = HttpClient;',
      },
      initial_cursor = { 1, 0 },
      par = 37,
      hints = {
        'Break this into two commands: first rename, then delete comments.',
        'Run `:%s/HttpClient/ApiClient/g<CR>` first, then `:g/\\/\\//d<CR>` to remove comments.',
        'Optimal: `:%s/HttpClient/ApiClient/g<CR>:g/\\/\\//d<CR>` (37 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'class ApiClient {',
          '  constructor(baseUrl) {',
          '    this.baseUrl = baseUrl;',
          '    this.client = new ApiClient.adapter();',
          '  }',
          '',
          '  async get(path) {',
          '    return this.client.fetch(this.baseUrl + path);',
          '  }',
          '}',
          'module.exports = ApiClient;',
        } },
      },
      filetype = 'javascript',
    },
  },

  keys_introduced = { ':vimgrep', ':copen', ':cdo', ':cnext', ':cprev' },
  xp_base = 150,

  summary = {
    text = 'Congratulations on completing the Blue Belt! You now command the full spectrum of '
      .. 'search and replace in Vim: from basic `/` searches through regex with capture groups, '
      .. 'the global command, and multi-file refactoring with `:vimgrep` and `:cdo`. These '
      .. 'skills combine to make you dangerous — able to reshape an entire codebase with a few '
      .. 'precise commands. The Purple Belt awaits, where you will master marks, registers, '
      .. 'and macros to automate even more complex tasks.',
    key_takeaways = {
      '`:vimgrep /pattern/ files` populates the quickfix list for multi-file search',
      '`:cdo s/old/new/g` applies a substitution to every quickfix match',
      'Combine regex, `:g`, capture groups, and `:cdo` for surgical codebase refactors',
    },
    next_lesson = '6.1',
  },
}
