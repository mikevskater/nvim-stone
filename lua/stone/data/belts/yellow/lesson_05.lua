-- stone/data/belts/yellow/lesson_05.lua
-- Lesson 2.5: Counts & Repetition — 3w 5j 2dd 4x 3p

local C = {
  python_loop = {
    'for item in sorted(data):',
    '    filtered = [x for x in item]',
    '    results.append(filtered)',
    '    log.debug(filtered)',
    '    return results',
  },
  rust_debug = {
    'fn parse_config(path: &str) -> Config {',
    '    let contents = fs::read_to_string(path).unwrap();',
    '    println!("DEBUG: raw contents = {:?}", contents);',
    '    println!("DEBUG: path = {}", path);',
    '    toml::from_str(&contents).unwrap()',
    '}',
  },
  js_query = {
    'function buildQuery(params) {',
    '  let query = "SELECT * FROM orders";',
    '  if (params.status) {',
    '    query += ` WHERE status = "${params.status}"`;',
    '  }',
    '  return query;',
    '}',
  },
  yaml_separator = {
    '---',
    'title: Configuration Guide',
    'author: Stone Team',
  },
  js_chain = {
    'const result = await fetch(url).then(res => res.json()).catch(handleError);',
  },
  py_comments = {
    'def validate(data):',
    '    # TODO: add input validation',
    '    # TODO: check data types',
    '    # TODO: handle edge cases',
    '    return data.is_valid()',
  },
  lua_words = {
    'local result = one two three four',
  },
}

return {
  id = '2.5',
  belt = 2,
  lesson = 5,
  title = 'Counts & Repetition',
  belt_name = 'yellow',
  estimated_minutes = 5,
  concepts = { 'count-prefix', 'counted-motion', 'counted-operator' },

  intro = {
    text = 'Every motion and operator in Vim accepts an optional count prefix. '
      .. 'Type a number before a motion to repeat it: `3w` jumps forward 3 words, `5j` moves down 5 lines. '
      .. 'Counts work with operators too: `2dd` deletes 2 lines, `4x` deletes 4 characters, '
      .. '`3p` pastes the register contents 3 times. You can even combine operator counts with motion '
      .. 'counts: `d3w` deletes the next 3 words. This multiplier system means you almost never need to '
      .. 'mash a key repeatedly.',
    key_takeaways = {
      'Number before a motion multiplies it: `3w` = three words forward',
      'Number before an operator multiplies it: `2dd` = delete two lines',
      'Works with paste too: `3p` pastes three copies',
      'Combine freely: `d3w` deletes the next three words',
    },
  },

  exercises = {
    -- 1. 3w (KEEP — already fixed)
    {
      instruction = 'Jump forward 3 words to land on "sorted". Your cursor is at the start of line 1. Use `3w` to skip ahead.',
      initial_content = C.python_loop,
      initial_cursor = { 1, 0 },
      -- 3w = 2 keystrokes
      par = 2,
      hints = {
        'Type `3` then `w` — this executes the `w` motion three times.',
        'From "for": `1w` goes to "item", `2w` goes to "in", `3w` goes to "sorted".',
        'Optimal: `3w`',
      },
      validation = {
        -- 'for item in sorted(data):'
        --  f(0)o(1)r(2) (3)i(4)t(5)e(6)m(7) (8)i(9)n(10) (11)s(12)
        { type = 'cursor_position', expected = { row = 1, col = 12 } },
      },
      expected_keystrokes = {
        {'3'}, {'w'},
      },
      filetype = 'python',
    },
    -- 2. 4w — jump 4 words (reinforce)
    {
      instruction = 'Jump forward 4 words to land on "fetch". Your cursor is at the start of line 1. Use `4w`.',
      initial_content = C.js_chain,
      initial_cursor = { 1, 0 },
      par = 2,
      hints = {
        'Type `4` then `w` to execute the `w` motion four times.',
        -- 'const result = await fetch(...'
        -- 1w=result, 2w==, 3w=await, 4w=fetch
        'From "const": `1w`=result, `2w`==, `3w`=await, `4w`=fetch.',
        'Optimal: `4w`',
      },
      validation = {
        -- 'const result = await fetch(url).then(res => res.json()).catch(handleError);'
        --  c(0)o(1)n(2)s(3)t(4) (5)r(6)e(7)s(8)u(9)l(10)t(11) (12)=(13) (14)a(15)w(16)a(17)i(18)t(19) (20)f(21)
        { type = 'cursor_position', expected = { row = 1, col = 21 } },
      },
      expected_keystrokes = {
        {'4'}, {'w'},
      },
      filetype = 'javascript',
    },
    -- 3. 2dd — delete 2 lines (KEEP)
    {
      instruction = 'Delete lines 3 and 4 (the two debug prints) with a single command. Your cursor is on line 3. Use `2dd`.',
      initial_content = C.rust_debug,
      initial_cursor = { 3, 0 },
      par = 3,
      hints = {
        'Type `2dd` — the `2` tells `dd` to delete two lines instead of one.',
        'Both debug print lines will be removed at once.',
        'Optimal: `2dd`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'fn parse_config(path: &str) -> Config {',
          '    let contents = fs::read_to_string(path).unwrap();',
          '    toml::from_str(&contents).unwrap()',
          '}',
        } },
      },
      expected_keystrokes = {
        {'2'}, {'d'}, {'d'},
      },
      filetype = 'rust',
    },
    -- 4. 5j (KEEP — already fixed)
    {
      instruction = 'Move down 5 lines to reach the return statement. Your cursor is on line 1. Use `5j`.',
      initial_content = C.js_query,
      initial_cursor = { 1, 0 },
      par = 2,
      hints = {
        'Type `5j` to move the cursor down 5 lines from line 1 to line 6.',
        'The number prefix repeats the `j` (down) motion.',
        'Optimal: `5j`',
      },
      validation = {
        -- Line 1 + 5j = line 6 = 'return query;'
        { type = 'cursor_position', expected = { row = 6, col = 0 } },
      },
      expected_keystrokes = {
        {'5'}, {'j'},
      },
      filetype = 'javascript',
    },
    -- 5. 3dd — delete 3 lines
    {
      instruction = 'Delete all three TODO comment lines (lines 2-4) at once. Your cursor is on line 2. Use `3dd`.',
      initial_content = C.py_comments,
      initial_cursor = { 2, 0 },
      par = 3,
      hints = {
        'Type `3dd` to delete three lines starting from the current line.',
        'All three TODO comments are removed in one operation.',
        'Optimal: `3dd`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'def validate(data):',
          '    return data.is_valid()',
        } },
      },
      expected_keystrokes = {
        {'3'}, {'d'}, {'d'},
      },
      filetype = 'python',
    },
    -- 6. 3p — paste 3 times (KEEP)
    {
      instruction = 'Create a separator line by pasting a dashed line 3 times. Your cursor is on line 1 which contains a separator. Yank it with `yy`, move to line 3, then paste 3 copies below with `3p`.',
      initial_content = C.yaml_separator,
      initial_cursor = { 1, 0 },
      par = 5,
      hints = {
        'First `yy` to yank the separator line, then `2j` to move to line 3.',
        'Press `3p` to paste the yanked line three times below.',
        'Optimal: `yy2j3p`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '---',
          'title: Configuration Guide',
          'author: Stone Team',
          '---',
          '---',
          '---',
        } },
      },
      expected_keystrokes = {
        {'y'}, {'y'},
        {'2'}, {'j'},
        {'3'}, {'p'},
      },
      filetype = 'yaml',
    },
    -- 7. d3w — operator + counted motion
    {
      instruction = 'Delete the next 3 words after the cursor. Your cursor is on "one" (line 1, col 15). '
        .. 'Use `d3w` to delete "one two three " — three words forward.',
      initial_content = C.lua_words,
      -- 'local result = one two three four'
      --  o(15)
      initial_cursor = { 1, 15 },
      par = 3,
      hints = {
        '`d3w` combines the delete operator with a counted motion.',
        'It deletes from cursor through the next 3 word starts.',
        'Optimal: `d3w`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local result = four',
        } },
      },
      expected_keystrokes = {
        {'d'}, {'3'}, {'w'},
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { '3w', '5j', '2dd', '4x', '3p' },
  xp_base = 100,

  summary = {
    text = 'Count prefixes are a force multiplier for everything you have learned. '
      .. 'Motions, operators, delete, yank, paste — they all accept a count. '
      .. 'Combined with the operator + motion grammar from earlier lessons, you now have a powerful, '
      .. 'composable editing language: count + operator + count + motion.',
    key_takeaways = {
      'Prefix any motion or operator with a number to repeat it',
      '`2dd` deletes 2 lines, `3p` pastes 3 times, `5j` moves down 5 lines',
      'The full grammar: [count] operator [count] motion',
    },
    next_lesson = '2.6',
  },
}
