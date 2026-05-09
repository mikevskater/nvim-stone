-- stone/data/belts/steel/lesson_12.lua
-- Lesson 9.12: Real Scenario — Batch Config Edit

return {
  id = '9.12',
  belt = 9,
  lesson = 12,
  title = 'Real Scenario: Batch Config Edit',
  belt_name = 'steel',
  estimated_minutes = 10,
  concepts = { 'batch-config', 'argdo-norm', 'ex-capstone', 'norm-substitution', 'wn-workflow' },

  intro = {
    text = 'This capstone combines the Steel Belt techniques for a realistic multi-file workflow: '
      .. 'batch-editing configuration files. The pattern is: `:args *.conf` to load files, then '
      .. '`:argdo %s/old/new/ge | update` to substitute and save across all files. Since our lesson '
      .. 'workspace is a single buffer, we simulate the multi-file workflow with ranges and `:norm`. '
      .. 'The commands are the same — just applied to sections instead of files.',
    key_takeaways = {
      '`:argdo %s/old/new/ge | update` — substitute across all arg files and save',
      '`:norm` + `:s` combines structural and content changes',
      '`:wn` saves current file and moves to next (for manual review)',
      'The `e` flag prevents errors when a substitution finds no matches',
      'Pipe `|` chains multiple Ex commands in one line',
    },
    demo = {
      description = 'Watch a batch substitution being applied to multiple config sections.',
      keystrokes = { ':', '%', 's', '/', 'v', '1', '.', '0', '/', 'v', '2', '.', '0', '/', 'g', '<CR>' },
      initial_content = {
        '# Config A',
        'version = v1.0',
        '# Config B',
        'version = v1.0',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'Update the version number across all config sections. Use '
        .. '`:%s/version = 1\\.0/version = 2.0/g` to change the version from 1.0 to 2.0 everywhere.',
      initial_content = {
        '# server.conf',
        'version = 1.0',
        'port = 8080',
        '',
        '# client.conf',
        'version = 1.0',
        'timeout = 30',
        '',
        '# worker.conf',
        'version = 1.0',
        'threads = 4',
      },
      initial_cursor = { 1, 0 },
      par = 34,
      hints = {
        'Type `:%s/version = 1\\.0/version = 2.0/g` and press Enter.',
        'The `\\.` escapes the dot (literal `.`, not regex wildcard).',
        'All three version lines are updated.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '# server.conf',
          'version = 2.0',
          'port = 8080',
          '',
          '# client.conf',
          'version = 2.0',
          'timeout = 30',
          '',
          '# worker.conf',
          'version = 2.0',
          'threads = 4',
        } },
      },
      expected_keystrokes = {
        {'shift', ';'},
        {'shift', '5'},
        {'s'},
        {'/'},
        {'v'}, {'e'}, {'r'}, {'s'}, {'i'}, {'o'}, {'n'},
        {'space'},
        {'='},
        {'space'},
        {'1'},
        {'\\'},
        {'.'},
        {'0'},
        {'/'},
        {'v'}, {'e'}, {'r'}, {'s'}, {'i'}, {'o'}, {'n'},
        {'space'},
        {'='},
        {'space'},
        {'2'},
        {'.'},
        {'0'},
        {'/'},
        {'g'},
        {'enter'},
      },
      filetype = 'conf',
    },
    {
      instruction = 'Add a new `log_level = info` line after every `version` line. Use '
        .. '`:g/^version/norm o log_level = info` — this finds each version line and adds '
        .. 'a new line below it.',
      initial_content = {
        '# app.conf',
        'version = 2.0',
        'port = 3000',
        '',
        '# db.conf',
        'version = 2.0',
        'host = localhost',
      },
      initial_cursor = { 1, 0 },
      par = 33,
      hints = {
        'Type `:g/^version/norm olog_level = info` and press Enter.',
        '`o` opens a new line below and enters insert mode; the text follows.',
        'But `:norm` does not process `<Esc>` — use `:g/^version/norm o log_level = info` (`:norm` auto-escapes at end).',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '# app.conf',
          'version = 2.0',
          'log_level = info',
          'port = 3000',
          '',
          '# db.conf',
          'version = 2.0',
          'log_level = info',
          'host = localhost',
        } },
      },
      expected_keystrokes = {
        {'shift', ';'},
        {'g'},
        {'/'},
        {'shift', '6'},
        {'v'}, {'e'}, {'r'}, {'s'}, {'i'}, {'o'}, {'n'},
        {'/'},
        {'n'}, {'o'}, {'r'}, {'m'},
        {'space'},
        {'o'},
        {'l'}, {'o'}, {'g'},
        {'shift', '-'},
        {'l'}, {'e'}, {'v'}, {'e'}, {'l'},
        {'space'},
        {'='},
        {'space'},
        {'i'}, {'n'}, {'f'}, {'o'},
        {'enter'},
      },
      filetype = 'conf',
    },
    {
      instruction = 'Comment out all lines containing "deprecated" by prepending `# `. '
        .. 'Use `:g/deprecated/norm I# ` to target only matching lines.',
      initial_content = {
        'max_connections = 100',
        'use_ssl = true',
        'old_auth = deprecated',
        'timeout = 30',
        'legacy_mode = deprecated',
        'log_level = info',
      },
      initial_cursor = { 1, 0 },
      par = 22,
      hints = {
        'Type `:g/deprecated/norm I# ` and press Enter.',
        '`:g` finds lines with "deprecated", `:norm I# ` prepends the comment marker.',
        'Only lines 3 and 5 are affected.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'max_connections = 100',
          'use_ssl = true',
          '# old_auth = deprecated',
          'timeout = 30',
          '# legacy_mode = deprecated',
          'log_level = info',
        } },
      },
      expected_keystrokes = {
        {'shift', ';'},
        {'g'},
        {'/'},
        {'d'}, {'e'}, {'p'}, {'r'}, {'e'}, {'c'}, {'a'}, {'t'}, {'e'}, {'d'},
        {'/'},
        {'n'}, {'o'}, {'r'}, {'m'},
        {'space'},
        {'shift', 'i'},
        {'shift', '3'},
        {'space'},
        {'enter'},
      },
      filetype = 'conf',
    },
    {
      instruction = 'This is the capstone. Perform a three-step transformation: '
        .. '1) `:%s/localhost/0.0.0.0/g` to change all hosts. '
        .. '2) `:g/^#/d` to remove all comment lines. '
        .. '3) `:sort` to alphabetize the remaining config entries.',
      initial_content = {
        '# Database settings',
        'db_host = localhost',
        '# Network settings',
        'bind = localhost',
        'port = 5432',
        '# Cache settings',
        'cache_host = localhost',
        'cache_ttl = 300',
      },
      initial_cursor = { 1, 0 },
      par = 38,
      hints = {
        'Run three commands in sequence.',
        'Step 1: `:%s/localhost/0.0.0.0/g` — change all hosts.',
        'Step 2: `:g/^#/d` — remove comment lines.',
        'Step 3: `:sort` — alphabetize.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'bind = 0.0.0.0',
          'cache_host = 0.0.0.0',
          'cache_ttl = 300',
          'db_host = 0.0.0.0',
          'port = 5432',
        } },
      },
      expected_keystrokes = {
        {'shift', ';'},
        {'shift', '5'},
        {'s'},
        {'/'},
        {'l'}, {'o'}, {'c'}, {'a'}, {'l'}, {'h'}, {'o'}, {'s'}, {'t'},
        {'/'},
        {'0'}, {'.'}, {'0'}, {'.'}, {'0'}, {'.'}, {'0'},
        {'/'},
        {'g'},
        {'enter'},
        {'shift', ';'},
        {'g'},
        {'/'},
        {'shift', '6'},
        {'shift', '3'},
        {'/'},
        {'d'},
        {'enter'},
        {'shift', ';'},
        {'s'}, {'o'}, {'r'}, {'t'},
        {'enter'},
      },
      filetype = 'conf',
    },
  },

  keys_introduced = { ':argdo', ':wn', '|' },
  xp_base = 160,

  summary = {
    text = 'Batch config editing is the Steel Belt capstone — combining `:g`, `:s`, `:norm`, '
      .. '`:sort`, ranges, and command chaining into real workflows. In production, '
      .. '`:argdo %s/old/new/ge | update` applies changes across files. `:g/pattern/norm {keys}` '
      .. 'adds or modifies lines by content. These Ex commands turn Vim into a text processing '
      .. 'powerhouse — faster than sed for interactive work, more powerful than any GUI editor.',
    key_takeaways = {
      '`:argdo %s/old/new/ge | update` — batch substitute and save across files',
      '`:g/pattern/norm o{text}` — add lines after every match',
      '`:g/pattern/norm I# ` — comment out matching lines',
      'Chain commands for multi-step transformations: substitute → filter → sort',
    },
    next_lesson = '10.1',
  },
}
