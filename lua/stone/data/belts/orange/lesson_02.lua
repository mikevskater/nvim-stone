-- stone/data/belts/orange/lesson_02.lua
-- Lesson 3.2: Bracket Text Objects — i( a( i{ a{ i[ a[ i< a<

local C = {
  js_resize = {
    'function resize(x, y) {',
    '  element.style.width = x + "px";',
    '  element.style.height = y + "px";',
    '}',
  },
  rust_validate = {
    'fn validate(input: &str) -> bool {',
    '    if input.is_empty() {',
    '        return false;',
    '    }',
    '    true',
    '}',
  },
  js_arrays = {
    'const colors = ["red", "green", "blue"];',
    'const sizes = [1, 2, 3, 4, 5];',
  },
  py_report = {
    'def report(name, score):',
    '    print(f"{name} scored {score} points")',
    '    return score',
  },
  py_call = {
    'def dispatch():',
    '    handle_event(event, user_id, metadata, timestamp)',
  },
  ts_generic = {
    'function identity<Type>(arg: Type): Type {',
    '  return arg;',
    '}',
  },
  lua_table = {
    'local cfg = {',
    '  timeout = 5000,',
    '  retries = 3,',
    '}',
  },
  rb_hash = {
    'options = { verbose: true, color: :auto, depth: 5 }',
  },
}

return {
  id = '3.2',
  belt = 3,
  lesson = 2,
  title = 'Bracket Text Objects',
  belt_name = 'orange',
  estimated_minutes = 5,
  concepts = { 'bracket-text-object', 'inner-bracket', 'around-bracket' },

  intro = {
    text = 'Bracket text objects let you operate on the contents of paired delimiters: parentheses `()`, '
      .. 'braces `{}`, square brackets `[]`, and angle brackets `<>`. `i(` (or `ib`) selects everything '
      .. 'inside the parentheses, while `a(` (or `ab`) includes the parentheses themselves. The same '
      .. 'pattern applies to all bracket types: `i{`/`a{` (or `iB`/`aB`) for braces, `i[`/`a[` for '
      .. 'square brackets, `i<`/`a<` for angle brackets. These work even when your cursor is before '
      .. 'the opening bracket on the same line — Vim searches forward to find the pair.',
    key_takeaways = {
      '`i(` selects inside parentheses, `a(` includes the parens themselves',
      '`i{` / `i[` / `i<` work the same way for their respective brackets',
      'Your cursor can be anywhere inside (or before) the bracket pair on the same line',
      '`ib` is an alias for `i(`, `iB` is an alias for `i{`',
    },
  },

  exercises = {
    -- 1. ci( — change inner parens (rename args)
    {
      instruction = 'Change the function arguments from `x, y` to `width, height`. Your cursor is '
        .. 'inside the parentheses. Use `ci(` to change inner parens, then type the new parameters.',
      initial_content = C.js_resize,
      -- 'function resize(x, y) {'
      --                 ,(17)
      initial_cursor = { 1, 17 },
      par = 17,
      hints = {
        '`ci(` deletes everything inside the parentheses and puts you in Insert mode.',
        'After `ci(`, type "width, height" then press Esc.',
        'Optimal: `ci(width, height<Esc>` (17 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'function resize(width, height) {',
          '  element.style.width = x + "px";',
          '  element.style.height = y + "px";',
          '}',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'i'}, {'shift','9'},
        {'w'}, {'i'}, {'d'}, {'t'}, {'h'},
        {','}, {'space'},
        {'h'}, {'e'}, {'i'}, {'g'}, {'h'}, {'t'},
        {'escape'},
      },
      filetype = 'javascript',
    },
    -- 2. ci( — change inner parens (reinforce)
    {
      instruction = 'Shorten the call to `handle_event(event)`. Your cursor is inside the arguments. '
        .. 'Use `ci(` to change the inner parens to just `event`.',
      initial_content = C.py_call,
      -- '    handle_event(event, user_id, metadata, timestamp)'
      --                    e(17)
      initial_cursor = { 2, 17 },
      par = 9,
      hints = {
        '`ci(` works from anywhere inside the parentheses on the same line.',
        'After deletion, type "event" and press Esc.',
        'Optimal: `ci(event<Esc>` (9 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'def dispatch():',
          '    handle_event(event)',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'i'}, {'shift','9'},
        {'e'}, {'v'}, {'e'}, {'n'}, {'t'},
        {'escape'},
      },
      filetype = 'python',
    },
    -- 3. da{ — delete around braces (linewise block)
    {
      instruction = 'Delete the entire if-block including its braces. Your cursor is on line 3 inside '
        .. 'the block. Use `da{` to delete around the braces.',
      initial_content = C.rust_validate,
      -- '        return false;'
      --          r(8)
      initial_cursor = { 3, 8 },
      par = 3,
      hints = {
        '`da{` deletes the braces and everything inside them.',
        'Your cursor just needs to be anywhere between the opening and closing brace.',
        'Optimal: `da{` (3 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'fn validate(input: &str) -> bool {',
          '    true',
          '}',
        } },
      },
      expected_keystrokes = {
        {'d'}, {'a'}, {'shift','['},
      },
      filetype = 'rust',
    },
    -- 4. di{ — delete inner braces (keep braces, clear body)
    {
      instruction = 'Clear the contents of the config table, leaving `local cfg = {}` on one line. '
        .. 'Your cursor is on line 2 inside the braces. Use `di{` to delete the inner contents.',
      initial_content = C.lua_table,
      -- '  timeout = 5000,'
      --    t(2)
      initial_cursor = { 2, 2 },
      par = 3,
      hints = {
        '`di{` deletes everything between the braces but keeps the braces themselves.',
        'Because the braces span multiple lines, the deletion is linewise — the inner lines disappear.',
        'Optimal: `di{` (3 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local cfg = {',
          '}',
        } },
      },
      expected_keystrokes = {
        {'d'}, {'i'}, {'shift','['},
      },
      filetype = 'lua',
    },
    -- 5. di[ — delete inner brackets
    {
      instruction = 'Clear the contents of the array literal, leaving empty brackets `[]`. Your cursor '
        .. 'is on one of the array elements. Use `di[` to delete inner brackets.',
      initial_content = C.js_arrays,
      -- 'const colors = ["red", "green", "blue"];'
      --                 "(16) → r(17)
      initial_cursor = { 1, 17 },
      par = 3,
      hints = {
        '`di[` deletes everything inside the square brackets but keeps the brackets.',
        'The result should be empty brackets: `[]`.',
        'Optimal: `di[` (3 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'const colors = [];',
          'const sizes = [1, 2, 3, 4, 5];',
        } },
      },
      expected_keystrokes = {
        {'d'}, {'i'}, {'['},
      },
      filetype = 'javascript',
    },
    -- 6. ci< — change inner angle brackets (generic type param)
    {
      instruction = 'Change the generic type parameter from `Type` to `T`. Your cursor is on the '
        .. '"T" of "Type" inside the angle brackets. Use `ci<` to change the inner angle bracket contents.',
      initial_content = C.ts_generic,
      -- 'function identity<Type>(arg: Type): Type {'
      --                    T(18)
      initial_cursor = { 1, 18 },
      par = 5,
      hints = {
        '`ci<` changes everything between `<` and `>` on the same line.',
        'After deletion, type the replacement and press Esc.',
        'Optimal: `ci<T<Esc>` (5 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'function identity<T>(arg: Type): Type {',
          '  return arg;',
          '}',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'i'}, {'shift',','},
        {'shift','t'},
        {'escape'},
      },
      filetype = 'typescript',
    },
    -- 7. yi( — yank inner parens (cursor stays at start)
    {
      instruction = 'Yank the arguments inside the `print()` call so you can reuse them. Your cursor '
        .. 'is on the "f" inside `print()`. Use `yi(` to yank the inner parentheses content.',
      initial_content = C.py_report,
      -- '    print(f"{name} scored {score} points")'
      --           f(10)
      initial_cursor = { 2, 10 },
      par = 3,
      hints = {
        '`yi(` yanks everything inside the parentheses without deleting.',
        'The yanked text can be pasted elsewhere with `p` or `P`.',
        'Optimal: `yi(` (3 keystrokes)',
      },
      validation = {
        { type = 'cursor_position', expected = { row = 2, col = 10 } },
      },
      expected_keystrokes = {
        {'y'}, {'i'}, {'shift','9'},
      },
      filetype = 'python',
    },
    -- 8. ci{ — change inner braces (single line hash)
    {
      instruction = 'Replace the contents of the options hash with `verbose: false`. Your cursor is '
        .. 'inside the braces. Use `ci{` to change the inner brace contents.',
      initial_content = C.rb_hash,
      -- 'options = { verbose: true, color: :auto, depth: 5 }'
      --              v(12)
      initial_cursor = { 1, 12 },
      par = 20,
      hints = {
        '`ci{` deletes everything between the braces, including leading and trailing spaces.',
        'Retype the padding spaces: type ` verbose: false ` with a leading and trailing space, then Esc.',
        'Optimal: `ci{ verbose: false <Esc>` (20 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'options = { verbose: false }',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'i'}, {'shift','['},
        {'space'},
        {'v'}, {'e'}, {'r'}, {'b'}, {'o'}, {'s'}, {'e'},
        {'shift',';'}, {'space'},
        {'f'}, {'a'}, {'l'}, {'s'}, {'e'},
        {'space'},
        {'escape'},
      },
      filetype = 'ruby',
    },
  },

  keys_introduced = { 'i(', 'a(', 'i{', 'a{', 'i[', 'a[', 'i<', 'a<' },
  xp_base = 100,

  summary = {
    text = 'Bracket text objects are essential for working with code. Instead of carefully positioning '
      .. 'your cursor and counting characters, `ci(` replaces function arguments, `da{` removes code blocks, '
      .. 'and `di[` clears array contents — all in just three keystrokes from anywhere inside the brackets.',
    key_takeaways = {
      '`ci(` is the fastest way to replace function arguments',
      '`da{` removes an entire brace-delimited block including the braces',
      '`di[` clears array/list contents while preserving the brackets',
    },
    next_lesson = '3.3',
  },
}
