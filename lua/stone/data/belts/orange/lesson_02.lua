-- stone/data/belts/orange/lesson_02.lua
-- Lesson 3.2: Bracket Text Objects — i( a( i{ a{ i[ a[ i< a<

return {
  id = '3.2',
  belt = 3,
  lesson = 2,
  title = 'Bracket Text Objects',
  belt_name = 'orange',
  estimated_minutes = 4,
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
    {
      instruction = 'Change the function arguments from `x, y` to `width, height`. Your cursor is '
        .. 'inside the parentheses. Use `ci(` to change inner parens, then type the new parameters.',
      initial_content = {
        'function resize(x, y) {',
        '  element.style.width = x + "px";',
        '  element.style.height = y + "px";',
        '}',
      },
      initial_cursor = { 1, 17 },
      par = 17,
      hints = {
        '`ci(` deletes everything inside the parentheses and puts you in Insert mode.',
        'After `ci(`, type "width, height" then press Esc.',
        'Optimal: `ci(width, height<Esc>` (17 keystrokes: ci( + 13 chars + Esc)',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'function resize(width, height) {',
          '  element.style.width = x + "px";',
          '  element.style.height = y + "px";',
          '}',
        } },
      },
      filetype = 'javascript',
    },
    {
      instruction = 'Delete the entire if-block including its braces. Your cursor is on line 3 inside '
        .. 'the block. Use `da{` to delete around the braces.',
      initial_content = {
        'fn validate(input: &str) -> bool {',
        '    if input.is_empty() {',
        '        return false;',
        '    }',
        '    true',
        '}',
      },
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
      filetype = 'rust',
    },
    {
      instruction = 'Clear the contents of the array literal, leaving empty brackets `[]`. Your cursor '
        .. 'is on one of the array elements. Use `di[` to delete inner brackets.',
      initial_content = {
        'const colors = ["red", "green", "blue"];',
        'const sizes = [1, 2, 3, 4, 5];',
      },
      initial_cursor = { 1, 22 },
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
      filetype = 'javascript',
    },
    {
      instruction = 'Yank the arguments inside the `print()` call so you can reuse them. Your cursor '
        .. 'is on the "f" inside `print()`. Use `yi(` to yank the inner parentheses content.',
      initial_content = {
        'def report(name, score):',
        '    print(f"{name} scored {score} points")',
        '    return score',
      },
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
      filetype = 'python',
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
