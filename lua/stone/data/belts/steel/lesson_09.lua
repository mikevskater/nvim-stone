-- stone/data/belts/steel/lesson_09.lua
-- Lesson 9.9: User Commands — :command

return {
  id = '9.9',
  belt = 9,
  lesson = 9,
  title = 'User Commands',
  belt_name = 'steel',
  estimated_minutes = 7,
  concepts = { 'user-command', 'command-define', 'command-args', 'command-bang', 'command-range' },

  intro = {
    text = '`:command` lets you define custom Ex commands. The syntax is '
      .. '`:command {name} {definition}`. Command names must start with an uppercase letter. '
      .. 'For example, `:command W w` creates a `:W` command that saves. Add `-nargs=1` for '
      .. 'one argument, `-nargs=*` for any number. Use `<args>` in the definition to reference '
      .. 'the arguments. `-bang` allows a `!` suffix. `-range` accepts a line range. '
      .. '`:delcommand {name}` removes a user command.',
    key_takeaways = {
      '`:command Name definition` creates a custom Ex command',
      'Command names must start with an uppercase letter',
      '`-nargs=0|1|*|+|?` controls how many arguments the command accepts',
      '`<args>` in the definition is replaced by the user\'s arguments',
      '`-bang` allows `:Name!` syntax; `-range` allows `:{range}Name`',
    },
    demo = {
      description = 'Watch a custom command being defined and used.',
      keystrokes = { ':', 'c', 'o', 'm', 'm', 'a', 'n', 'd', ' ', 'W', ' ', 'w', '<CR>' },
      initial_content = {
        '-- Custom commands extend Vim',
        '-- with your own shortcuts.',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'Fix the user command definitions. Line 2: the command name `clear` should '
        .. 'be `Clear` (must start uppercase). Line 3: `RELOAD` should use `source %` not '
        .. '`load %`. Line 4: the flag `-args=1` should be `-nargs=1`.',
      initial_content = {
        '-- User command definitions:',
        ':command clear %d',
        ':command Reload load %',
        ':command -args=1 Find /\\<<args>\\>/',
      },
      initial_cursor = { 2, 9 },
      par = 18,
      hints = {
        'Line 2: capitalize `clear` to `Clear`. Line 3: change `load` to `source`. Line 4: change `-args` to `-nargs`.',
        'Use `cw` or `r` to make each change.',
        'Position on the word to change and use `cw` to replace it.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- User command definitions:',
          ':command Clear %d',
          ':command Reload source %',
          ':command -nargs=1 Find /\\<<args>\\>/',
        } },
      },
      expected_keystrokes = {
        {'r'}, {'shift', 'c'},
        {'j'},
        {'w'},
        {'c'}, {'w'},
        {'s'}, {'o'}, {'u'}, {'r'}, {'c'}, {'e'},
        {'escape'},
        {'j'},
        {'shift', 'f'}, {'-'},
        {'l'},
        {'i'},
        {'n'},
        {'escape'},
      },
      filetype = 'vim',
    },
    {
      instruction = 'Complete these Lua command definitions by replacing each `TODO` with the '
        .. 'correct Vim command string. Line 3: save and quit. Line 4: delete all lines.',
      initial_content = {
        'vim.api.nvim_create_user_command("WQ", function()',
        '  vim.cmd("TODO")',
        'end, {})',
        '',
        'vim.api.nvim_create_user_command("ClearAll", function()',
        '  vim.cmd("TODO")',
        'end, {})',
      },
      initial_cursor = { 2, 12 },
      par = 16,
      hints = {
        'Line 2: `wq` (write and quit). Line 6: `%d` (delete all lines).',
        'Use `ci"` to change inside quotes on each TODO.',
        'Position on the `TODO` inside quotes, `ci"`, type the command, `<Esc>`.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'vim.api.nvim_create_user_command("WQ", function()',
          '  vim.cmd("wq")',
          'end, {})',
          '',
          'vim.api.nvim_create_user_command("ClearAll", function()',
          '  vim.cmd("%d")',
          'end, {})',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'i'}, {'shift', "'"},
        {'w'}, {'q'},
        {'escape'},
        {'4'}, {'j'},
        {'c'}, {'i'}, {'shift', "'"},
        {'shift', '5'}, {'d'},
        {'escape'},
      },
      filetype = 'lua',
    },
    {
      instruction = 'Match each command definition with its purpose. Fix the comments on lines '
        .. '2-4 by replacing each `???` with the correct description: "strip trailing whitespace", '
        .. '"toggle line numbers", "yank entire file".',
      initial_content = {
        '-- Custom commands:',
        ':command StripTrail %s/\\s\\+$//e  -- ???',
        ':command ToggleNum set nu!         -- ???',
        ':command YankAll %y+               -- ???',
      },
      initial_cursor = { 2, 36 },
      par = 36,
      hints = {
        'Line 2: `%s/\\s\\+$//e` removes trailing whitespace → "strip trailing whitespace".',
        'Line 3: `set nu!` toggles numbers → "toggle line numbers".',
        'Line 4: `%y+` yanks all to clipboard → "yank entire file".',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- Custom commands:',
          ':command StripTrail %s/\\s\\+$//e  -- strip trailing whitespace',
          ':command ToggleNum set nu!         -- toggle line numbers',
          ':command YankAll %y+               -- yank entire file',
        } },
      },
      expected_keystrokes = {
        {'c'}, {'w'},
        {'s'}, {'t'}, {'r'}, {'i'}, {'p'},
        {'space'},
        {'t'}, {'r'}, {'a'}, {'i'}, {'l'}, {'i'}, {'n'}, {'g'},
        {'space'},
        {'w'}, {'h'}, {'i'}, {'t'}, {'e'}, {'s'}, {'p'}, {'a'}, {'c'}, {'e'},
        {'escape'},
        {'j'},
        {'c'}, {'i'}, {'w'},
        {'t'}, {'o'}, {'g'}, {'g'}, {'l'}, {'e'},
        {'space'},
        {'l'}, {'i'}, {'n'}, {'e'},
        {'space'},
        {'n'}, {'u'}, {'m'}, {'b'}, {'e'}, {'r'}, {'s'},
        {'escape'},
        {'j'},
        {'c'}, {'i'}, {'w'},
        {'y'}, {'a'}, {'n'}, {'k'},
        {'space'},
        {'e'}, {'n'}, {'t'}, {'i'}, {'r'}, {'e'},
        {'space'},
        {'f'}, {'i'}, {'l'}, {'e'},
        {'escape'},
      },
      filetype = 'vim',
    },
  },

  keys_introduced = { ':command', ':delcommand' },
  xp_base = 120,

  summary = {
    text = 'User commands let you extend Vim with your own `:Name` commands. They must start '
      .. 'with an uppercase letter and can accept arguments, ranges, and bang modifiers. '
      .. 'Common uses: shortcuts for multi-step operations (`:WQ` for `:wq`), project-specific '
      .. 'commands, and workflow automation. In Neovim Lua, use `vim.api.nvim_create_user_command()` '
      .. 'for the same functionality.',
    key_takeaways = {
      '`:command Name definition` creates a custom command (name must be Uppercase)',
      '`-nargs=1` accepts one argument; `<args>` references it in the definition',
      '`-bang` allows `!` suffix; `-range` allows line ranges',
      '`:delcommand Name` removes the command',
    },
    next_lesson = '9.10',
  },
}
