-- stone/data/belts/master/lesson_14.lua
-- Lesson 12.14: The Final Challenge (Capstone)

return {
  id = '12.14',
  belt = 12,
  lesson = 14,
  title = 'The Final Challenge',
  belt_name = 'master',
  estimated_minutes = 15,
  concepts = { 'navigation-mastery', 'search-replace-mastery', 'automation-mastery', 'neovim-config-mastery' },

  timed_challenge = {
    time_limit = 600,
    warn_threshold = 0.5,
    critical_threshold = 0.2,
    expire_action = 'penalty',
  },

  intro = {
    text = 'This is it. The Final Challenge. Every belt, every lesson, every keystroke has led to '
      .. 'this moment. In four exercises you will prove mastery across the entire curriculum: precise '
      .. 'navigation and text objects from the White through Blue belts, search-replace and register '
      .. 'work from the Green and Purple belts, advanced editing and automation from the Red through '
      .. 'Black belts, and Neovim-specific configuration from the Diamond and Master belts. '
      .. 'Hints are available but minimal — you have all the skills. Trust your muscle memory, '
      .. 'compose your edits, and finish what you started.',
    key_takeaways = {
      'Navigation + text objects: the foundation of every edit (Belts 1-4)',
      'Search/replace + registers: finding and transforming text at scale (Belts 5-6)',
      'Advanced editing + automation: macros, global commands, and Ex mode (Belts 7-10)',
      'Neovim-specific + config: the Lua API, autocommands, and plugin patterns (Belts 11-12)',
      'Mastery means composing all of these fluently without pausing to think',
    },
    demo = {
      description = 'Watch a rapid sequence combining navigation, text objects, and operators.',
      keystrokes = { 'c', 'i', '{', 'r', 'e', 't', 'u', 'r', 'n', ' ', 'n', 'i', 'l', '<Esc>' },
      initial_content = {
        'function fallback()',
        '  error("not implemented")',
        'end',
      },
      initial_cursor = { 2, 2 },
    },
  },

  exercises = {
    -- Exercise 1: Navigation + Text Objects (Belts 1-4)
    {
      instruction = 'Restructure this function using navigation and text objects. '
        .. 'You need to: (1) delete the entire body of the `calculate` function (the three lines '
        .. 'inside the braces on lines 2-4) and replace them with a single `return a * b + c;` line. '
        .. 'Use `ci{` to change inside braces, then type the replacement. The result should have '
        .. 'the return statement indented with 4 spaces inside the braces.',
      initial_content = {
        'fn calculate(a: f64, b: f64, c: f64) -> f64 {',
        '    let intermediate = a * b;',
        '    let result = intermediate + c;',
        '    result',
        '}',
        '',
        'fn validate(input: &str) -> bool {',
        '    !input.is_empty() && input.len() < 256',
        '}',
      },
      initial_cursor = { 2, 4 },
      par = 22,
      time_par = 120,
      hints = {
        'Position your cursor inside the braces of `calculate` and use `ci{` to change the entire body.',
        'Type the new return statement with proper indentation.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'fn calculate(a: f64, b: f64, c: f64) -> f64 {',
          '    return a * b + c;',
          '}',
          '',
          'fn validate(input: &str) -> bool {',
          '    !input.is_empty() && input.len() < 256',
          '}',
        } },
      },
      filetype = 'rust',
    },
    -- Exercise 2: Search/Replace + Registers (Belts 5-6)
    {
      instruction = 'This Python file has inconsistent naming. Use a substitution command to rename '
        .. 'all occurrences of `user_name` to `username` throughout the file. Use `:%s/user_name/'
        .. 'username/g` to perform the global replacement.',
      initial_content = {
        'class UserProfile:',
        '    def __init__(self, user_name: str, email: str):',
        '        self.user_name = user_name',
        '        self.email = email',
        '',
        '    def display(self) -> str:',
        '        return f"User: {self.user_name} <{self.email}>"',
        '',
        '    def update_name(self, user_name: str) -> None:',
        '        if not user_name:',
        '            raise ValueError("user_name cannot be empty")',
        '        self.user_name = user_name',
        '',
        '    @staticmethod',
        '    def validate_user_name(user_name: str) -> bool:',
        '        return len(user_name) >= 3 and user_name.isalnum()',
      },
      initial_cursor = { 1, 0 },
      par = 25,
      time_par = 120,
      hints = {
        '`:%s/old/new/g` replaces all occurrences in the file.',
        'The `%` means every line, the `g` flag means every match on each line.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'class UserProfile:',
          '    def __init__(self, username: str, email: str):',
          '        self.username = username',
          '        self.email = email',
          '',
          '    def display(self) -> str:',
          '        return f"User: {self.username} <{self.email}>"',
          '',
          '    def update_name(self, username: str) -> None:',
          '        if not username:',
          '            raise ValueError("username cannot be empty")',
          '        self.username = username',
          '',
          '    @staticmethod',
          '    def validate_username(username: str) -> bool:',
          '        return len(username) >= 3 and username.isalnum()',
        } },
      },
      filetype = 'python',
    },
    -- Exercise 3: Advanced Editing + Automation (Belts 7-10)
    {
      instruction = 'This configuration has four server entries that all need the same two options '
        .. 'added. Use a macro or any advanced technique to add `"timeout": 30,` as line 4 and '
        .. '`"retry": true,` as line 5 inside the first server block (between `"port": 8080,` and '
        .. '`"host": "10.0.0.1"`), then repeat the same insertion inside the other three server '
        .. 'blocks. Each block should get the two new lines with 6-space indentation after its '
        .. '`"port"` line.',
      initial_content = {
        '{',
        '  "servers": [',
        '    {',
        '      "port": 8080,',
        '      "host": "10.0.0.1"',
        '    },',
        '    {',
        '      "port": 8081,',
        '      "host": "10.0.0.2"',
        '    },',
        '    {',
        '      "port": 8082,',
        '      "host": "10.0.0.3"',
        '    },',
        '    {',
        '      "port": 8083,',
        '      "host": "10.0.0.4"',
        '    }',
        '  ]',
        '}',
      },
      initial_cursor = { 4, 0 },
      par = 52,
      time_par = 180,
      hints = {
        'Record a macro: `qa` to start, add the two lines after the "port" line, move to the next block, `q` to stop.',
        'Replay with `3@a` to apply to the remaining three blocks.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '{',
          '  "servers": [',
          '    {',
          '      "port": 8080,',
          '      "timeout": 30,',
          '      "retry": true,',
          '      "host": "10.0.0.1"',
          '    },',
          '    {',
          '      "port": 8081,',
          '      "timeout": 30,',
          '      "retry": true,',
          '      "host": "10.0.0.2"',
          '    },',
          '    {',
          '      "port": 8082,',
          '      "timeout": 30,',
          '      "retry": true,',
          '      "host": "10.0.0.3"',
          '    },',
          '    {',
          '      "port": 8083,',
          '      "timeout": 30,',
          '      "retry": true,',
          '      "host": "10.0.0.4"',
          '    }',
          '  ]',
          '}',
        } },
      },
      filetype = 'json',
    },
    -- Exercise 4: Neovim-specific + Config (Belts 11-12)
    {
      instruction = 'Complete this Neovim plugin initialization. Replace the `-- TODO` on line 10 '
        .. 'with: `vim.keymap.set("n", "<leader>fg", builtin.live_grep, { desc = "Live grep" })` '
        .. 'to add the live grep keymap. Then replace the `-- TODO` on line 14 with: '
        .. '`vim.api.nvim_create_autocmd("BufWritePre", {` to start the format-on-save autocommand. '
        .. 'Finally, replace the `-- TODO` on line 15 with: '
        .. '`  callback = function() vim.lsp.buf.format({ async = false }) end,` to define the '
        .. 'formatting callback.',
      initial_content = {
        '-- Final configuration: keymaps and autocommands',
        'local builtin = require("telescope.builtin")',
        '',
        '-- Telescope keymaps',
        'vim.keymap.set("n", "<leader>ff", builtin.find_files, { desc = "Find files" })',
        'vim.keymap.set("n", "<leader>fb", builtin.buffers, { desc = "Find buffers" })',
        'vim.keymap.set("n", "<leader>fh", builtin.help_tags, { desc = "Help tags" })',
        '',
        '-- Grep keymap',
        '-- TODO: add live_grep keymap with <leader>fg',
        '',
        '-- Format on save',
        'local fmt_group = vim.api.nvim_create_augroup("FormatOnSave", { clear = true })',
        '-- TODO: create BufWritePre autocommand',
        '-- TODO: add format callback',
        '  group = fmt_group,',
        '})',
      },
      initial_cursor = { 10, 0 },
      par = 200,
      time_par = 180,
      hints = {
        'Use `cc` to replace each TODO line with the correct code.',
        '`vim.keymap.set` takes mode, lhs, rhs, and an options table.',
        '`vim.api.nvim_create_autocmd` takes an event string and an options table.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '-- Final configuration: keymaps and autocommands',
          'local builtin = require("telescope.builtin")',
          '',
          '-- Telescope keymaps',
          'vim.keymap.set("n", "<leader>ff", builtin.find_files, { desc = "Find files" })',
          'vim.keymap.set("n", "<leader>fb", builtin.buffers, { desc = "Find buffers" })',
          'vim.keymap.set("n", "<leader>fh", builtin.help_tags, { desc = "Help tags" })',
          '',
          '-- Grep keymap',
          'vim.keymap.set("n", "<leader>fg", builtin.live_grep, { desc = "Live grep" })',
          '',
          '-- Format on save',
          'local fmt_group = vim.api.nvim_create_augroup("FormatOnSave", { clear = true })',
          'vim.api.nvim_create_autocmd("BufWritePre", {',
          '  callback = function() vim.lsp.buf.format({ async = false }) end,',
          '  group = fmt_group,',
          '})',
        } },
      },
      filetype = 'lua',
    },
  },

  keys_introduced = {},
  xp_base = 170,

  summary = {
    text = 'Congratulations. You have completed The Final Challenge and earned the Master Belt. '
      .. 'From your first `hjkl` movements to composing operators with text objects, from basic '
      .. 'search to global substitutions, from recording macros to writing Neovim configuration '
      .. 'in Lua -- you have traveled the entire path. The 152 lessons across 12 belts were not '
      .. 'about memorizing commands. They were about building a vocabulary of editing primitives '
      .. 'that you can compose into any edit you can imagine. You are no longer learning Vim. '
      .. 'You are thinking in Vim. Go build something amazing.',
    key_takeaways = {
      'Navigation and text objects are the foundation -- every advanced technique builds on them',
      'Search, replace, and registers let you transform text at any scale',
      'Macros, global commands, and Ex mode automate repetitive work',
      'Neovim\'s Lua API turns your editor into a programmable platform',
      'Mastery is not knowing every command -- it is composing the right ones without thinking',
    },
    next_lesson = nil,
  },
}
