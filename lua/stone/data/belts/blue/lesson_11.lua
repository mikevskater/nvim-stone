-- stone/data/belts/blue/lesson_11.lua
-- Lesson 5.11: Search History & Repeat — / Up :s repeat & g&

return {
  id = '5.11',
  belt = 5,
  lesson = 11,
  title = 'Search History & Repeat',
  belt_name = 'blue',
  estimated_minutes = 5,
  concepts = { 'search-history', 'substitute-repeat', 'ampersand-repeat', 'global-ampersand' },

  intro = {
    text = 'Vim remembers your search and substitution history. After pressing `/`, you can press '
      .. '`Up` to cycle through previous searches. For substitutions, the `&` command repeats the '
      .. 'last `:s` on the current line, while `g&` applies the last substitution to the entire '
      .. 'file. The `:s` command without arguments also repeats the previous substitution on the '
      .. 'current line. These repeat shortcuts save you from retyping complex patterns and let '
      .. 'you apply changes incrementally — test on one line, then roll out everywhere.',
    key_takeaways = {
      'Press `/` then `Up`/`Down` to browse through previous search patterns',
      '`&` repeats the last `:s` substitution on the current line',
      '`g&` applies the last substitution to every line in the file',
      '`:s` with no arguments repeats the previous substitution on the current line',
    },
    demo = {
      description = 'Watch `:s/old/new/` change one line, then `g&` applies it everywhere.',
      keystrokes = { ':', 's', '/', 'f', 'o', 'o', '/', 'b', 'a', 'r', '/', '<CR>', 'g', '&' },
      initial_content = {
        'local foo = require("foo")',
        'foo.setup()',
        'foo.start()',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'Run `:s/width/height/` on line 1 to replace `width` with `height`. '
        .. 'Then move to line 3 and press `&` to repeat the same substitution on that line.',
      initial_content = {
        'local width = get_dimension("width")',
        'local depth = get_dimension("depth")',
        'local width = get_dimension("width")',
        'print(width, depth)',
      },
      initial_cursor = { 1, 0 },
      par = 20,
      hints = {
        'First type `:s/width/height/<CR>` to change line 1, then navigate to line 3.',
        'After moving to line 3 with `2j`, press `&` to repeat the last substitution.',
        'Optimal: `:s/width/height/<CR>2j&` (20 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local height = get_dimension("width")',
          'local depth = get_dimension("depth")',
          'local height = get_dimension("width")',
          'print(width, depth)',
        } },
      },
      expected_keystrokes = {
        {'shift',';'},
        {'s'},
        {'/'},
        {'w'}, {'i'}, {'d'}, {'t'}, {'h'},
        {'/'},
        {'h'}, {'e'}, {'i'}, {'g'}, {'h'}, {'t'},
        {'/'},
        {'enter'},
        {'2'}, {'j'},
        {'shift','7'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Run `:s/error/warning/g` on line 1 to replace all occurrences of `error` '
        .. 'with `warning`. Then use `g&` to apply the same substitution to every line in the file.',
      initial_content = {
        'log_error("connection error detected")',
        'log_error("timeout error on socket")',
        'log_error("authentication error for user")',
        'handle_error(last_error)',
      },
      initial_cursor = { 1, 0 },
      par = 21,
      hints = {
        'Start with `:s/error/warning/g<CR>` to fix line 1, replacing all occurrences.',
        'Then type `g&` to apply the same substitution globally across the entire file.',
        'Optimal: `:s/error/warning/g<CR>g&` (21 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'log_warning("connection warning detected")',
          'log_warning("timeout warning on socket")',
          'log_warning("authentication warning for user")',
          'handle_warning(last_warning)',
        } },
      },
      expected_keystrokes = {
        {'shift',';'},
        {'s'},
        {'/'},
        {'e'}, {'r'}, {'r'}, {'o'}, {'r'},
        {'/'},
        {'w'}, {'a'}, {'r'}, {'n'}, {'i'}, {'n'}, {'g'},
        {'/'},
        {'g'},
        {'enter'},
        {'g'},
        {'shift','7'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Use `:s/px/rem/` on line 2 to change `px` to `rem`. Then move to line 4 '
        .. 'and press `&` to repeat. Finally move to line 6 and press `&` again. Only change '
        .. 'the first occurrence on each line.',
      initial_content = {
        '.header {',
        '  font-size: 16px;',
        '  color: #333;',
        '  margin: 8px;',
        '  background: white;',
        '  padding: 12px;',
        '}',
      },
      initial_cursor = { 2, 0 },
      par = 17,
      hints = {
        'Run `:s/px/rem/<CR>` on line 2, then jump to line 4 and press `&`.',
        'After fixing line 4, jump to line 6 and press `&` one more time.',
        'Optimal: `:s/px/rem/<CR>2j&2j&` (17 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '.header {',
          '  font-size: 16rem;',
          '  color: #333;',
          '  margin: 8rem;',
          '  background: white;',
          '  padding: 12rem;',
          '}',
        } },
      },
      expected_keystrokes = {
        {'shift',';'},
        {'s'},
        {'/'},
        {'p'}, {'x'},
        {'/'},
        {'r'}, {'e'}, {'m'},
        {'/'},
        {'enter'},
        {'2'}, {'j'},
        {'shift','7'},
        {'2'}, {'j'},
        {'shift','7'},
      },
      filetype = 'css',
    },
    {
      instruction = 'Use `:%s/self\\./this./g` to replace all `self.` with `this.` throughout '
        .. 'the file. The `%` range means "all lines" — this is like running `:s` then `g&` '
        .. 'in one step.',
      initial_content = {
        'class Logger:',
        '    def __init__(self, name):',
        '        self.name = name',
        '        self.level = "info"',
        '',
        '    def log(self, msg):',
        '        print(f"[{self.level}] {self.name}: {msg}")',
      },
      initial_cursor = { 1, 0 },
      par = 19,
      hints = {
        'The `%` before `s` means apply to all lines, so you do not need `g&` afterward.',
        'Type `:%s/self\\./this./g<CR>` to replace every `self.` in the file.',
        'Optimal: `:%s/self\\./this./g<CR>` (19 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'class Logger:',
          '    def __init__(self, name):',
          '        this.name = name',
          '        this.level = "info"',
          '',
          '    def log(self, msg):',
          '        print(f"[{this.level}] {this.name}: {msg}")',
        } },
      },
      expected_keystrokes = {
        {'shift',';'},
        {'shift','5'},
        {'s'},
        {'/'},
        {'s'}, {'e'}, {'l'}, {'f'},
        {'\\'},
        {'.'},
        {'/'},
        {'t'}, {'h'}, {'i'}, {'s'},
        {'.'},
        {'/'},
        {'g'},
        {'enter'},
      },
      filetype = 'python',
    },
  },

  keys_introduced = { '/ Up', '&', 'g&', ':s repeat' },
  xp_base = 100,

  summary = {
    text = 'Vim\'s substitution repeat commands let you work incrementally. Test a substitution on '
      .. 'one line with `:s`, verify it looks right, then roll it out with `&` on specific lines '
      .. 'or `g&` for the whole file. The search history (`/` then `Up`) lets you recall and '
      .. 'reuse complex patterns without retyping them. These small shortcuts compound into '
      .. 'massive time savings during real editing sessions.',
    key_takeaways = {
      '`&` repeats the last `:s` substitution on the current line',
      '`g&` applies the last substitution across every line in the file',
      '`:%s/old/new/g` is the one-step equivalent of `:s` followed by `g&`',
    },
    next_lesson = '5.12',
  },
}
