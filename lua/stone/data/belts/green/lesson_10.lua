-- stone/data/belts/green/lesson_10.lua
-- Lesson 4.10: Real Scenario — Fast Coding (Capstone)

return {
  id = '4.10',
  belt = 4,
  lesson = 10,
  title = 'Real Scenario: Fast Coding',
  belt_name = 'green',
  estimated_minutes = 8,
  concepts = { 'insert-mode-workflow', 'insert-power-tools-combined' },

  intro = {
    text = 'Time to combine everything from this belt into real coding scenarios. You\'ll write code '
      .. 'using insert mode power tools — pasting from registers, one-shot normal commands, keyword '
      .. 'completion, and expression inserts — to stay in the flow of typing as much as possible. '
      .. 'The goal is not to avoid normal mode entirely, but to minimize unnecessary mode switches '
      .. 'when insert mode already has the tools you need.',
    key_takeaways = {
      'Use `Ctrl-n`/`Ctrl-p` for identifiers already in the buffer',
      'Use `Ctrl-o` for quick normal-mode operations mid-typing',
      'Use `Ctrl-r "` to paste without leaving insert mode',
      'Use `A`, `I`, `o`, `O` to enter insert at the right position',
    },
    demo = {
      description = 'Watch a coding session that uses multiple insert mode power tools together.',
      keystrokes = { 'o', 'l', 'o', 'c', 'a', 'l', ' ', 'r', '<C-n>', ' ', '=', ' ', '{', '}', '<Esc>' },
      initial_content = {
        'local result_table = {}',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'Add a semicolon to the end of each of the three lines. Use `A` to append '
        .. 'at end, type `;`, then `Esc` and move down. Repeat for all three lines.',
      initial_content = {
        'let x = 10',
        'let y = 20',
        'let z = 30',
      },
      initial_cursor = { 1, 0 },
      par = 14,
      hints = {
        '`A` appends at end of line, entering insert mode.',
        'Pattern: `A;<Esc>jA;<Esc>jA;<Esc>` — but `.` can repeat the last insert.',
        'Optimal: `A;<Esc>j.j.` (8 keystrokes using dot repeat) or `A;<Esc>jA;<Esc>jA;<Esc>` (14 manual)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'let x = 10;',
          'let y = 20;',
          'let z = 30;',
        } },
      },
      expected_keystrokes = {
        {'shift','a'}, {';'}, {'escape'},
        {'j'}, {'.'},
        {'j'}, {'.'},
      },
      filetype = 'javascript',
    },
    {
      instruction = 'Write a Lua function that mirrors the existing one. You have `get_name` on '
        .. 'line 1. Write `get_age` below it following the same pattern. Use `o` to open a new '
        .. 'line, type the function, and use `Ctrl-n` to complete `self` from the buffer.',
      initial_content = {
        'function Player:get_name()',
        '  return self.name',
        'end',
        '',
      },
      initial_cursor = { 3, 0 },
      par = 38,
      hints = {
        'Use `o` after line 3 to start the new function.',
        'Type `function Player:get_age()`, open a new line, type `  return self.age`, and close with `end`.',
        'Use `Ctrl-n` after typing `sel` to complete `self` from the buffer.',
      },
      validation = {
        { type = 'regex_match', pattern = 'function Player:get_age', line = 5 },
        { type = 'regex_match', pattern = 'return self%.age', line = 6 },
        { type = 'regex_match', pattern = '^end$', line = 7 },
      },
      expected_keystrokes = {
        {'j'},
        {'o'},
        {'f'}, {'u'}, {'n'}, {'c'}, {'t'}, {'i'}, {'o'}, {'n'},
        {'space'},
        {'shift','p'},
        {'l'}, {'a'}, {'y'}, {'e'}, {'r'},
        {'shift',';'},
        {'g'}, {'e'}, {'t'},
        {'shift','-'},
        {'a'}, {'g'}, {'e'},
        {'shift','9'}, {'shift','0'},
        {'enter'},
        {'space'}, {'space'},
        {'r'}, {'e'}, {'t'}, {'u'}, {'r'}, {'n'},
        {'space'},
        {'s'}, {'e'}, {'l'},
        {'ctrl','n'},
        {'.'},
        {'a'}, {'g'}, {'e'},
        {'enter'},
        {'e'}, {'n'}, {'d'},
        {'escape'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Fix two lines without leaving insert mode on the second fix. Line 1 needs '
        .. '"return" changed to "export". Line 3 needs a `// done` comment appended. '
        .. 'Use normal mode for the first fix (`ciw`), then `Ctrl-o` for the second.',
      initial_content = {
        'return default App;',
        '',
        'initialize();',
      },
      initial_cursor = { 1, 0 },
      par = 20,
      hints = {
        'First: `ciwexport<Esc>` to change "return" to "export" on line 1.',
        'Move to line 3: `jj` then `A` to append at end.',
        'Type ` // done` and press `<Esc>`.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'export default App;',
          '',
          'initialize(); // done',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'i'}, {'w'},
        {'e'}, {'x'}, {'p'}, {'o'}, {'r'}, {'t'},
        {'escape'},
        {'j'}, {'j'},
        {'shift','a'},
        {'space'},
        {'/'}, {'/'},
        {'space'},
        {'d'}, {'o'}, {'n'}, {'e'},
        {'escape'},
      },
      filetype = 'javascript',
    },
    {
      instruction = 'Build a config table. Yank "production" from line 1 with `yiw`. Then on '
        .. 'line 3, use `o` to add a new line `  env = "production",` — using `Ctrl-r "` to '
        .. 'paste "production" from the register instead of retyping it.',
      initial_content = {
        'local mode = "production"',
        'local config = {',
        '  debug = false,',
        '}',
      },
      initial_cursor = { 1, 14 },
      par = 22,
      hints = {
        'First yank "production" with `yiw` (cursor is on the word).',
        'Move to line 3: `jj`. Open line below: `o`.',
        'Type `  env = "` then `Ctrl-r "` to paste, then `",` and `<Esc>`.',
      },
      validation = {
        { type = 'regex_match', pattern = 'env = "production"', line = 4 },
      },
      expected_keystrokes = {
        {'y'}, {'i'}, {'w'},
        {'j'}, {'j'},
        {'o'},
        {'space'}, {'space'},
        {'e'}, {'n'}, {'v'},
        {'space'},
        {'='},
        {'space'},
        {'shift','\''},
        {'ctrl','r'}, {'shift','\''},
        {'shift','\''},
        {','},
        {'escape'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Add line numbers as comments to each line. On each line, use `A` to append, '
        .. 'then type ` -- line ` followed by the line number. Use `Ctrl-r =line(".")<Enter>` '
        .. 'to insert the current line number dynamically.',
      initial_content = {
        'alpha = 1',
        'beta = 2',
        'gamma = 3',
      },
      initial_cursor = { 1, 0 },
      par = 40,
      hints = {
        '`A` appends at end. Type ` -- line ` then `Ctrl-r =line(".")<Enter>` for the number.',
        'Pattern: `A -- line <C-r>=line(".")<CR><Esc>` then `j` and repeat.',
        'The expression `line(".")` returns the current line number.',
      },
      validation = {
        { type = 'regex_match', pattern = 'alpha = 1 %-%- line 1', line = 1 },
        { type = 'regex_match', pattern = 'beta = 2 %-%- line 2', line = 2 },
        { type = 'regex_match', pattern = 'gamma = 3 %-%- line 3', line = 3 },
      },
      expected_keystrokes = {
        {'shift','a'},
        {'space'}, {'-'}, {'-'}, {'space'},
        {'l'}, {'i'}, {'n'}, {'e'},
        {'space'},
        {'ctrl','r'}, {'='},
        {'l'}, {'i'}, {'n'}, {'e'},
        {'shift','9'}, {'shift','\''},
        {'.'},
        {'shift','\''}, {'shift','0'},
        {'enter'},
        {'escape'},
        {'j'},
        {'shift','a'},
        {'space'}, {'-'}, {'-'}, {'space'},
        {'l'}, {'i'}, {'n'}, {'e'},
        {'space'},
        {'ctrl','r'}, {'='},
        {'l'}, {'i'}, {'n'}, {'e'},
        {'shift','9'}, {'shift','\''},
        {'.'},
        {'shift','\''}, {'shift','0'},
        {'enter'},
        {'escape'},
        {'j'},
        {'shift','a'},
        {'space'}, {'-'}, {'-'}, {'space'},
        {'l'}, {'i'}, {'n'}, {'e'},
        {'space'},
        {'ctrl','r'}, {'='},
        {'l'}, {'i'}, {'n'}, {'e'},
        {'shift','9'}, {'shift','\''},
        {'.'},
        {'shift','\''}, {'shift','0'},
        {'enter'},
        {'escape'},
      },
      filetype = 'lua',
    },
  },

  keys_introduced = {},
  xp_base = 150,

  summary = {
    text = 'Insert mode is far more than just "typing mode." With the tools from this belt — entry '
      .. 'points, deletion shortcuts, register paste, one-shot normal commands, completions, and '
      .. 'the expression register — you can handle most editing tasks without unnecessary mode '
      .. 'switches. The key insight: switching modes has a cost, and insert mode has enough tools '
      .. 'to minimize that cost dramatically.',
    key_takeaways = {
      'Choose the right entry point (`A`, `I`, `o`, `O`) to avoid extra movement',
      'Use `Ctrl-n` for completion and `Ctrl-r "` for pasting — stay in flow',
      '`Ctrl-o` bridges to normal mode for one-off commands without breaking your rhythm',
      'The expression register `Ctrl-r =` turns Vim into a calculator and scripting tool',
    },
    next_lesson = '5.1',
  },
}
