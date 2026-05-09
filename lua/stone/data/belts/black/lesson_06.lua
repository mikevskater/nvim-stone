-- stone/data/belts/black/lesson_06.lua
-- Lesson 10.6: Folds: Creating & Managing — zf{motion} zd zD zE

return {
  id = '10.6',
  belt = 10,
  lesson = 6,
  title = 'Folds: Creating & Managing',
  belt_name = 'black',
  estimated_minutes = 9,
  concepts = { 'manual-folds', 'fold-create', 'fold-delete', 'fold-methods' },

  intro = {
    text = 'Folds let you collapse sections of code so you can focus on the structure that matters. '
      .. 'In manual fold mode (`:set foldmethod=manual`), you create folds yourself with `zf{motion}` '
      .. 'or by selecting lines in visual mode and pressing `zf`. For example, `zf}` folds from the '
      .. 'cursor to the next `}`, and `zfap` folds around the current paragraph. To remove folds: '
      .. '`zd` deletes the fold under the cursor (not the text — just the fold marker), `zD` '
      .. 'recursively deletes nested folds, and `zE` eliminates all folds in the window.',
    key_takeaways = {
      '`zf{motion}` creates a fold over the specified range',
      'Visual select + `zf` folds the selected lines',
      '`zd` deletes the fold under the cursor (text stays)',
      '`zD` deletes folds recursively (nested folds too)',
      '`zE` eliminates all folds in the current window',
    },
    demo = {
      description = 'Watch a fold get created over a function body.',
      keystrokes = { 'z', 'f', '}' },
      initial_content = {
        'def calculate(x, y):',
        '    total = x + y',
        '    adjusted = total * 1.1',
        '    return round(adjusted, 2)',
        '',
        'def report(value):',
        '    print(f"Result: {value}")',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'The imports section at the top is cluttering the view. Select lines 1-4 '
        .. 'in visual line mode and create a fold with `zf`. First set fold method to manual '
        .. 'with `:set foldmethod=manual`, then use `Vjjjzf` to fold the imports. '
        .. 'After creating the fold, add a comment on line 6 (after the blank line) '
        .. 'that says `# Main logic below`.',
      initial_content = {
        'import os',
        'import sys',
        'import json',
        'import logging',
        '',
        'def main():',
        '    config = json.load(open("config.json"))',
        '    logging.info("Started")',
        '    process(config)',
      },
      initial_cursor = { 1, 0 },
      par = 28,
      hints = {
        'First `:set foldmethod=manual<CR>`, then `Vjjjzf` to fold lines 1-4.',
        'After folding, navigate to line 6 and use `O` to open a line above.',
        'Type `# Main logic below` on the new line.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'import os',
          'import sys',
          'import json',
          'import logging',
          '',
          '# Main logic below',
          'def main():',
          '    config = json.load(open("config.json"))',
          '    logging.info("Started")',
          '    process(config)',
        } },
      },
      expected_keystrokes = {
        {'shift', ';'},
        {'s'}, {'e'}, {'t'}, {'space'},
        {'f'}, {'o'}, {'l'}, {'d'}, {'m'}, {'e'}, {'t'}, {'h'}, {'o'}, {'d'},
        {'='},
        {'m'}, {'a'}, {'n'}, {'u'}, {'a'}, {'l'},
        {'enter'},
        {'shift', 'v'},
        {'j'}, {'j'}, {'j'},
        {'z'}, {'f'},
        {'j'}, {'j'},
        {'shift', 'o'},
        {'shift', '3'},
        {'space'},
        {'shift', 'm'}, {'a'}, {'i'}, {'n'},
        {'space'},
        {'l'}, {'o'}, {'g'}, {'i'}, {'c'},
        {'space'},
        {'b'}, {'e'}, {'l'}, {'o'}, {'w'},
        {'escape'},
      },
      filetype = 'python',
    },
    {
      instruction = 'This file has too many helper functions. Use `zf` with a motion to fold '
        .. 'the `helper_a` function (lines 1-4). Position on line 1 and use `zf3j` to fold '
        .. '4 lines. Then change the name of `helper_b` on line 6 to `transform`.',
      initial_content = {
        'def helper_a(x):',
        '    temp = x * 2',
        '    temp = temp + 1',
        '    return temp',
        '',
        'def helper_b(x):',
        '    return x.strip().lower()',
        '',
        'def main():',
        '    data = get_input()',
        '    result = helper_b(data)',
        '    print(result)',
      },
      initial_cursor = { 1, 0 },
      par = 18,
      hints = {
        '`zf3j` from line 1 creates a fold spanning lines 1-4 (current line + 3 down).',
        'After folding, navigate to `helper_b` on line 6.',
        'Use `w` to move to `helper_b`, then `cw` to change it to `transform`.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'def helper_a(x):',
          '    temp = x * 2',
          '    temp = temp + 1',
          '    return temp',
          '',
          'def transform(x):',
          '    return x.strip().lower()',
          '',
          'def main():',
          '    data = get_input()',
          '    result = helper_b(data)',
          '    print(result)',
        } },
      },
      expected_keystrokes = {
        {'z'}, {'f'}, {'3'}, {'j'},
        {'j'}, {'j'},
        {'w'},
        {'c'}, {'w'},
        {'t'}, {'r'}, {'a'}, {'n'}, {'s'}, {'f'}, {'o'}, {'r'}, {'m'},
        {'escape'},
      },
      filetype = 'python',
    },
    {
      instruction = 'Clean up this configuration file by removing redundant comment blocks. '
        .. 'Delete lines 1-3 (the old header comment) using `:1,3d`, then delete the mid-file '
        .. 'comment block (which shifted to lines 2-4 after the first deletion) using `:2,4d`.',
      initial_content = {
        '# Old configuration header',
        '# Version: 1.0',
        '# Deprecated: use YAML instead',
        'host = "localhost"',
        '# Section separator',
        '# TODO: remove this block',
        '# End separator',
        'port = 8080',
        'debug = true',
      },
      initial_cursor = { 1, 0 },
      par = 14,
      hints = {
        'Use `:1,3d` to delete the first three comment lines.',
        'After deletion, the file shifts up. The mid-file comments are now lines 2-4.',
        'Use `:2,4d` to remove them. Final result: three config lines.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'host = "localhost"',
          'port = 8080',
          'debug = true',
        } },
      },
      expected_keystrokes = {
        {'shift', ';'},
        {'1'}, {','}, {'3'}, {'d'},
        {'enter'},
        {'shift', ';'},
        {'2'}, {','}, {'4'}, {'d'},
        {'enter'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Practice combining fold creation with editing. Add a `-- SECTION: utils` '
        .. 'comment above the utility functions. Insert a new line above line 8 with the comment.',
      initial_content = {
        'local M = {}',
        '',
        '-- Core API',
        'function M.setup(opts)',
        '    M.config = opts or {}',
        'end',
        '',
        'function M.clamp(val, lo, hi)',
        '    return math.max(lo, math.min(hi, val))',
        'end',
        '',
        'function M.lerp(a, b, t)',
        '    return a + (b - a) * t',
        'end',
        '',
        'return M',
      },
      initial_cursor = { 1, 0 },
      par = 18,
      hints = {
        'Navigate to line 8 where the utility functions start.',
        'Use `O` to open a line above line 8 and type `-- SECTION: utils`.',
        'You can jump to line 8 with `:8<CR>` then `O` to insert above.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local M = {}',
          '',
          '-- Core API',
          'function M.setup(opts)',
          '    M.config = opts or {}',
          'end',
          '',
          '-- SECTION: utils',
          'function M.clamp(val, lo, hi)',
          '    return math.max(lo, math.min(hi, val))',
          'end',
          '',
          'function M.lerp(a, b, t)',
          '    return a + (b - a) * t',
          'end',
          '',
          'return M',
        } },
      },
      expected_keystrokes = {
        {'shift', ';'},
        {'8'},
        {'enter'},
        {'shift', 'o'},
        {'-'}, {'-'},
        {'space'},
        {'shift', 's'}, {'shift', 'e'}, {'shift', 'c'}, {'shift', 't'}, {'shift', 'i'}, {'shift', 'o'}, {'shift', 'n'},
        {'shift', ';'},
        {'space'},
        {'u'}, {'t'}, {'i'}, {'l'}, {'s'},
        {'escape'},
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { 'zf', 'zd', 'zD', 'zE' },
  xp_base = 130,

  summary = {
    text = 'Manual folds give you precise control over which code sections are collapsed. '
      .. 'Create folds with `zf{motion}` or visual selection + `zf`. Remove them with `zd` '
      .. '(single fold), `zD` (recursive), or `zE` (all folds). Remember that deleting a fold '
      .. 'only removes the fold marker — your code is untouched. Manual folds are ideal for '
      .. 'temporarily hiding sections while you focus on a specific area.',
    key_takeaways = {
      '`zf{motion}` or visual + `zf` creates a fold',
      '`zd` deletes the fold under cursor, `zD` deletes recursively',
      '`zE` removes all folds in the window',
      'Folds collapse display only — the text is never modified',
    },
    next_lesson = '10.7',
  },
}
