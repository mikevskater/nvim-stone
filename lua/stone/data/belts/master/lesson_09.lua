-- stone/data/belts/master/lesson_09.lua
-- Lesson 12.9: Session Management

return {
  id = '12.9',
  belt = 12,
  lesson = 9,
  title = 'Session Management',
  belt_name = 'master',
  estimated_minutes = 8,
  concepts = { 'mksession', 'source-session', 'mksession-bang', 'sessionoptions', 'persistent-workspaces' },

  intro = {
    text = 'Vim sessions capture your entire workspace state — open buffers, window layout, tab '
      .. 'pages, cursor positions, and working directory — into a Vimscript file that can be '
      .. 'sourced later to restore everything. `:mksession` creates a session file, '
      .. '`:mksession!` overwrites an existing one, and `:source Session.vim` restores it. '
      .. 'The `sessionoptions` setting controls exactly what gets saved. By combining sessions '
      .. 'with a simple naming convention or auto-save hooks, you get persistent workspaces '
      .. 'that survive restarts — a built-in project management system.',
    key_takeaways = {
      '`:mksession` saves the current workspace to `Session.vim`',
      '`:mksession! ~/sessions/project.vim` overwrites a named session file',
      '`:source ~/sessions/project.vim` restores a saved session',
      '`set sessionoptions=buffers,curdir,tabpages,winsize` controls what is saved',
      'Auto-save sessions with `autocmd VimLeavePre` for seamless persistence',
    },
    demo = {
      description = 'Watch `:mksession! ~/.vim/sessions/myproject.vim` save a workspace session.',
      keystrokes = { ':', 'm', 'k', 's', 'e', 's', 's', 'i', 'o', 'n', '!', ' ',
        '~', '/', '.', 'v', 'i', 'm', '/', 's', 'e', 's', 's', 'i', 'o', 'n', 's', '/',
        'm', 'y', 'p', 'r', 'o', 'j', 'e', 'c', 't', '.', 'v', 'i', 'm', '<CR>' },
      initial_content = {
        '-- Project: myproject',
        '-- Files open: main.lua, config.lua, utils.lua',
        '-- Layout: 2 vertical splits + 1 horizontal',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'Configure `sessionoptions` to save buffers, current directory, tab pages, '
        .. 'window sizes, and terminal windows. Replace the TODO with the correct `set` command.',
      initial_content = {
        '" Session configuration',
        '" Control what :mksession saves',
        '" TODO: set sessionoptions',
        '',
        '" Recommended: exclude "options" to avoid saving mappings/settings',
        '" that should come from your vimrc instead.',
      },
      initial_cursor = { 3, 0 },
      par = 55,
      hints = {
        'Use `cc` to replace the TODO line.',
        'Type: `set sessionoptions=buffers,curdir,tabpages,winsize,terminal`',
        'Each option is comma-separated with no spaces.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          '" Session configuration',
          '" Control what :mksession saves',
          'set sessionoptions=buffers,curdir,tabpages,winsize,terminal',
          '',
          '" Recommended: exclude "options" to avoid saving mappings/settings',
          '" that should come from your vimrc instead.',
        } },
      },
      filetype = 'vim',
    },
    {
      instruction = 'Write a Lua function that saves a session on exit and restores it on startup. '
        .. 'Complete the two `vim.cmd` calls with the correct session commands.',
      initial_content = {
        'local session_file = vim.fn.stdpath("data") .. "/session.vim"',
        '',
        '-- Auto-save session before quitting',
        'vim.api.nvim_create_autocmd("VimLeavePre", {',
        '  callback = function()',
        '    vim.cmd("SAVE_CMD")',
        '  end,',
        '})',
        '',
        '-- Restore session on startup (if session file exists)',
        'vim.api.nvim_create_autocmd("VimEnter", {',
        '  callback = function()',
        '    if vim.fn.filereadable(session_file) == 1 then',
        '      vim.cmd("RESTORE_CMD")',
        '    end',
        '  end,',
        '})',
      },
      initial_cursor = { 6, 13 },
      par = 72,
      hints = {
        'Use `ci(` to change everything inside the parentheses — this avoids quote-matching issues.',
        'On line 6, `ci(` selects `"SAVE_CMD"`. Type `"mksession! " .. session_file` then `<Esc>`.',
        'Navigate to line 14 and repeat with `ci(`. Type `"source " .. session_file` then `<Esc>`.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local session_file = vim.fn.stdpath("data") .. "/session.vim"',
          '',
          '-- Auto-save session before quitting',
          'vim.api.nvim_create_autocmd("VimLeavePre", {',
          '  callback = function()',
          '    vim.cmd("mksession! " .. session_file)',
          '  end,',
          '})',
          '',
          '-- Restore session on startup (if session file exists)',
          'vim.api.nvim_create_autocmd("VimEnter", {',
          '  callback = function()',
          '    if vim.fn.filereadable(session_file) == 1 then',
          '      vim.cmd("source " .. session_file)',
          '    end',
          '  end,',
          '})',
        } },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Create keymaps for session management: `<leader>ss` saves the session, '
        .. '`<leader>sr` restores it, and `<leader>sd` deletes the session file. Replace '
        .. 'the three TODO lines.',
      initial_content = {
        'local session_dir = vim.fn.stdpath("data") .. "/sessions/"',
        'local session_path = session_dir .. "default.vim"',
        '',
        '-- Ensure session directory exists',
        'vim.fn.mkdir(session_dir, "p")',
        '',
        '-- TODO: keymap to save session',
        '-- TODO: keymap to restore session',
        '-- TODO: keymap to delete session file',
      },
      initial_cursor = { 7, 0 },
      par = 130,
      hints = {
        'Use `cc` on each TODO line to replace it.',
        'Line 7: `vim.keymap.set("n", "<leader>ss", function() vim.cmd("mksession! " .. session_path) end)`',
        'Line 8: `vim.keymap.set("n", "<leader>sr", function() vim.cmd("source " .. session_path) end)`',
        'Line 9: `vim.keymap.set("n", "<leader>sd", function() os.remove(session_path) end)`',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local session_dir = vim.fn.stdpath("data") .. "/sessions/"',
          'local session_path = session_dir .. "default.vim"',
          '',
          '-- Ensure session directory exists',
          'vim.fn.mkdir(session_dir, "p")',
          '',
          'vim.keymap.set("n", "<leader>ss", function() vim.cmd("mksession! " .. session_path) end)',
          'vim.keymap.set("n", "<leader>sr", function() vim.cmd("source " .. session_path) end)',
          'vim.keymap.set("n", "<leader>sd", function() os.remove(session_path) end)',
        } },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Complete the project-aware session manager that uses the git root as the '
        .. 'session name. Fill in the function body to compute the session file path and save.',
      initial_content = {
        'local M = {}',
        '',
        'function M.save_project_session()',
        '  local git_root = vim.fn.systemlist("git rev-parse --show-toplevel")[1]',
        '  if not git_root then return end',
        '',
        '  local session_dir = vim.fn.stdpath("data") .. "/sessions"',
        '  vim.fn.mkdir(session_dir, "p")',
        '',
        '  -- Convert path to safe filename: /home/user/project -> home-user-project',
        '  local name = "REPLACE_GSUB"',
        '  local path = session_dir .. "/" .. name .. ".vim"',
        '',
        '  vim.cmd("REPLACE_MKSESSION")',
        '  vim.notify("Session saved: " .. name)',
        'end',
        '',
        'return M',
      },
      initial_cursor = { 11, 16 },
      par = 78,
      hints = {
        'For the gsub line, use `ca"` to change around the quotes (removes `"REPLACE_GSUB"` including quotes).',
        'Type: `git_root:gsub("[/\\\\]", "-"):sub(2)` — this converts path separators to dashes.',
        'For the mksession line, use `ci(` to change inside parentheses. Type: `"mksession! " .. path`.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'local M = {}',
          '',
          'function M.save_project_session()',
          '  local git_root = vim.fn.systemlist("git rev-parse --show-toplevel")[1]',
          '  if not git_root then return end',
          '',
          '  local session_dir = vim.fn.stdpath("data") .. "/sessions"',
          '  vim.fn.mkdir(session_dir, "p")',
          '',
          '  -- Convert path to safe filename: /home/user/project -> home-user-project',
          '  local name = git_root:gsub("[/\\\\]", "-"):sub(2)',
          '  local path = session_dir .. "/" .. name .. ".vim"',
          '',
          '  vim.cmd("mksession! " .. path)',
          '  vim.notify("Session saved: " .. name)',
          'end',
          '',
          'return M',
        } },
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { ':mksession', ':mksession!', ':source', 'sessionoptions' },
  xp_base = 140,

  summary = {
    text = 'Vim sessions provide persistent workspaces using only built-in commands. `:mksession` '
      .. 'captures your entire layout, buffers, and cursor positions into a Vimscript file; '
      .. '`:source` restores it all. The `sessionoptions` setting lets you control exactly '
      .. 'what gets saved — excluding `options` is recommended so your vimrc stays authoritative. '
      .. 'Combined with `VimLeavePre` autocmds, keymaps, and project-aware naming (using the '
      .. 'git root), sessions become a seamless workspace persistence layer that requires '
      .. 'no plugins.',
    key_takeaways = {
      '`:mksession!` saves (overwriting) to a session file; `:source` restores it',
      '`sessionoptions` controls what is persisted — keep it lean',
      '`VimLeavePre` autocmd enables auto-save on quit',
      'Use git root or project name for per-project session files',
    },
    next_lesson = '12.10',
  },
}
