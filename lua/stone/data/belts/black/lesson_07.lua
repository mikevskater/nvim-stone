-- stone/data/belts/black/lesson_07.lua
-- Lesson 10.7: Folds: Navigation & Modes — zo zc za zR zM zj zk fold methods

return {
  id = '10.7',
  belt = 10,
  lesson = 7,
  title = 'Folds: Navigation & Modes',
  belt_name = 'black',
  estimated_minutes = 9,
  concepts = { 'fold-open-close', 'fold-toggle', 'fold-all', 'fold-navigation', 'fold-methods' },

  intro = {
    text = 'Once folds exist, you need efficient ways to open, close, and navigate them. '
      .. '`zo` opens the fold under the cursor (one level), `zc` closes it, and `za` toggles. '
      .. 'For bulk operations: `zR` opens ALL folds in the buffer (Reduce folding), and `zM` '
      .. 'closes ALL folds (More folding). To navigate between folds: `zj` moves down to the '
      .. 'start of the next fold, and `zk` moves up to the end of the previous fold. '
      .. 'Beyond manual folds, Vim supports several fold methods: `indent` (folds by indentation '
      .. 'level), `syntax` (language-aware folding), `marker` (uses `{{{` / `}}}` comments), '
      .. 'and `expr` (custom fold expressions). Set the method with `:set foldmethod=indent`.',
    key_takeaways = {
      '`zo` opens a fold, `zc` closes it, `za` toggles',
      '`zO` / `zC` open/close recursively (all nested levels)',
      '`zR` opens all folds, `zM` closes all folds',
      '`zj` jumps to next fold start, `zk` jumps to previous fold end',
      'Fold methods: manual, indent, syntax, marker, expr, diff',
    },
    demo = {
      description = 'Watch folds being opened and closed in a multi-function file.',
      keystrokes = { 'z', 'M' },
      initial_content = {
        'function setup()',
        '    load_plugins()',
        '    set_options()',
        'end',
        '',
        'function keymaps()',
        '    map("n", "<leader>f", find)',
        '    map("n", "<leader>g", grep)',
        'end',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'This Lua module uses marker-style fold comments. The fold markers are '
        .. 'cluttering the code. Remove all four fold marker comments (lines 2, 5, 8, 11) '
        .. 'to clean up the file. Delete line 2 first with `:2d`, then adjust for line shifts.',
      initial_content = {
        'local Config = {}',
        '-- {{{  Defaults',
        'Config.width = 80',
        'Config.height = 24',
        '-- }}}',
        'Config.theme = "dark"',
        'Config.font_size = 14',
        '-- {{{  Advanced',
        'Config.cache_ttl = 300',
        'Config.max_retries = 3',
        '-- }}}',
        'return Config',
      },
      initial_cursor = { 1, 0 },
      par = 16,
      hints = {
        'Delete the fold marker lines one at a time, adjusting line numbers as lines shift.',
        'After `:2d`, the `-- }}}` moves to line 4. After `:4d`, `-- {{{  Advanced` is at line 6.',
        'Sequence: `:2d`, `:4d`, `:6d`, `:8d` — or use `:g/{{{\\|}}}/ d` to delete all at once.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local Config = {}',
          'Config.width = 80',
          'Config.height = 24',
          'Config.theme = "dark"',
          'Config.font_size = 14',
          'Config.cache_ttl = 300',
          'Config.max_retries = 3',
          'return Config',
        } },
      },
      expected_keystrokes = {
        {'shift', ';'}, {'2'}, {'d'}, {'enter'},
        {'shift', ';'}, {'4'}, {'d'}, {'enter'},
        {'shift', ';'}, {'6'}, {'d'}, {'enter'},
        {'shift', ';'}, {'8'}, {'d'}, {'enter'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Reorganize this JavaScript file by moving the `CONSTANTS` section '
        .. '(lines 7-9) to the top of the file, just after line 1. Cut those three lines '
        .. 'with `:7,9d` then paste after line 1 with `:1put`.',
      initial_content = {
        '"use strict";',
        '',
        'function connect(host, port) {',
        '    return new Socket(host, port);',
        '}',
        '',
        'const MAX_RETRIES = 3;',
        'const TIMEOUT = 5000;',
        'const BASE_URL = "https://api.example.com";',
        '',
        'function retry(fn, attempts) {',
        '    for (let i = 0; i < attempts; i++) {',
        '        try { return fn(); } catch (e) {}',
        '    }',
        '}',
      },
      initial_cursor = { 1, 0 },
      par = 14,
      hints = {
        'First cut the constants: `:7,9d` removes them and stores in the default register.',
        'Then paste after line 1: `:1put` places the cut text below line 1.',
        'The constants now appear at lines 2-4, right after `"use strict";`.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '"use strict";',
          'const MAX_RETRIES = 3;',
          'const TIMEOUT = 5000;',
          'const BASE_URL = "https://api.example.com";',
          '',
          'function connect(host, port) {',
          '    return new Socket(host, port);',
          '}',
          '',
          '',
          'function retry(fn, attempts) {',
          '    for (let i = 0; i < attempts; i++) {',
          '        try { return fn(); } catch (e) {}',
          '    }',
          '}',
        } },
      },
      expected_keystrokes = {
        {'shift', ';'},
        {'7'}, {','}, {'9'}, {'d'},
        {'enter'},
        {'shift', ';'},
        {'1'}, {'p'}, {'u'}, {'t'},
        {'enter'},
      },
      filetype = 'javascript',
    },
    {
      instruction = 'This Python file needs docstrings added. Add a one-line docstring '
        .. '`"""Calculate the weighted average."""` right after the `def weighted_avg` line. '
        .. 'Then add `"""Find the median value."""` right after the `def median` line.',
      initial_content = {
        'import statistics',
        '',
        '',
        'def weighted_avg(values, weights):',
        '    total = sum(v * w for v, w in zip(values, weights))',
        '    return total / sum(weights)',
        '',
        '',
        'def median(values):',
        '    sorted_vals = sorted(values)',
        '    n = len(sorted_vals)',
        '    mid = n // 2',
        '    if n % 2 == 0:',
        '        return (sorted_vals[mid - 1] + sorted_vals[mid]) / 2',
        '    return sorted_vals[mid]',
      },
      initial_cursor = { 4, 0 },
      par = 40,
      hints = {
        'Go to line 4 (`def weighted_avg`), press `o` to open a line below, type the docstring.',
        'Use `    """Calculate the weighted average."""` (4 spaces indent).',
        'Then navigate to `def median` (now shifted down by one line) and do the same.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'import statistics',
          '',
          '',
          'def weighted_avg(values, weights):',
          '    """Calculate the weighted average."""',
          '    total = sum(v * w for v, w in zip(values, weights))',
          '    return total / sum(weights)',
          '',
          '',
          'def median(values):',
          '    """Find the median value."""',
          '    sorted_vals = sorted(values)',
          '    n = len(sorted_vals)',
          '    mid = n // 2',
          '    if n % 2 == 0:',
          '        return (sorted_vals[mid - 1] + sorted_vals[mid]) / 2',
          '    return sorted_vals[mid]',
        } },
      },
      expected_keystrokes = {
        {'o'},
        {'shift', "'"}, {'shift', "'"}, {'shift', "'"},
        {'shift', 'c'}, {'a'}, {'l'}, {'c'}, {'u'}, {'l'}, {'a'}, {'t'}, {'e'},
        {'space'}, {'t'}, {'h'}, {'e'},
        {'space'}, {'w'}, {'e'}, {'i'}, {'g'}, {'h'}, {'t'}, {'e'}, {'d'},
        {'space'}, {'a'}, {'v'}, {'e'}, {'r'}, {'a'}, {'g'}, {'e'},
        {'.'},
        {'shift', "'"}, {'shift', "'"}, {'shift', "'"},
        {'escape'},
        {'5'}, {'j'},
        {'o'},
        {'shift', "'"}, {'shift', "'"}, {'shift', "'"},
        {'shift', 'f'}, {'i'}, {'n'}, {'d'},
        {'space'}, {'t'}, {'h'}, {'e'},
        {'space'}, {'m'}, {'e'}, {'d'}, {'i'}, {'a'}, {'n'},
        {'space'}, {'v'}, {'a'}, {'l'}, {'u'}, {'e'},
        {'.'},
        {'shift', "'"}, {'shift', "'"}, {'shift', "'"},
        {'escape'},
      },
      filetype = 'python',
    },
    {
      instruction = 'Create a fold-method reference by filling in the descriptions. '
        .. 'Replace `???` on each line with the correct fold method description: '
        .. 'line 2 = `folds by indentation level`, line 3 = `language-aware folding`, '
        .. 'line 4 = `uses {{{ and }}} markers`.',
      initial_content = {
        '-- Vim Fold Methods Reference:',
        '-- indent : ???',
        '-- syntax : ???',
        '-- marker : ???',
        '-- manual : user-created folds with zf',
        '-- expr   : custom foldexpr function',
      },
      initial_cursor = { 2, 13 },
      par = 36,
      hints = {
        'Position on `???` in line 2 and change it. Use `cW` or `ct,` depending on context.',
        'Line 2: change `???` to `folds by indentation level`.',
        'Repeat for lines 3 and 4. Use `cW` on each `???` to replace it with the description.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- Vim Fold Methods Reference:',
          '-- indent : folds by indentation level',
          '-- syntax : language-aware folding',
          '-- marker : uses {{{ and }}} markers',
          '-- manual : user-created folds with zf',
          '-- expr   : custom foldexpr function',
        } },
      },
      expected_keystrokes = {
        {'shift', 'b'}, {'c'}, {'shift', 'w'},
        {'f'}, {'o'}, {'l'}, {'d'}, {'s'},
        {'space'}, {'b'}, {'y'},
        {'space'}, {'i'}, {'n'}, {'d'}, {'e'}, {'n'}, {'t'}, {'a'}, {'t'}, {'i'}, {'o'}, {'n'},
        {'space'}, {'l'}, {'e'}, {'v'}, {'e'}, {'l'},
        {'escape'},
        {'j'}, {'0'}, {'f'}, {'shift', '/'},
        {'shift', 'b'}, {'c'}, {'shift', 'w'},
        {'l'}, {'a'}, {'n'}, {'g'}, {'u'}, {'a'}, {'g'}, {'e'},
        {'-'},
        {'a'}, {'w'}, {'a'}, {'r'}, {'e'},
        {'space'}, {'f'}, {'o'}, {'l'}, {'d'}, {'i'}, {'n'}, {'g'},
        {'escape'},
        {'j'}, {'0'}, {'f'}, {'shift', '/'},
        {'shift', 'b'}, {'c'}, {'shift', 'w'},
        {'u'}, {'s'}, {'e'}, {'s'},
        {'space'}, {'shift', '['}, {'shift', '['}, {'shift', '['},
        {'space'}, {'a'}, {'n'}, {'d'},
        {'space'}, {'shift', ']'}, {'shift', ']'}, {'shift', ']'},
        {'space'}, {'m'}, {'a'}, {'r'}, {'k'}, {'e'}, {'r'}, {'s'},
        {'escape'},
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { 'zo', 'zc', 'za', 'zO', 'zC', 'zR', 'zM', 'zj', 'zk' },
  xp_base = 130,

  summary = {
    text = 'Fold navigation and management form a complete workflow: `zo`/`zc`/`za` for individual '
      .. 'folds, `zR`/`zM` for bulk open/close, and `zj`/`zk` for jumping between folds. '
      .. 'Choose your fold method based on the language and workflow: `indent` for Python, '
      .. '`syntax` for languages with Vim syntax files, `marker` for persistent user-defined '
      .. 'sections, and `manual` when you want full control. Folds dramatically improve '
      .. 'navigation in large files by letting you see the forest instead of the trees.',
    key_takeaways = {
      '`zo`/`zc`/`za` open, close, and toggle individual folds',
      '`zR` opens all folds, `zM` closes all folds',
      '`zj`/`zk` navigate between fold boundaries',
      'Choose fold method to match your language: indent, syntax, marker, or manual',
    },
    next_lesson = '10.8',
  },
}
