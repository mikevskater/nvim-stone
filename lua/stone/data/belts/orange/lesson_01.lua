-- stone/data/belts/orange/lesson_01.lua
-- Lesson 3.1: Word Text Objects — iw aw iW aW

local C = {
  py_summarize = {
    'def summarize(items):',
    '    count = len(items)',
    '    return f"{count} items found"',
  },
  lua_comment = {
    '-- This function is very important for the pipeline',
    'local function process(data)',
    '  return transform(data)',
    'end',
  },
  js_label = {
    'const label = user.profile.name || "Anonymous";',
  },
  lua_server = {
    'local server = connect("db01")',
    'local client = nil',
  },
  py_config = {
    'def load():',
    '    temp = os.getenv("HOME")',
    '    return temp',
  },
  rb_method = {
    '# Remove the extra word',
    'def greet(name)',
    '  puts "hello there, #{name}"',
    'end',
  },
  ts_path = {
    'const resource = api.v1.users.byId(42);',
  },
  go_log = {
    'func main() {',
    '\tfmt.Println("debug", user, "timestamp:", time.Now())',
    '}',
  },
}

return {
  id = '3.1',
  belt = 3,
  lesson = 1,
  title = 'Word Text Objects',
  belt_name = 'orange',
  estimated_minutes = 5,
  concepts = { 'word-text-object', 'WORD-text-object', 'inner-vs-around' },

  intro = {
    text = 'Text objects let you operate on structured chunks of text regardless of where your cursor sits '
      .. 'within them. `iw` ("inner word") selects the word under the cursor — no surrounding spaces. '
      .. '`aw` ("a word") selects the word plus one adjacent space. The uppercase variants `iW` and `aW` '
      .. 'work on WORDs — sequences of non-blank characters — so punctuation like hyphens and dots are '
      .. 'included. Combined with operators like `c`, `d`, and `y`, text objects are faster than motions '
      .. 'because you don\'t need to position your cursor at the start of the target first.',
    key_takeaways = {
      '`iw` selects the word under the cursor (inner word, no surrounding space)',
      '`aw` selects the word plus one adjacent space (a word)',
      '`iW`/`aW` work on WORDs (non-blank sequences including punctuation)',
      'Text objects work from anywhere inside the target — no need to be at the start',
    },
  },

  exercises = {
    -- 1. ciw — change inner word (rename)
    {
      instruction = 'Rename the variable `count` to `total` in the assignment. Your cursor is in the '
        .. 'middle of "count". Use `ciw` to change the inner word, then type the replacement.',
      initial_content = C.py_summarize,
      -- '    count = len(items)'
      --      n(7)
      initial_cursor = { 2, 7 },
      par = 9,
      hints = {
        'A text object works from any position inside the word.',
        '`ciw` deletes the word under the cursor and enters Insert mode — then type "total".',
        'Optimal: `ciwtotal<Esc>` (9 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'def summarize(items):',
          '    total = len(items)',
          '    return f"{count} items found"',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'i'}, {'w'},
        {'t'}, {'o'}, {'t'}, {'a'}, {'l'},
        {'escape'},
      },
      filetype = 'python',
    },
    -- 2. ciw — change inner word (reinforce)
    {
      instruction = 'Rename the variable `temp` to `home` on line 2. Your cursor is on the "e" of "temp". '
        .. 'Use `ciw` to change the word.',
      initial_content = C.py_config,
      -- '    temp = os.getenv("HOME")'
      --      e(5)
      initial_cursor = { 2, 5 },
      par = 8,
      hints = {
        '`ciw` targets the word under the cursor regardless of which letter you are on.',
        'After deletion, type the replacement and press Esc.',
        'Optimal: `ciwhome<Esc>` (8 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'def load():',
          '    home = os.getenv("HOME")',
          '    return temp',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'i'}, {'w'},
        {'h'}, {'o'}, {'m'}, {'e'},
        {'escape'},
      },
      filetype = 'python',
    },
    -- 3. daw — delete a word (with surrounding space)
    {
      instruction = 'Delete the word "very " (including the trailing space) from the comment. '
        .. 'Your cursor is on the "v" of "very". Use `daw` to delete the word and its surrounding space.',
      initial_content = C.lua_comment,
      -- '-- This function is very important for the pipeline'
      --                      v(20)
      initial_cursor = { 1, 20 },
      par = 3,
      hints = {
        '`daw` deletes "a word" — the word plus one adjacent space.',
        'Unlike `dw`, `daw` handles spacing cleanly so you don\'t end up with double spaces.',
        'Optimal: `daw` (3 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- This function is important for the pipeline',
          'local function process(data)',
          '  return transform(data)',
          'end',
        } },
      },
      expected_keystrokes = {
        {'d'}, {'a'}, {'w'},
      },
      filetype = 'lua',
    },
    -- 4. daw — delete a word (reinforce)
    {
      instruction = 'Delete the word "there" (and its surrounding space) from the greeting on line 3. '
        .. 'Your cursor is on the "h" of "there". Use `daw`.',
      initial_content = C.rb_method,
      -- '  puts "hello there, #{name}"'
      --              h(15)
      initial_cursor = { 3, 15 },
      par = 3,
      hints = {
        '`daw` removes the word plus one surrounding space so the result is clean.',
        'The comma after "there" stays intact — `daw` only touches the word and one space.',
        'Optimal: `daw` (3 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '# Remove the extra word',
          'def greet(name)',
          '  puts "hello, #{name}"',
          'end',
        } },
      },
      expected_keystrokes = {
        {'d'}, {'a'}, {'w'},
      },
      filetype = 'ruby',
    },
    -- 5. diW — delete inner WORD (punctuated token)
    {
      instruction = 'Delete the WORD "user.profile.name" without the surrounding spaces. Your cursor is '
        .. 'on the period between "user" and "profile". Use `diW` to delete the entire dotted path.',
      initial_content = C.js_label,
      -- 'const label = user.profile.name || "Anonymous";'
      --                   .(18)
      initial_cursor = { 1, 18 },
      par = 3,
      hints = {
        'A WORD is any sequence of non-blank characters. Dots and periods are part of the WORD.',
        '`diW` deletes the inner WORD — the whole "user.profile.name" without surrounding spaces.',
        'Optimal: `diW` (3 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'const label =  || "Anonymous";',
        } },
      },
      expected_keystrokes = {
        {'d'}, {'i'}, {'shift','w'},
      },
      filetype = 'javascript',
    },
    -- 6. ciW — change inner WORD (replace dotted path)
    {
      instruction = 'Replace the chained call `api.v1.users.byId(42);` with `getUser(42);`. Your cursor '
        .. 'is on the "p" of "api". Use `ciW` to change the entire WORD and type the replacement.',
      initial_content = C.ts_path,
      -- 'const resource = api.v1.users.byId(42);'
      --                   p(18)
      initial_cursor = { 1, 18 },
      par = 16,
      hints = {
        '`ciW` changes the inner WORD — the whole non-blank chunk from col 17 to col 38.',
        'The `;` is part of the WORD (non-blank), so you must retype it after "getUser(42)".',
        'Optimal: `ciWgetUser(42);<Esc>` (16 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'const resource = getUser(42);',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'i'}, {'shift','w'},
        {'g'}, {'e'}, {'t'},
        {'shift','u'}, {'s'}, {'e'}, {'r'},
        {'shift','9'}, {'4'}, {'2'}, {'shift','0'},
        {';'},
        {'escape'},
      },
      filetype = 'typescript',
    },
    -- 7. daW — delete a WORD (from a log statement)
    {
      instruction = 'Remove the `user,` argument (and its trailing space) from the Println call. '
        .. 'Your cursor is on the "u" of "user". Use `daW` to delete the WORD and its surrounding space.',
      initial_content = C.go_log,
      -- '\tfmt.Println("debug", user, "timestamp:", time.Now())'
      -- \t(0) f(1)...                 u(22)
      initial_cursor = { 2, 22 },
      par = 3,
      hints = {
        '`daW` deletes the WORD (non-blank chunk) plus one adjacent space.',
        'The WORD "user," is removed along with one surrounding space so the remaining args stay tidy.',
        'Optimal: `daW` (3 keystrokes)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'func main() {',
          '\tfmt.Println("debug", "timestamp:", time.Now())',
          '}',
        } },
      },
      expected_keystrokes = {
        {'d'}, {'a'}, {'shift','w'},
      },
      filetype = 'go',
    },
    -- 8. yiw — yank inner word (and verify cursor stays at start)
    {
      instruction = 'Yank the word "server" without deleting it. Your cursor is on the "r" '
        .. 'of "server". Use `yiw` to yank the inner word into the default register.',
      initial_content = C.lua_server,
      -- 'local server = connect("db01")'
      --        r(8)
      initial_cursor = { 1, 8 },
      par = 3,
      hints = {
        '`yiw` yanks the word under the cursor without deleting it.',
        'After a yank, the cursor moves to the start of the yanked range.',
        'Optimal: `yiw` (3 keystrokes)',
      },
      validation = {
        { type = 'cursor_position', expected = { row = 1, col = 6 } },
      },
      expected_keystrokes = {
        {'y'}, {'i'}, {'w'},
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { 'iw', 'aw', 'iW', 'aW' },
  xp_base = 100,

  summary = {
    text = 'Word text objects free you from having to position your cursor at the start of a word before '
      .. 'operating on it. `iw` and `aw` handle regular words, while `iW` and `aW` handle WORDs that '
      .. 'include punctuation. Combined with any operator, they make editing precise and fast.',
    key_takeaways = {
      '`ciw` changes a word from anywhere inside it — the most common rename shortcut',
      '`daw` deletes a word and cleans up surrounding whitespace',
      '`iW`/`aW` treat punctuated tokens like `user.name` as a single unit',
    },
    next_lesson = '3.2',
  },
}
