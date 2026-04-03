-- stone/data/belts/blue/lesson_08.lua
-- Lesson 5.8: Capture Groups & Back-References — \(group\) \1 \2

return {
  id = '5.8',
  belt = 5,
  lesson = 8,
  title = 'Capture Groups & Back-References',
  belt_name = 'blue',
  estimated_minutes = 6,
  concepts = { 'capture-groups', 'back-references', 'group-reordering' },

  intro = {
    text = 'Capture groups let you grab parts of a match and reuse them in the replacement. '
      .. 'In Vim\'s default magic mode, groups are written `\\(pattern\\)`. In very magic '
      .. 'mode (`\\v`), plain `(pattern)` works. Each group is numbered left to right: '
      .. '`\\1` refers to the first group, `\\2` to the second, and so on. The entire match '
      .. 'is `\\0` (or `&`). This is incredibly powerful for restructuring text — swapping '
      .. 'words, reformatting dates, rearranging function arguments, and more.',
    key_takeaways = {
      '`\\(pattern\\)` creates a capture group (or just `(pattern)` with `\\v`)',
      '`\\1`, `\\2`, etc. reference captured groups in the replacement',
      '`\\0` or `&` references the entire match',
      'Groups are numbered by their opening parenthesis, left to right',
    },
    demo = {
      description = 'Watch capture groups swap "last, first" into "first last".',
      keystrokes = { ':', '%s/', '\\v(\\w+), (\\w+)', '/', '\\2 \\1', '/', '<CR>' },
      initial_content = {
        'Johnson, Alice',
        'Smith, Bob',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'Swap "last, first" into "first last" format on all lines. '
        .. 'Run: `:%s/\\v(\\w+), (\\w+)/\\2 \\1/g`',
      initial_content = {
        'Garcia, Maria',
        'Chen, David',
        'Patel, Priya',
        'Novak, Erik',
      },
      initial_cursor = { 1, 0 },
      par = 27,
      hints = {
        'You need two capture groups: one for the last name, one for the first name.',
        'With \\v, use `(\\w+)` for each group. Swap them with `\\2 \\1` in the replacement.',
        'Full command: `:%s/\\v(\\w+), (\\w+)/\\2 \\1/g`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'Maria Garcia',
          'David Chen',
          'Priya Patel',
          'Erik Novak',
        } },
      },
      filetype = 'text',
    },
    {
      instruction = 'Convert dates from `MM/DD/YYYY` to `YYYY-MM-DD` (ISO format). '
        .. 'Run: `:%s/\\v(\\d{2})\\/(\\d{2})\\/(\\d{4})/\\3-\\1-\\2/g`',
      initial_content = {
        'created: 03/15/2024',
        'updated: 11/28/2023',
        'expires: 06/01/2025',
      },
      initial_cursor = { 1, 0 },
      par = 43,
      hints = {
        'You need three capture groups: month `(\\d{2})`, day `(\\d{2})`, year `(\\d{4})`.',
        'Rearrange them as `\\3-\\1-\\2` to get YYYY-MM-DD.',
        'Full command: `:%s/\\v(\\d{2})\\/(\\d{2})\\/(\\d{4})/\\3-\\1-\\2/g`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'created: 2024-03-15',
          'updated: 2023-11-28',
          'expires: 2025-06-01',
        } },
      },
      filetype = 'text',
    },
    {
      instruction = 'Convert Python-style imports `from module import name` into '
        .. 'Lua-style `local name = require("module")`. '
        .. 'Run: `:%s/\\vfrom (\\w+) import (\\w+)/local \\2 = require("\\1")/g`',
      initial_content = {
        'from utils import logger',
        'from config import settings',
        'from database import connection',
      },
      initial_cursor = { 1, 0 },
      par = 57,
      hints = {
        'Capture the module name and the imported name as two groups.',
        'In the replacement, reverse their order and wrap in Lua syntax.',
        'Full command: `:%s/\\vfrom (\\w+) import (\\w+)/local \\2 = require("\\1")/g`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local logger = require("utils")',
          'local settings = require("config")',
          'local connection = require("database")',
        } },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Use `&` (entire match reference) to wrap each CSS property name in a comment. '
        .. 'Replace each property name before the colon with `/* & */`. '
        .. 'Run: `:%s/\\v^(\\s+)(\\w[\\w-]+):/\\1\\/* \\2 *\\/ \\2:/g`'
        .. ' — or more simply: `:%s/\\v(\\w[\\w-]+):/\\/* \\1 *\\/ \\1:/g`',
      initial_content = {
        '  display: flex;',
        '  margin: 0 auto;',
        '  background-color: red;',
      },
      initial_cursor = { 1, 0 },
      par = 41,
      hints = {
        'You want to capture the property name and repeat it — once inside a comment, once as-is.',
        'Capture the property name with `(\\w[\\w-]+)` and use `\\1` twice in the replacement.',
        'Full command: `:%s/\\v(  )(\\w[\\w-]+):/\\1\\/* \\2 *\\/ \\2:/g`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '  /* display */ display: flex;',
          '  /* margin */ margin: 0 auto;',
          '  /* background-color */ background-color: red;',
        } },
      },
      filetype = 'css',
    },
    {
      instruction = 'Swap function arguments: change `assertEqual(expected, actual)` to '
        .. '`assertEqual(actual, expected)`. '
        .. 'Run: `:%s/\\vassertEqual\\((\\w+), (\\w+)\\)/assertEqual(\\2, \\1)/g`',
      initial_content = {
        'assertEqual(200, status_code)',
        'assertEqual(true, is_valid)',
        'assertEqual(expected_name, actual_name)',
      },
      initial_cursor = { 1, 0 },
      par = 56,
      hints = {
        'Capture both arguments with groups and swap them in the replacement.',
        'With \\v, parentheses in the pattern need escaping with \\( and \\) only for literal parens.',
        'Full command: `:%s/\\vassertEqual\\((\\w+), (\\w+)\\)/assertEqual(\\2, \\1)/g`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'assertEqual(status_code, 200)',
          'assertEqual(is_valid, true)',
          'assertEqual(actual_name, expected_name)',
        } },
      },
      filetype = 'python',
    },
  },

  keys_introduced = { '\\(group\\)', '\\1', '\\2' },
  xp_base = 120,

  summary = {
    text = 'Capture groups transform Vim\'s search and replace from simple find-replace into a '
      .. 'powerful text restructuring tool. By capturing parts of the match with `\\(\\)` (or `()` '
      .. 'with `\\v`) and referencing them with `\\1`, `\\2`, etc., you can swap words, reformat '
      .. 'dates, convert between code styles, and rearrange structured text — all in a single command.',
    key_takeaways = {
      'Use `\\v` with `(group)` for cleaner capture group syntax',
      '`\\1`, `\\2` in the replacement insert the captured text',
      'Rearrange captured groups to restructure text (swap, reorder, reformat)',
      'Combine with character classes like `\\w+` and `\\d+` for precise matching',
    },
    next_lesson = '5.9',
  },
}
