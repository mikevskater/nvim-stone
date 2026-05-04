-- stone/data/belts/yellow/lesson_02.lua
-- Lesson 2.2: The Change Operator — c + motions: cw cb c$ cc C s S

local C = {
  python_typo = {
    'def proccess_data(records):',
    '    return [r for r in records if r.valid]',
  },
  js_rename = {
    'function render(data) {',
    '  const temp = format(data);',
    '  return `<div>${temp}</div>`;',
    '}',
  },
  lua_assignment = {
    'local status = nil',
    'local count = nil',
    'local mode = "normal"',
  },
  go_error = {
    'func handleErr(e error) {',
    '  if e != nil {',
    '    log.Println(e)',
    '    return',
    '  }',
    '}',
  },
  lua_compare = {
    'if status = "ready" then',
    '  start_process()',
    'end',
  },
  rust_signature = {
    'fn calculate(x: i32, y: i32) -> f64 {',
    '  (x + y) as f64',
    '}',
  },
  ts_return = {
    'function getLabel(item: Item): string {',
    '  return item.name;',
    '}',
  },
}

return {
  id = '2.2',
  belt = 2,
  lesson = 2,
  title = 'The Change Operator',
  belt_name = 'yellow',
  estimated_minutes = 5,
  concepts = { 'change-operator', 'change-word' },

  intro = {
    text = 'The `c` (change) operator works just like `d` — it deletes the target — but then '
      .. 'drops you into Insert mode so you can type a replacement. `cw` changes a word, `c$` or `C` '
      .. 'changes to end of line, `cc` or `S` changes the entire line (preserving indent). '
      .. 'The single-character version `s` deletes the character under the cursor and enters Insert mode. '
      .. 'Think of `c` as "delete and start typing" — it is one of the most frequently used operators.',
    key_takeaways = {
      '`c` + motion = delete that range, then enter Insert mode',
      '`cw` changes a word, `cc` changes a whole line',
      '`C` changes from cursor to end of line (same as `c$`)',
      '`s` substitutes a single character (delete + insert)',
    },
  },

  exercises = {
    -- 1. cw — fix typo (simple)
    {
      instruction = 'Fix the typo: "proccess" should be "process". Your cursor is on the "p" of "proccess". '
        .. 'Use `cw` to change the word and type the correct spelling.',
      initial_content = C.python_typo,
      -- 'def proccess_data(records):'
      --  p(4)
      initial_cursor = { 1, 4 },
      par = 9,
      hints = {
        '`cw` deletes from cursor to end of word and enters Insert mode.',
        'Type "process_data" to replace the misspelled word. Press Escape when done.',
        'Optimal: `cwprocess_data<Esc>`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'def process_data(records):',
          '    return [r for r in records if r.valid]',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'w'},
        {'p'}, {'r'}, {'o'}, {'c'}, {'e'}, {'s'}, {'s'},
        {'shift','-'},
        {'d'}, {'a'}, {'t'}, {'a'},
        {'escape'},
      },
      filetype = 'python',
    },
    -- 2. cw — rename variable (reinforce)
    {
      instruction = 'Rename the variable "temp" to "html" on line 2. Your cursor is on the "t" of "temp". '
        .. 'Use `cw` to change it.',
      initial_content = C.js_rename,
      -- '  const temp = format(data);'
      --  t(8)
      initial_cursor = { 2, 8 },
      par = 6,
      hints = {
        '`cw` deletes "temp" and enters Insert mode for you to type the new name.',
        'Type "html" then press Escape.',
        'Optimal: `cwhtml<Esc>`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'function render(data) {',
          '  const html = format(data);',
          '  return `<div>${temp}</div>`;',
          '}',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'w'},
        {'h'}, {'t'}, {'m'}, {'l'},
        {'escape'},
      },
      filetype = 'javascript',
    },
    -- 3. s — fix single character
    {
      instruction = 'The comparison uses `=` but should use `==`. Your cursor is on the `=` sign. '
        .. 'Use `s` to substitute that single character with `==`.',
      initial_content = C.lua_compare,
      -- 'if status = "ready" then'
      --  =(10)
      initial_cursor = { 1, 10 },
      par = 4,
      hints = {
        '`s` deletes the character under the cursor and enters Insert mode.',
        'Type `==` to replace the single `=` with a double equals.',
        'Optimal: `s==<Esc>`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'if status == "ready" then',
          '  start_process()',
          'end',
        } },
      },
      expected_keystrokes = {
        {'s'},
        {'='}, {'='},
        {'escape'},
      },
      filetype = 'lua',
    },
    -- 4. s — fix single character (reinforce)
    {
      instruction = 'The function uses `e` as the error variable but it should be `err`. '
        .. 'Your cursor is on the "e" in the function parameter. Use `s` to substitute it.',
      initial_content = C.go_error,
      -- 'func handleErr(e error) {'
      --  e(15)
      initial_cursor = { 1, 15 },
      par = 5,
      hints = {
        '`s` deletes the single character and enters Insert mode.',
        'Type "err" then press Escape to replace "e" with "err".',
        'Optimal: `serr<Esc>`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'func handleErr(err error) {',
          '  if e != nil {',
          '    log.Println(e)',
          '    return',
          '  }',
          '}',
        } },
      },
      expected_keystrokes = {
        {'s'},
        {'e'}, {'r'}, {'r'},
        {'escape'},
      },
      filetype = 'go',
    },
    -- 5. C / c$ — change to end of line
    {
      instruction = 'Replace the return value on line 2. Your cursor is on the "i" of "item.name". '
        .. 'Use `C` to delete to end of line, then type `item.label || "N/A";` as the new return expression and press Escape.',
      initial_content = C.ts_return,
      -- '  return item.name;'
      --  i(9)
      initial_cursor = { 2, 9 },
      par = 15,
      hints = {
        '`C` deletes from cursor to end of line and enters Insert mode.',
        'Type `item.label || "N/A";` as the new return expression.',
        'Optimal: `Citem.label || "N/A";<Esc>`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'function getLabel(item: Item): string {',
          '  return item.label || "N/A";',
          '}',
        } },
      },
      expected_keystrokes = {
        {'shift','c'},
        {'i'}, {'t'}, {'e'}, {'m'}, {'.'},
        {'l'}, {'a'}, {'b'}, {'e'}, {'l'}, {'space'},
        {'shift','\\'}, {'shift','\\'}, {'space'},
        {'shift','\''},
        {'shift','n'}, {'/'}, {'shift','a'},
        {'shift','\''},
        {';'},
        {'escape'},
      },
      filetype = 'typescript',
    },
    -- 6. cc — replace entire line
    {
      instruction = 'Replace the entire function body on line 2. Your cursor is on line 2. '
        .. 'Use `cc` to clear the line and type `  ((x + y) as f64) / 2.0` as the new body.',
      initial_content = C.rust_signature,
      initial_cursor = { 2, 0 },
      par = 26,
      hints = {
        '`cc` deletes the whole line contents and enters Insert mode.',
        'Type the new body. The line is replaced entirely.',
        'Optimal: `cc  ((x + y) as f64) / 2.0<Esc>`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'fn calculate(x: i32, y: i32) -> f64 {',
          '  ((x + y) as f64) / 2.0',
          '}',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'c'},
        {'space'}, {'space'},
        {'shift','9'}, {'shift','9'},
        {'x'}, {'space'}, {'shift','='}, {'space'}, {'y'},
        {'shift','0'}, {'space'},
        {'a'}, {'s'}, {'space'},
        {'f'}, {'6'}, {'4'},
        {'shift','0'}, {'space'},
        {'/'}, {'space'},
        {'2'}, {'.'}, {'0'},
        {'escape'},
      },
      filetype = 'rust',
    },
    -- 7. cw + navigate + cw with checkpoint
    {
      instruction = 'Fix both nil values. First, change "nil" to "0" on line 1 with `cw`. '
        .. 'Then move to line 2 and change "nil" to "0" there too.',
      initial_content = C.lua_assignment,
      -- 'local status = nil'
      --  n(15)
      initial_cursor = { 1, 15 },
      par = 14,
      hints = {
        '`cw` changes "nil" — type "0" then Escape. Cursor lands on the "0" at col 15.',
        'Press `j` to drop to line 2 (cursor at col 15 is middle of "nil"), then `b` to back up to the start of "nil".',
        'Then repeat the change with `cw0<Esc>`.',
        'Optimal: `cw0<Esc>jbcw0<Esc>`',
      },
      checkpoints = {
        { validation = {
          { type = 'buffer_match', expected = {
            'local status = 0',
            'local count = nil',
            'local mode = "normal"',
          } },
        } },
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local status = 0',
          'local count = 0',
          'local mode = "normal"',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'w'}, {'0'}, {'escape'},
        {'j'}, {'b'},
        {'c'}, {'w'}, {'0'}, {'escape'},
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { 'c', 'cw', 'cb', 'c$', 'cc', 'C', 's', 'S' },
  xp_base = 100,

  summary = {
    text = 'The change operator `c` is delete-then-insert in one step. Combined with motions, it lets you '
      .. 'replace any chunk of text without separate delete and insert commands. Along with `d`, you now '
      .. 'know two of Vim\'s three core operators.',
    key_takeaways = {
      '`c` = delete + enter Insert mode in one step',
      '`cw` to rename words, `cc` to rewrite lines, `s` for single characters',
      'Operators (`d`, `c`) + motions = Vim\'s composable editing language',
    },
    next_lesson = '2.3',
  },
}
