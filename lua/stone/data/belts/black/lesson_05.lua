-- stone/data/belts/black/lesson_05.lua
-- Lesson 10.5: Section Navigation — ]] [[ ][ []

return {
  id = '10.5',
  belt = 10,
  lesson = 5,
  title = 'Section Navigation',
  belt_name = 'black',
  estimated_minutes = 8,
  concepts = { 'section-jumps', 'function-navigation', 'paragraph-sections' },

  intro = {
    text = 'Vim has built-in section motions that date back to `nroff` editing but remain useful '
      .. 'for navigating code. `]]` jumps forward to the next `{` in column 1 — which in C-style '
      .. 'code means the next function definition. `[[` jumps backward to the previous one. '
      .. '`][` jumps forward to the next `}` in column 1 (end of a function), and `[]` jumps '
      .. 'backward to the previous closing brace. In practice, these motions let you hop between '
      .. 'top-level function boundaries with just two keystrokes.',
    key_takeaways = {
      '`]]` jumps forward to the next `{` in column 1 (next function start)',
      '`[[` jumps backward to the previous `{` in column 1 (previous function start)',
      '`][` jumps forward to the next `}` in column 1 (end of function)',
      '`[]` jumps backward to the previous `}` in column 1 (end of previous function)',
      'These motions work best with C-style code where braces start at column 1',
    },
    demo = {
      description = 'Watch section jumps navigate between top-level functions.',
      keystrokes = { ']', ']' },
      initial_content = {
        'void setup() {',
        '    init_display();',
        '    load_config();',
        '}',
        '',
        'void loop() {',
        '    read_sensors();',
        '    update_state();',
        '}',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'Use `]]` to jump from the first function to the start of the third function '
        .. '(`render`), then change its name to `draw` using `cw`.',
      initial_content = {
        'void init()',
        '{',
        '    setup_memory();',
        '    clear_buffers();',
        '}',
        '',
        'void update()',
        '{',
        '    poll_events();',
        '    step_physics();',
        '}',
        '',
        'void render()',
        '{',
        '    clear_screen();',
        '    draw_sprites();',
        '}',
      },
      initial_cursor = { 1, 0 },
      par = 15,
      hints = {
        '`]]` jumps to the next `{` in column 1. Three presses reach the third function.',
        'After three `]]` presses you land on line 14. Go up one line to `render` on line 13.',
        'On line 13, use `w` to reach `render`, then `cw` to change it to `draw`.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'void init()',
          '{',
          '    setup_memory();',
          '    clear_buffers();',
          '}',
          '',
          'void update()',
          '{',
          '    poll_events();',
          '    step_physics();',
          '}',
          '',
          'void draw()',
          '{',
          '    clear_screen();',
          '    draw_sprites();',
          '}',
        } },
      },
      expected_keystrokes = {
        {']'}, {']'},
        {']'}, {']'},
        {']'}, {']'},
        {'k'},
        {'w'},
        {'c'}, {'w'},
        {'d'}, {'r'}, {'a'}, {'w'},
        {'escape'},
      },
      filetype = 'c',
    },
    {
      instruction = 'Use `][` to jump forward to the closing brace of `main`, then add '
        .. 'a `return 0;` line just before it. Your cursor starts inside `main`.',
      initial_content = {
        'int add(int a, int b)',
        '{',
        '    return a + b;',
        '}',
        '',
        'int main()',
        '{',
        '    int result = add(3, 4);',
        '    printf("%d\\n", result);',
        '}',
      },
      initial_cursor = { 8, 4 },
      par = 14,
      hints = {
        '`][` jumps forward to the next `}` in column 1 — that is line 10 (end of main).',
        'Once on line 10, use `O` to open a new line above and type the return statement.',
        'Sequence: `][` then `O` then `    return 0;` then `<Esc>`.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'int add(int a, int b)',
          '{',
          '    return a + b;',
          '}',
          '',
          'int main()',
          '{',
          '    int result = add(3, 4);',
          '    printf("%d\\n", result);',
          '    return 0;',
          '}',
        } },
      },
      expected_keystrokes = {
        {']'}, {'['},
        {'shift', 'o'},
        {'r'}, {'e'}, {'t'}, {'u'}, {'r'}, {'n'},
        {'space'},
        {'0'},
        {';'},
        {'escape'},
      },
      filetype = 'c',
    },
    {
      instruction = 'Use `[[` to jump backward from the bottom of the file to the start of the '
        .. '`process_data` function, then delete the entire function body (keeping the signature '
        .. 'and braces) by deleting lines 9-10 with `:9,10d`.',
      initial_content = {
        'int validate_input(char *buf)',
        '{',
        '    if (!buf) return -1;',
        '    return strlen(buf) > 0;',
        '}',
        '',
        'int process_data(char *buf)',
        '{',
        '    int len = strlen(buf);',
        '    transform(buf, len);',
        '}',
      },
      initial_cursor = { 11, 0 },
      par = 8,
      hints = {
        '`[[` from line 11 jumps backward to the previous `{` in column 1.',
        'One `[[` lands on line 8 (the `{` of `process_data`).',
        'Use `:9,10d` to delete the two body lines, leaving empty braces.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'int validate_input(char *buf)',
          '{',
          '    if (!buf) return -1;',
          '    return strlen(buf) > 0;',
          '}',
          '',
          'int process_data(char *buf)',
          '{',
          '}',
        } },
      },
      expected_keystrokes = {
        {'['}, {'['},
        {'shift', ';'},
        {'9'},
        {','},
        {'1'}, {'0'},
        {'d'},
        {'enter'},
      },
      filetype = 'c',
    },
  },

  keys_introduced = { ']]', '[[', '][', '[]' },
  xp_base = 120,

  summary = {
    text = 'Section motions (`]]`, `[[`, `][`, `[]`) provide fast navigation between top-level '
      .. 'code boundaries. `]]` and `[[` jump to opening braces in column 1 (function starts), '
      .. 'while `][` and `[]` jump to closing braces (function ends). These are especially '
      .. 'effective in C-style codebases where functions use column-1 braces. Combined with '
      .. 'operators, they enable powerful structural edits across function boundaries.',
    key_takeaways = {
      '`]]` / `[[` jump forward/backward to `{` in column 1 (function starts)',
      '`][` / `[]` jump forward/backward to `}` in column 1 (function ends)',
      'These work best with C-style brace-on-column-1 formatting',
      'Combine with operators: `d]]` deletes to next function start',
    },
    next_lesson = '10.6',
  },
}
