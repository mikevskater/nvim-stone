-- stone/data/belts/master/lesson_08.lua
-- Lesson 12.8: Snippet & Template Patterns

return {
  id = '12.8',
  belt = 12,
  lesson = 8,
  title = 'Snippet & Template Patterns',
  belt_name = 'master',
  estimated_minutes = 9,
  concepts = { 'iabbrev', 'register-snippets', 'read-command', 'template-files', 'abbreviation-management' },

  intro = {
    text = 'Vim provides three built-in mechanisms for inserting boilerplate without plugins. '
      .. '`iabbrev` defines insert-mode abbreviations that expand when you type a trigger word '
      .. 'followed by a space or punctuation. Named registers (`"a` through `"z`) can store '
      .. 'reusable code snippets — yank a block into `"ay` and paste it anywhere with `"ap`. '
      .. 'The `:read` command inserts the contents of a file at the cursor position, perfect for '
      .. 'license headers, boilerplate templates, and skeleton files. Together these give you a '
      .. 'lightweight snippet system using only built-in Vim features.',
    key_takeaways = {
      '`iabbrev teh the` auto-corrects typos as you type',
      '`iabbrev @@ your@email.com` creates quick expansions for common text',
      '`"ayy` yanks a line into register `a`; `"ap` pastes it',
      '`:read template.py` inserts a file at the cursor line',
      '`:0read header.txt` inserts at the top of the buffer',
    },
    demo = {
      description = 'Watch `:iabbrev fn function` create an abbreviation, then type `fn ` to expand it.',
      keystrokes = { ':', 'i', 'a', 'b', 'b', 'r', 'e', 'v', ' ', 'f', 'n', ' ',
        'f', 'u', 'n', 'c', 't', 'i', 'o', 'n', '<CR>' },
      initial_content = {
        '-- Type fn followed by a space to expand:',
        '',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'Create three `iabbrev` definitions: `@@` expands to `dev@acmecorp.io`, '
        .. '`ccopy` expands to `Copyright (c) 2024 Acme Corp.`, and `teh` corrects to `the`. '
        .. 'Replace the TODO comments with the abbreviation commands.',
      initial_content = {
        '" Abbreviation definitions for vimrc',
        '" Email shortcut',
        '" TODO: iabbrev for @@',
        '" Copyright shortcut',
        '" TODO: iabbrev for ccopy',
        '" Typo correction',
        '" TODO: iabbrev for teh',
      },
      initial_cursor = { 3, 0 },
      par = 110,
      hints = {
        'Use `cc` on each TODO line to replace it with the abbreviation.',
        'Line 3: `iabbrev @@ dev@acmecorp.io`',
        'Line 5: `iabbrev ccopy Copyright (c) 2024 Acme Corp.`',
        'Line 7: `iabbrev teh the`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '" Abbreviation definitions for vimrc',
          '" Email shortcut',
          'iabbrev @@ dev@acmecorp.io',
          '" Copyright shortcut',
          'iabbrev ccopy Copyright (c) 2024 Acme Corp.',
          '" Typo correction',
          'iabbrev teh the',
        } },
      },
      filetype = 'vim',
    },
    {
      instruction = 'Write a Lua configuration that sets up register-based snippets. Store a '
        .. 'function template in register `f` and a module header in register `m`. Complete '
        .. 'the `vim.fn.setreg` calls.',
      initial_content = {
        '-- Register-based snippet storage',
        'local function setup_snippets()',
        '  -- Store function template in register f',
        '  vim.fn.setreg("f", "REPLACE_FUNC")',
        '',
        '  -- Store module header in register m',
        '  vim.fn.setreg("m", "REPLACE_MOD")',
        'end',
        '',
        '-- Usage: In insert mode, type Ctrl-R f to paste the function template',
        '-- Usage: In normal mode, type "mp to paste the module header',
      },
      initial_cursor = { 4, 22 },
      par = 90,
      hints = {
        'Position on `REPLACE_FUNC` and use `ci"` to change inside the quotes.',
        'Type a function template like: `local function name()\\nend`',
        'Then navigate to `REPLACE_MOD` and use `ci"` again.',
        'Type a module header like: `local M = {}\\nreturn M`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- Register-based snippet storage',
          'local function setup_snippets()',
          '  -- Store function template in register f',
          '  vim.fn.setreg("f", "local function name()\\nend")',
          '',
          '  -- Store module header in register m',
          '  vim.fn.setreg("m", "local M = {}\\nreturn M")',
          'end',
          '',
          '-- Usage: In insert mode, type Ctrl-R f to paste the function template',
          '-- Usage: In normal mode, type "mp to paste the module header',
        } },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Complete the template loading script. Add a `:0read` command to insert '
        .. 'the license header at the top, and a `:read` command to insert the skeleton at '
        .. 'line 4. Replace each TODO with the correct `:read` command.',
      initial_content = {
        '" Template file insertion commands',
        '" Insert license at top of file:',
        '" TODO: read license header',
        '" Insert skeleton at line 4:',
        '" TODO: read skeleton',
        '',
        '" Available templates:',
        '"   ~/.vim/templates/license.txt',
        '"   ~/.vim/templates/skeleton.py',
      },
      initial_cursor = { 3, 0 },
      par = 68,
      hints = {
        'Use `cc` on line 3 and type: `:0read ~/.vim/templates/license.txt`',
        'The `:0read` inserts before line 1, placing content at the very top.',
        'Use `cc` on line 5 and type: `:4read ~/.vim/templates/skeleton.py`',
        '`:4read` inserts after line 4.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '" Template file insertion commands',
          '" Insert license at top of file:',
          ':0read ~/.vim/templates/license.txt',
          '" Insert skeleton at line 4:',
          ':4read ~/.vim/templates/skeleton.py',
          '',
          '" Available templates:',
          '"   ~/.vim/templates/license.txt',
          '"   ~/.vim/templates/skeleton.py',
        } },
      },
      filetype = 'vim',
    },
    {
      instruction = 'Create an autocommand that reads a Python template file whenever a new '
        .. '`.py` file is created. Complete the `autocmd` line and add an `iabbrev` for a '
        .. 'main guard. Replace both TODO lines.',
      initial_content = {
        '" Auto-template for new Python files',
        '" TODO: autocmd for new .py files',
        '',
        '" Quick expansion for Python main guard',
        '" TODO: iabbrev for pymain',
      },
      initial_cursor = { 2, 0 },
      par = 95,
      hints = {
        'Use `cc` on line 2 and type: `autocmd BufNewFile *.py 0read ~/.vim/templates/skeleton.py`',
        'Use `cc` on line 5 and type: `iabbrev pymain if __name__ == "__main__":`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '" Auto-template for new Python files',
          'autocmd BufNewFile *.py 0read ~/.vim/templates/skeleton.py',
          '',
          '" Quick expansion for Python main guard',
          'iabbrev pymain if __name__ == "__main__":',
        } },
      },
      filetype = 'vim',
    },
  },

  keys_introduced = { ':iabbrev', ':read', ':0read', 'setreg', '<C-r>{reg}' },
  xp_base = 145,

  summary = {
    text = 'Vim\'s built-in snippet tools — abbreviations, registers, and `:read` — provide a '
      .. 'lightweight template system with no plugins required. `iabbrev` handles typo correction '
      .. 'and short expansions that trigger automatically as you type. Named registers store '
      .. 'multi-line snippets accessible via `Ctrl-R {reg}` in insert mode or `"{reg}p` in normal '
      .. 'mode. The `:read` command inserts file contents at any position, and combined with '
      .. '`autocmd BufNewFile`, it creates automatic skeleton files for new buffers. These '
      .. 'primitives compose naturally with Vim\'s other features.',
    key_takeaways = {
      '`iabbrev` expands trigger words in insert mode — great for typos and boilerplate',
      'Named registers (`"a`-`"z`) serve as persistent snippet storage',
      '`:read file` inserts at cursor; `:0read file` inserts at the top',
      '`autocmd BufNewFile *.ext 0read template` auto-populates new files',
    },
    next_lesson = '12.9',
  },
}
