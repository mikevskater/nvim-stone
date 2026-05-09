-- stone/data/belts/steel/lesson_04.lua
-- Lesson 9.4: Read & Write — :r filename :r !command :w !command :saveas

return {
  id = '9.4',
  belt = 9,
  lesson = 4,
  title = 'Read & Write',
  belt_name = 'steel',
  estimated_minutes = 7,
  concepts = { 'read-file', 'read-command', 'write-command', 'write-range', 'saveas' },

  intro = {
    text = '`:r filename` reads a file and inserts its contents below the cursor. `:r !command` '
      .. 'inserts the output of a shell command. `:w filename` writes the current buffer to a file. '
      .. '`:w !command` pipes the buffer contents to a shell command as stdin. `:saveas filename` '
      .. 'saves the buffer to a new filename and switches to it. You can combine ranges with write: '
      .. '`:1,10w header.txt` writes only lines 1-10 to a file.',
    key_takeaways = {
      '`:r filename` inserts file contents below the cursor',
      '`:r !command` inserts shell command output below the cursor',
      '`:w filename` writes the buffer to a different file',
      '`:w !command` pipes buffer to a shell command as stdin',
      '`:saveas filename` saves to a new file and switches to it',
    },
    demo = {
      description = 'Watch the :r command inserting content into a buffer.',
      keystrokes = { ':', 'r', ' ', '!', 'e', 'c', 'h', 'o', ' ', 'h', 'e', 'l', 'l', 'o', '<CR>' },
      initial_content = {
        '-- File contents:',
        '-- (output will appear below)',
      },
      initial_cursor = { 2, 0 },
    },
  },

  exercises = {
    {
      instruction = 'This reference card has incorrect commands. Fix line 2: change `:read` to `:r`. '
        .. 'Fix line 3: change `:save` to `:w`. Fix line 4: change `:rename` to `:saveas`.',
      initial_content = {
        '-- Ex Read/Write Commands:',
        ':read file    -- insert file contents',
        ':save file    -- write buffer to file',
        ':rename file  -- save as new filename',
      },
      initial_cursor = { 2, 1 },
      par = 18,
      hints = {
        'Change the command name on each line to the correct short form.',
        'Line 2: `cw` then `r`. Line 3: `cw` then `w`. Line 4: `cw` then `saveas`.',
        'Move to the first word after `:` on each line and change it.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- Ex Read/Write Commands:',
          ':r file    -- insert file contents',
          ':w file    -- write buffer to file',
          ':saveas file  -- save as new filename',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'w'},
        {'r'},
        {'escape'},
        {'j'},
        {'c'}, {'w'},
        {'w'},
        {'escape'},
        {'j'},
        {'c'}, {'w'},
        {'s'}, {'a'}, {'v'}, {'e'}, {'a'}, {'s'},
        {'escape'},
      },
      filetype = 'vim',
    },
    {
      instruction = 'The comments describe what each command does, but the commands themselves are '
        .. 'wrong. Fix line 2: the command for reading shell output should be `:r !date` not `:! date`. '
        .. 'Fix line 3: piping to a command should be `:w !wc` not `:wc`.',
      initial_content = {
        '-- Shell integration via read/write:',
        ':! date       -- insert current date',
        ':wc           -- pipe buffer to wc (word count)',
        ':r !sort      -- insert sorted output',
      },
      initial_cursor = { 2, 0 },
      par = 16,
      hints = {
        'Line 2 should read `:r !date` (read from shell). Line 3 should read `:w !wc` (write to shell).',
        'Use `cf ` or `ct ` to change up to the space, then type the correct command.',
        'On line 2: position on `:`, change to `:r !date`. On line 3: change `:wc` to `:w !wc`.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- Shell integration via read/write:',
          ':r !date       -- insert current date',
          ':w !wc           -- pipe buffer to wc (word count)',
          ':r !sort      -- insert sorted output',
        } },
      },
      expected_keystrokes = {
        {'l'},
        {'r'}, {'r'},
        {'w'},
        {'i'},
        {'shift', '1'},
        {'escape'},
        {'j'},
        {'h'},
        {'i'},
        {'space'},
        {'shift', '1'},
        {'w'},
        {'escape'},
      },
      filetype = 'vim',
    },
    {
      instruction = 'Complete the Lua code by replacing each `TODO` with the correct Vim command '
        .. 'string. Line 2 should save to a backup file, line 3 should read from a template.',
      initial_content = {
        'local commands = {',
        '  backup = "TODO",      -- write buffer to backup.txt',
        '  template = "TODO",    -- read template.lua into buffer',
        '  rename = "TODO",      -- save as new_name.lua',
        '}',
      },
      initial_cursor = { 2, 13 },
      par = 36,
      hints = {
        'Line 2: `w backup.txt`. Line 3: `r template.lua`. Line 4: `saveas new_name.lua`.',
        'Use `ci"` to change inside quotes on each line.',
        'Position on the `TODO` inside quotes, `ci"`, type the command, `<Esc>`, move to next line.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local commands = {',
          '  backup = "w backup.txt",      -- write buffer to backup.txt',
          '  template = "r template.lua",    -- read template.lua into buffer',
          '  rename = "saveas new_name.lua",      -- save as new_name.lua',
          '}',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'i'}, {'shift', "'"},
        {'w'}, {'space'},
        {'b'}, {'a'}, {'c'}, {'k'}, {'u'}, {'p'},
        {'.'},
        {'t'}, {'x'}, {'t'},
        {'escape'},
        {'j'},
        {'c'}, {'i'}, {'shift', "'"},
        {'r'}, {'space'},
        {'t'}, {'e'}, {'m'}, {'p'}, {'l'}, {'a'}, {'t'}, {'e'},
        {'.'},
        {'l'}, {'u'}, {'a'},
        {'escape'},
        {'j'},
        {'c'}, {'i'}, {'shift', "'"},
        {'s'}, {'a'}, {'v'}, {'e'}, {'a'}, {'s'},
        {'space'},
        {'n'}, {'e'}, {'w'},
        {'shift', '-'},
        {'n'}, {'a'}, {'m'}, {'e'},
        {'.'},
        {'l'}, {'u'}, {'a'},
        {'escape'},
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { ':r', ':r !cmd', ':w filename', ':w !cmd', ':saveas' },
  xp_base = 120,

  summary = {
    text = '`:r` and `:w` are the read/write Swiss army knives. `:r file` pulls in file contents, '
      .. '`:r !cmd` pulls in command output. `:w file` saves to a file, `:w !cmd` pipes to a '
      .. 'command. `:saveas` saves and switches. Combined with ranges (`:1,10w extract.txt`), '
      .. 'these commands make Vim a powerful file-processing tool.',
    key_takeaways = {
      '`:r filename` inserts file below cursor; `:r !cmd` inserts command output',
      '`:w filename` writes buffer to file; `:w !cmd` pipes buffer to command',
      '`:saveas filename` saves to new file and switches to it',
      'Combine with ranges: `:1,10w extract.txt` writes only lines 1-10',
    },
    next_lesson = '9.5',
  },
}
