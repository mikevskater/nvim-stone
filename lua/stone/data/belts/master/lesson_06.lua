-- stone/data/belts/master/lesson_06.lua
-- Lesson 12.6: Project Navigation Patterns

return {
  id = '12.6',
  belt = 12,
  lesson = 6,
  title = 'Project Navigation Patterns',
  belt_name = 'master',
  estimated_minutes = 12,
  concepts = { 'vimgrep', 'quickfix-list', 'cnext-cprev', 'copen', 'grep-command', 'arglist' },

  intro = {
    text = 'Navigating large projects in Vim revolves around the quickfix list — a central list of '
      .. 'locations that commands like `:vimgrep`, `:grep`, and `:make` populate. Once populated, '
      .. 'you jump through results with `:cnext` and `:cprev`, or open the full list with `:copen`. '
      .. 'The argument list (`:args`) lets you batch-process multiple files. Together, these tools '
      .. 'form a powerful project-wide search-and-navigate pipeline.',
    key_takeaways = {
      '`:vimgrep /pattern/ files` searches files and populates the quickfix list',
      '`:cnext` (`:cn`) and `:cprev` (`:cp`) jump to next/previous quickfix entry',
      '`:copen` opens the quickfix window to see all results at once',
      '`:grep pattern files` uses an external grep and populates quickfix',
      '`:args **/*.lua` sets the argument list; `:argdo` runs a command on each file',
    },
    demo = {
      description = 'Watch a vimgrep search populate the quickfix list, then navigate through results.',
      keystrokes = { ':', 'c', 'n', 'e', 'x', 't', '<CR>' },
      initial_content = {
        '-- quickfix entry 1: config.lua line 12',
        'local timeout = 30',
        '',
        '-- quickfix entry 2: server.lua line 45',
        'local timeout = 60',
        '',
        '-- quickfix entry 3: client.lua line 8',
        'local timeout = 15',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'You have a quickfix list displayed as comments. Reformat it into a proper '
        .. 'quickfix-style output. Transform each line from the `// FILE: message` format into '
        .. '`file:line: message` format used by compiler/grep output.',
      initial_content = {
        '// src/auth.ts:23: TODO implement token refresh',
        '// src/auth.ts:45: TODO add rate limiting',
        '// src/db.ts:12: TODO add connection pooling',
        '// src/api.ts:78: TODO validate input schema',
      },
      initial_cursor = { 1, 0 },
      par = 14,
      hints = {
        'Each line just needs the `// ` prefix removed.',
        "Use `:%s/^\\/\\/ //` to remove the comment prefix from all lines.",
        "The substitution replaces `// ` at the start of each line with nothing.",
      },
      validation = {
        {
          type = 'buffer_match',
          expected = {
            'src/auth.ts:23: TODO implement token refresh',
            'src/auth.ts:45: TODO add rate limiting',
            'src/db.ts:12: TODO add connection pooling',
            'src/api.ts:78: TODO validate input schema',
          },
        },
      },
      filetype = 'text',
    },
    {
      instruction = 'You are preparing a `:vimgrep` search across a project. Write the complete '
        .. 'vimgrep command on line 1 that would search for the pattern `require` in all Lua files '
        .. 'recursively. Replace the TODO comment with the correct command.',
      initial_content = {
        '-- TODO: write the vimgrep command here',
        '',
        '-- Expected format:',
        '-- :vimgrep /pattern/ path/glob',
        '',
        '-- After running, use:',
        '-- :cnext    - jump to next result',
        '-- :cprev    - jump to previous result',
        '-- :copen    - open quickfix window',
      },
      initial_cursor = { 1, 0 },
      par = 36,
      hints = {
        'The command format is `:vimgrep /pattern/ fileglob`.',
        'To search recursively in Lua files, use `**/*.lua` as the glob.',
        'Replace line 1 with: `:vimgrep /require/ **/*.lua`.',
      },
      validation = {
        {
          type = 'buffer_match',
          expected = {
            ':vimgrep /require/ **/*.lua',
            '',
            '-- Expected format:',
            '-- :vimgrep /pattern/ path/glob',
            '',
            '-- After running, use:',
            '-- :cnext    - jump to next result',
            '-- :cprev    - jump to previous result',
            '-- :copen    - open quickfix window',
          },
        },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Build a batch rename command using the argument list. You have a list of `old_name` '
        .. 'to `new_name` mappings. Write an `:argdo` command on line 1 that would perform a '
        .. 'substitution on each file. Replace the placeholder with a command that renames '
        .. '`HttpClient` to `ApiClient` across all argument files.',
      initial_content = {
        '-- TODO: write the argdo substitution command',
        '',
        '-- Files in arglist (:args):',
        '--   src/http_client.lua',
        '--   src/api/handler.lua',
        '--   src/api/middleware.lua',
        '--   tests/http_client_spec.lua',
        '',
        '-- The command should:',
        '-- 1. Substitute HttpClient -> ApiClient in each file',
        '-- 2. Use the "e" flag to ignore files with no matches',
      },
      initial_cursor = { 1, 0 },
      par = 42,
      hints = {
        'The `:argdo` command runs an Ex command on every file in the argument list.',
        'Combine with `%s` to do a project-wide substitution.',
        'Replace line 1 with: `:argdo %s/HttpClient/ApiClient/ge`.',
      },
      validation = {
        {
          type = 'buffer_match',
          expected = {
            ':argdo %s/HttpClient/ApiClient/ge',
            '',
            '-- Files in arglist (:args):',
            '--   src/http_client.lua',
            '--   src/api/handler.lua',
            '--   src/api/middleware.lua',
            '--   tests/http_client_spec.lua',
            '',
            '-- The command should:',
            '-- 1. Substitute HttpClient -> ApiClient in each file',
            '-- 2. Use the "e" flag to ignore files with no matches',
          },
        },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Create a quickfix-compatible error list from these compiler warnings. Each '
        .. 'warning comment needs to be reformatted from the verbose format into the standard '
        .. '`filename:line:col: message` format that Vim can parse with `:cgetbuffer`.',
      initial_content = {
        'Warning in file "router.go", line 42, column 5: unused variable "ctx"',
        'Warning in file "handler.go", line 18, column 12: shadow of built-in "len"',
        'Warning in file "middleware.go", line 91, column 3: unreachable code',
      },
      initial_cursor = { 1, 0 },
      par = 35,
      hints = {
        'The target format is `file:line:col: message` — a standard errorformat pattern.',
        'Use a substitution to restructure each line: capture file, line, column, and message.',
        'Try: `:%s/Warning in file "\\(.*\\)", line \\(\\d\\+\\), column \\(\\d\\+\\): \\(.*\\)/\\1:\\2:\\3: \\4/`.',
      },
      validation = {
        {
          type = 'buffer_match',
          expected = {
            'router.go:42:5: unused variable "ctx"',
            'handler.go:18:12: shadow of built-in "len"',
            'middleware.go:91:3: unreachable code',
          },
        },
      },
      filetype = 'text',
    },
  },

  keys_introduced = { ':vimgrep', ':cnext', ':cprev', ':copen', ':grep', ':args', ':argdo' },
  xp_base = 150,

  summary = {
    text = 'Project navigation in Vim centers on the quickfix list. Commands like `:vimgrep` and '
      .. '`:grep` populate it with search results; `:cnext` and `:cprev` let you step through '
      .. 'matches across files; `:copen` gives you an overview. For project-wide refactoring, '
      .. '`:args` defines a set of files and `:argdo` runs a command on each one. These patterns '
      .. 'turn Vim into a powerful project-wide search and refactoring tool.',
    key_takeaways = {
      '`:vimgrep /pattern/ **/*.ext` searches files and fills the quickfix list',
      '`:cnext` and `:cprev` navigate quickfix entries; `:copen` shows the full list',
      '`:args **/*.lua | argdo %s/old/new/ge` performs project-wide substitutions',
      'Standard `file:line:col: message` format is parsed by `:cgetbuffer` and `:cfile`',
    },
    next_lesson = '12.7',
  },
}
