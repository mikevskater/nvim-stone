-- stone/data/belts/yellow/lesson_05.lua
-- Lesson 2.5: Counts & Repetition — 3w 5j 2dd 4x 3p

return {
  id = '2.5',
  belt = 2,
  lesson = 5,
  title = 'Counts & Repetition',
  belt_name = 'yellow',
  estimated_minutes = 4,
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
    {
      instruction = 'Jump forward 3 words to land on "validate". Your cursor is at the start of line 1. Use `3w` to skip ahead.',
      initial_content = {
        'def run_all_tests_and_validate(suite):',
        '    for test in suite.tests:',
        '        result = test.execute()',
        '        assert result.passed',
        '    return suite.summary()',
      },
      initial_cursor = { 1, 0 },
      par = 2,
      hints = {
        'Type `3` then `w` — this executes the `w` motion three times.',
        'From "def", `w` goes to "run_all_tests_and_validate", `2w` goes to the opening paren... count carefully.',
        'Optimal: `3w` to land on "validate" portion depends on word boundaries — the key concept is using a count.',
      },
      validation = {
        { type = 'cursor_position', expected = { row = 1, col = 4 } },
      },
      filetype = 'python',
    },
    {
      instruction = 'Delete lines 3 and 4 (the two debug prints) with a single command. Your cursor is on line 3. Use `2dd`.',
      initial_content = {
        'fn parse_config(path: &str) -> Config {',
        '    let contents = fs::read_to_string(path).unwrap();',
        '    println!("DEBUG: raw contents = {:?}", contents);',
        '    println!("DEBUG: path = {}", path);',
        '    toml::from_str(&contents).unwrap()',
        '}',
      },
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
      filetype = 'rust',
    },
    {
      instruction = 'Move down 5 lines to reach the return statement. Your cursor is on line 1. Use `5j`.',
      initial_content = {
        'function buildQuery(params) {',
        '  let query = "SELECT * FROM orders";',
        '  if (params.status) {',
        '    query += ` WHERE status = "${params.status}"`;',
        '  }',
        '  if (params.limit) {',
        '    query += ` LIMIT ${params.limit}`;',
        '  }',
        '  return query;',
        '}',
      },
      initial_cursor = { 1, 0 },
      par = 2,
      hints = {
        'Type `5j` to move the cursor down 5 lines from line 1 to line 6.',
        'The number prefix repeats the `j` (down) motion.',
        'Optimal: `5j`',
      },
      validation = {
        { type = 'cursor_position', expected = { row = 6, col = 0 } },
      },
      filetype = 'javascript',
    },
    {
      instruction = 'Create a separator line by pasting a dashed line 3 times. Your cursor is on line 1 which contains a separator. Yank it with `yy`, move to line 3, then paste 3 copies below with `3p`.',
      initial_content = {
        '---',
        'title: Configuration Guide',
        'author: Stone Team',
      },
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
      filetype = 'yaml',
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
