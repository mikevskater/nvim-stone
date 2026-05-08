-- stone/data/belts/brown/lesson_08.lua
-- Lesson 8.8: Chaining Ex Commands — :g/TODO/d :g/^$/d :g/pattern/normal @a :g/pat/m$

return {
  id = '8.8',
  belt = 8,
  lesson = 8,
  title = 'Chaining Ex Commands',
  belt_name = 'brown',
  estimated_minutes = 9,
  concepts = { 'global-normal', 'global-move', 'global-substitute', 'global-chain' },

  intro = {
    text = 'The global command becomes truly powerful when combined with Ex commands beyond `:d`. '
      .. '`:g/pattern/normal @a` runs a macro on matching lines only. `:g/pattern/m$` moves '
      .. 'matching lines to the end of the file. `:g/pattern/s/old/new/` runs a substitution '
      .. 'only on matching lines. `:g/pattern/normal A;` appends a semicolon to matching lines. '
      .. 'You can even chain global with move to reorder sections of a file.',
    key_takeaways = {
      '`:g/pattern/normal {keys}` runs normal-mode keys on matching lines',
      '`:g/pattern/m$` moves matching lines to end of file',
      '`:g/pattern/m0` moves matching lines to beginning of file',
      '`:g/pattern/s/old/new/` substitutes only on lines matching pattern',
      '`:g/pattern/t$` copies (not moves) matching lines to end of file',
    },
    demo = {
      description = 'Watch the global command move TODO lines to the end of the file.',
      keystrokes = { ':', 'g', '/', 'T', 'O', 'D', 'O', '/', 'm', '$', '<CR>' },
      initial_content = {
        'init()',
        '-- TODO: add validation',
        'process()',
        '-- TODO: handle errors',
        'cleanup()',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'Use `:g/TODO/normal I// ` to comment out every TODO line by prepending `// `. '
        .. 'Leave non-TODO lines unchanged.',
      initial_content = {
        'function setup() {',
        '  TODO: validate config',
        '  loadPlugins()',
        '  TODO: check permissions',
        '  initDatabase()',
        '  TODO: set up logging',
        '}',
      },
      initial_cursor = { 1, 0 },
      par = 22,
      hints = {
        'Use `:g/TODO/normal I// ` to prepend `// ` to every line containing "TODO".',
        'The `normal I// ` part enters insert mode at the beginning and types `// `.',
        'Type the full command and press Enter.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'function setup() {',
          '  // TODO: validate config',
          '  loadPlugins()',
          '  // TODO: check permissions',
          '  initDatabase()',
          '  // TODO: set up logging',
          '}',
        } },
      },
      expected_keystrokes = {
        {'shift', ';'},
        {'g'},
        {'/'},
        {'shift', 't'}, {'shift', 'o'}, {'shift', 'd'}, {'shift', 'o'},
        {'/'},
        {'n'}, {'o'}, {'r'}, {'m'}, {'a'}, {'l'},
        {'space'},
        {'shift', 'i'},
        {'/'}, {'/'},
        {'space'},
        {'enter'},
      },
      filetype = 'javascript',
    },
    {
      instruction = 'Use `:g/DEPRECATED/m$` to move all lines containing "DEPRECATED" to '
        .. 'the end of the file, keeping the active functions at the top.',
      initial_content = {
        'function fetchData() { return api.get("/data") }',
        'function oldFetch() { } // DEPRECATED',
        'function saveData(d) { return api.post("/data", d) }',
        'function legacySave(d) { } // DEPRECATED',
        'function validate(x) { return x != null }',
      },
      initial_cursor = { 1, 0 },
      par = 18,
      hints = {
        'Type `:g/DEPRECATED/m$` and press Enter.',
        '`m$` moves matching lines to the last line of the file.',
        'The DEPRECATED lines end up at the bottom in their original relative order.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'function fetchData() { return api.get("/data") }',
          'function saveData(d) { return api.post("/data", d) }',
          'function validate(x) { return x != null }',
          'function oldFetch() { } // DEPRECATED',
          'function legacySave(d) { } // DEPRECATED',
        } },
      },
      expected_keystrokes = {
        {'shift', ';'},
        {'g'},
        {'/'},
        {'shift', 'd'}, {'shift', 'e'}, {'shift', 'p'}, {'shift', 'r'}, {'shift', 'e'},
        {'shift', 'c'}, {'shift', 'a'}, {'shift', 't'}, {'shift', 'e'}, {'shift', 'd'},
        {'/'},
        {'m'},
        {'shift', '4'},
        {'enter'},
      },
      filetype = 'javascript',
    },
    {
      instruction = 'Use `:g/^import/s/require/import/` to change `require` to `import` — but '
        .. 'only on lines that start with `import`. The non-import lines should stay unchanged.',
      initial_content = {
        'import fs = require("fs")',
        'import path = require("path")',
        'const config = require("./config")',
        'import http = require("http")',
        'const utils = require("./utils")',
      },
      initial_cursor = { 1, 0 },
      par = 29,
      hints = {
        'The pattern `^import` matches lines starting with "import".',
        'Type `:g/^import/s/require/import/` and press Enter.',
        'Only lines starting with `import` get the substitution.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'import fs = import("fs")',
          'import path = import("path")',
          'const config = require("./config")',
          'import http = import("http")',
          'const utils = require("./utils")',
        } },
      },
      expected_keystrokes = {
        {'shift', ';'},
        {'g'},
        {'/'},
        {'shift', '6'},
        {'i'}, {'m'}, {'p'}, {'o'}, {'r'}, {'t'},
        {'/'},
        {'s'},
        {'/'},
        {'r'}, {'e'}, {'q'}, {'u'}, {'i'}, {'r'}, {'e'},
        {'/'},
        {'i'}, {'m'}, {'p'}, {'o'}, {'r'}, {'t'},
        {'/'},
        {'enter'},
      },
      filetype = 'javascript',
    },
    {
      instruction = 'Use `:g/^#/normal A  ` to append two spaces to every comment line (lines '
        .. 'starting with `#`). This is needed for Markdown line-break formatting.',
      initial_content = {
        '# Introduction',
        'Welcome to the guide.',
        '# Getting Started',
        'Install the dependencies.',
        '# Configuration',
        'Edit the config file.',
      },
      initial_cursor = { 1, 0 },
      par = 17,
      hints = {
        'Lines starting with `#` are the headings.',
        'Type `:g/^#/normal A  ` (with two trailing spaces) and press Enter.',
        'Each heading line gets two spaces appended.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '# Introduction  ',
          'Welcome to the guide.',
          '# Getting Started  ',
          'Install the dependencies.',
          '# Configuration  ',
          'Edit the config file.',
        } },
      },
      expected_keystrokes = {
        {'shift', ';'},
        {'g'},
        {'/'},
        {'shift', '6'},
        {'shift', '3'},
        {'/'},
        {'n'}, {'o'}, {'r'}, {'m'}, {'a'}, {'l'},
        {'space'},
        {'shift', 'a'},
        {'space'}, {'space'},
        {'enter'},
      },
      filetype = 'markdown',
    },
  },

  keys_introduced = { ':g/pat/normal', ':g/pat/m$', ':g/pat/s/old/new/', ':g/pat/t$' },
  xp_base = 140,

  summary = {
    text = 'Chaining the global command with other Ex commands unlocks file-level transformations. '
      .. '`:g/pattern/normal {keys}` targets a macro at matching lines. `:g/pattern/m$` reorders '
      .. 'a file by moving matches to the end. `:g/pattern/s/old/new/` scopes substitutions to '
      .. 'relevant lines. These combinations let you express complex edits as single commands.',
    key_takeaways = {
      '`:g/pattern/normal {keys}` applies normal-mode commands to matching lines',
      '`:g/pattern/m$` moves matching lines to end of file',
      '`:g/pattern/s/old/new/` substitutes only on lines matching the global pattern',
      'Chain these to perform complex multi-step transformations in one command',
    },
    next_lesson = '8.9',
  },
}
