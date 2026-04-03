-- stone/data/belts/yellow/lesson_08.lua
-- Lesson 2.8: Case Changing — ~ g~{motion} gU{motion} gu{motion} gUU guu

return {
  id = '2.8',
  belt = 2,
  lesson = 8,
  title = 'Case Changing',
  belt_name = 'yellow',
  estimated_minutes = 3,
  concepts = { 'toggle-case', 'uppercase', 'lowercase' },

  intro = {
    text = 'Vim provides several ways to change letter case without retyping. '
      .. '`~` toggles the case of the character under the cursor and advances. '
      .. '`gU{motion}` uppercases over a motion (e.g., `gUiw` for the current word, `gUU` for the whole line). '
      .. '`gu{motion}` lowercases over a motion. These are essential for renaming variables '
      .. 'and fixing case conventions.',
    key_takeaways = {
      '`~` toggles case of a single character and moves right',
      '`gUiw` or `gUw` uppercases a word, `gUU` uppercases the whole line',
      '`guiw` or `guw` lowercases a word, `guu` lowercases the whole line',
    },
  },

  exercises = {
    {
      instruction = 'The boolean `True` should be lowercase `true`. Your cursor is on the `T`. '
        .. 'Use `~` to toggle the `T` to `t`.',
      initial_content = {
        'config = {',
        '  enabled = True,',
        '  verbose = False,',
        '}',
      },
      initial_cursor = { 2, 12 },
      par = 1,
      hints = {
        'Press `~` once — it toggles the character under the cursor from uppercase to lowercase.',
        'The cursor advances one position after toggling.',
        'Optimal: `~`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'config = {',
          '  enabled = true,',
          '  verbose = False,',
          '}',
        } },
      },
      filetype = 'python',
    },
    {
      instruction = 'The constant name `max_retries` should be `MAX_RETRIES` (screaming snake case). '
        .. 'Your cursor is on the `m`. Use `gUiw` to uppercase the entire word.',
      initial_content = {
        'local max_retries = 3',
        'local request_timeout = 5000',
        'local base_url = "https://api.example.com"',
      },
      initial_cursor = { 1, 6 },
      par = 4,
      hints = {
        '`gU` starts an uppercase operation. `iw` targets the inner word.',
        '`gUiw` uppercases the whole word under the cursor without moving it.',
        'Optimal: `gUiw`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local MAX_RETRIES = 3',
          'local request_timeout = 5000',
          'local base_url = "https://api.example.com"',
        } },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Someone left an SQL keyword in uppercase: `SELECT`. It should be lowercase `select` '
        .. 'for this project style. Your cursor is on the `S`. Use `guiw` to lowercase the word.',
      initial_content = {
        'const query = db',
        '  .SELECT("id", "name")',
        '  .from("users")',
        '  .where("active", true);',
      },
      initial_cursor = { 2, 3 },
      par = 4,
      hints = {
        '`gu` starts a lowercase operation. `iw` targets the inner word.',
        '`guiw` lowercases the entire word under the cursor.',
        'Optimal: `guiw`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'const query = db',
          '  .select("id", "name")',
          '  .from("users")',
          '  .where("active", true);',
        } },
      },
      filetype = 'javascript',
    },
  },

  keys_introduced = { '~', 'gUiw', 'guiw', 'gUU', 'guu' },
  xp_base = 100,

  summary = {
    text = 'Case-changing operators let you fix naming conventions without retyping. '
      .. '`~` is quick for single characters, while `gU` and `gu` with motions handle '
      .. 'words, lines, or any text object in one stroke.',
    key_takeaways = {
      '`~` toggles a single character, `gU`/`gu` + motion for bulk changes',
      'Combine with text objects: `gUiw`, `guap`, `gU$`, etc.',
    },
    next_lesson = '2.9',
  },
}
