-- stone/data/belts/black/lesson_04.lua
-- Lesson 10.4: Bracket Navigation — [{ ]} [( ]) [m ]m

return {
  id = '10.4',
  belt = 10,
  lesson = 4,
  title = 'Bracket Navigation',
  belt_name = 'black',
  estimated_minutes = 8,
  concepts = { 'unmatched-brackets', 'method-navigation', 'bracket-jumps' },

  intro = {
    text = 'When editing deeply nested code, you often need to jump to the enclosing bracket '
      .. 'without manually scanning upward. `[{` jumps backward to the nearest unmatched `{`, '
      .. 'and `]}` jumps forward to the nearest unmatched `}`. Similarly, `[(` and `])` work '
      .. 'for parentheses. These are not the same as `%` — they find the *unmatched* bracket '
      .. 'that encloses the current position. For navigating methods in C-style languages, '
      .. '`[m` jumps backward to the previous method start (`{` after a signature), and `]m` '
      .. 'jumps forward to the next one.',
    key_takeaways = {
      '`[{` jumps backward to the unmatched `{` enclosing the cursor',
      '`]}` jumps forward to the unmatched `}` closing the current block',
      '`[(` and `])` do the same for parentheses',
      '`[m` / `]m` jump to previous/next method start (C-style `{`)',
      'These motions work with operators: `d]}` deletes to end of block',
    },
    demo = {
      description = 'Watch bracket jumps navigate nested code blocks.',
      keystrokes = { '[', '{' },
      initial_content = {
        'function process(items) {',
        '    for (let i = 0; i < items.length; i++) {',
        '        if (items[i].valid) {',
        '            transform(items[i]);',
        '        }',
        '    }',
        '}',
      },
      initial_cursor = { 4, 12 },
    },
  },

  exercises = {
    {
      instruction = 'You are inside a nested if-block. Use `[{` to jump to the opening brace '
        .. 'of the enclosing for-loop on line 2, then change the loop variable from `i` to `idx` '
        .. 'using `:s/\\<i\\>/idx/g` (substitute whole-word `i` on that line).',
      initial_content = {
        'function validate(records) {',
        '    for (let i = 0; i < records.length; i++) {',
        '        if (records[i].name) {',
        '            console.log(records[i].name);',
        '        }',
        '    }',
        '}',
      },
      initial_cursor = { 4, 16 },
      par = 20,
      hints = {
        'Press `[{` to jump to the `{` of the if-block, then `[{` again to reach the for-loop brace.',
        'Once on line 2, use `:s/\\<i\\>/idx/g` to replace `i` with `idx` on that line only.',
        'Two `[{` jumps land you on line 2, then `:s/\\<i\\>/idx/g<CR>` does the substitution.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'function validate(records) {',
          '    for (let idx = 0; idx < records.length; idx++) {',
          '        if (records[i].name) {',
          '            console.log(records[i].name);',
          '        }',
          '    }',
          '}',
        } },
      },
      expected_keystrokes = {
        {'['}, {'shift', '['},
        {'['}, {'shift', '['},
        {'shift', ';'},
        {'s'},
        {'/'},
        {'\\'}, {'shift', ','},
        {'i'},
        {'\\'}, {'shift', '.'},
        {'/'},
        {'i'}, {'d'}, {'x'},
        {'/'},
        {'g'},
        {'enter'},
      },
      filetype = 'javascript',
    },
    {
      instruction = 'Your cursor is deep inside nested parentheses. Use `[(` to jump to the '
        .. 'unmatched `(` that starts the outer function call, then use `di(` to delete '
        .. 'everything inside the parentheses, leaving `result = calculate()`.',
      initial_content = {
        'result = calculate(',
        '    base_value,',
        '    adjust(factor, offset),',
        '    normalize(weight)',
        ')',
      },
      initial_cursor = { 3, 14 },
      par = 5,
      hints = {
        '`[(` from inside the parentheses jumps to the unmatched `(` on line 1.',
        'After landing on `(`, press `di(` to delete everything inside the parens.',
        'Sequence: `[(` then `di(` — the parentheses are preserved but contents are removed.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'result = calculate()',
        } },
      },
      expected_keystrokes = {
        {'['}, {'shift', '9'},
        {'d'}, {'i'}, {'shift', '9'},
      },
      filetype = 'python',
    },
    {
      instruction = 'Use `]}` to jump from inside the first function to its closing brace, '
        .. 'then add a blank line and a new function stub below it. Type `o` on the closing '
        .. 'brace line, add a blank line, then type the new function.',
      initial_content = {
        'fn parse_header(input: &str) -> Header {',
        '    let parts: Vec<&str> = input.split(":").collect();',
        '    Header {',
        '        key: parts[0].trim().to_string(),',
        '        value: parts[1].trim().to_string(),',
        '    }',
        '}',
      },
      initial_cursor = { 4, 8 },
      par = 30,
      hints = {
        '`]}` jumps forward to the unmatched `}` closing the current block.',
        'You may need multiple `]}` presses to reach the outermost `}` on line 7.',
        'From line 7, use `o<CR>fn parse_body(input: &str) -> Body {<CR>}<Esc>` to add the stub.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'fn parse_header(input: &str) -> Header {',
          '    let parts: Vec<&str> = input.split(":").collect();',
          '    Header {',
          '        key: parts[0].trim().to_string(),',
          '        value: parts[1].trim().to_string(),',
          '    }',
          '}',
          '',
          'fn parse_body(input: &str) -> Body {',
          '}',
        } },
      },
      expected_keystrokes = {
        {']'}, {'shift', ']'},
        {']'}, {'shift', ']'},
        {'o'},
        {'enter'},
        {'f'}, {'n'},
        {'space'},
        {'p'}, {'a'}, {'r'}, {'s'}, {'e'}, {'shift', '-'}, {'b'}, {'o'}, {'d'}, {'y'},
        {'shift', '9'},
        {'i'}, {'n'}, {'p'}, {'u'}, {'t'},
        {'shift', ';'},
        {'space'},
        {'shift', '7'},
        {'s'}, {'t'}, {'r'},
        {'shift', '0'},
        {'space'},
        {'-'},
        {'shift', '.'},
        {'space'},
        {'shift', 'b'}, {'o'}, {'d'}, {'y'},
        {'space'},
        {'shift', '['},
        {'enter'},
        {'shift', ']'},
        {'escape'},
      },
      filetype = 'rust',
    },
    {
      instruction = 'Navigate between method definitions using `]m` and `[m`. Start at the top '
        .. 'of the file and use `]m` to jump to each method start. Add a `// TODO` comment above '
        .. 'the third method (`process`).',
      initial_content = {
        'class Pipeline {',
        '    void init() {',
        '        this.ready = true;',
        '    }',
        '',
        '    void validate() {',
        '        check(this.input);',
        '    }',
        '',
        '    void process() {',
        '        run(this.input);',
        '    }',
        '}',
      },
      initial_cursor = { 1, 0 },
      par = 12,
      hints = {
        '`]m` jumps to the next method start. Press it repeatedly to reach `process()`.',
        'Three `]m` presses from line 1 should land on the `{` of `process()` at line 10.',
        'Use `O` to open a line above and type `    // TODO`.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'class Pipeline {',
          '    void init() {',
          '        this.ready = true;',
          '    }',
          '',
          '    void validate() {',
          '        check(this.input);',
          '    }',
          '',
          '    // TODO',
          '    void process() {',
          '        run(this.input);',
          '    }',
          '}',
        } },
      },
      expected_keystrokes = {
        {']'}, {'m'},
        {']'}, {'m'},
        {']'}, {'m'},
        {'shift', 'o'},
        {'/'}, {'/'},
        {'space'},
        {'shift', 't'}, {'shift', 'o'}, {'shift', 'd'}, {'shift', 'o'},
        {'escape'},
      },
      filetype = 'java',
    },
  },

  keys_introduced = { '[{', ']}', '[(', '])', '[m', ']m' },
  xp_base = 120,

  summary = {
    text = 'Bracket navigation lets you escape nested code structures instantly. `[{` and `]}` '
      .. 'jump to the unmatched braces enclosing your position, while `[(` and `])` do the same '
      .. 'for parentheses. For C-style languages, `[m` and `]m` hop between method definitions. '
      .. 'Combined with operators like `d` or `y`, these motions become powerful structural edits.',
    key_takeaways = {
      '`[{` / `]}` jump to unmatched braces (block boundaries)',
      '`[(` / `])` jump to unmatched parentheses',
      '`[m` / `]m` navigate between method/function starts',
      'All bracket motions work with operators: `d]}` deletes to end of block',
    },
    next_lesson = '10.5',
  },
}
