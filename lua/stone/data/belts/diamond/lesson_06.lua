-- stone/data/belts/diamond/lesson_06.lua
-- Lesson 11.6: Treesitter Motions

return {
  id = '11.6',
  belt = 11,
  lesson = 6,
  title = 'Treesitter Motions',
  belt_name = 'diamond',
  estimated_minutes = 8,
  concepts = { 'incremental-selection', 'node-motions', 'class-motions', 'function-motions' },

  intro = {
    text = 'Treesitter gives Neovim a real parse tree for your code, enabling motions that '
      .. 'understand syntax — not just text patterns. Incremental selection lets you expand or '
      .. 'shrink a visual selection by AST node: start at a variable, grow to the expression, '
      .. 'then the statement, then the function body. Node-based motions like `[c` / `]c` (class) '
      .. 'and `[f` / `]f` (function) jump between structural boundaries. These motions adapt '
      .. 'automatically to any language with a Treesitter grammar.',
    key_takeaways = {
      'Incremental selection expands/shrinks by AST node, not text',
      '`init_selection` starts a node-aware visual selection at cursor',
      '`node_incremental` / `node_decremental` grow or shrink the selection',
      '`[c` / `]c` jump to previous/next class, `[f` / `]f` to function starts',
      'Treesitter motions work across all languages with grammar support',
    },
    demo = {
      description = 'Watch incremental selection expand from a variable to its enclosing function.',
      keystrokes = { 'g', 'n', 'n', 'n' },
      initial_content = {
        'function calculate(items)',
        '  local total = 0',
        '  for _, item in ipairs(items) do',
        '    total = total + item.price',
        '  end',
        '  return total',
        'end',
      },
      initial_cursor = { 4, 20 },
    },
  },

  exercises = {
    {
      instruction = 'Write the Treesitter incremental selection configuration. Fill in the '
        .. 'keymaps table with `init_selection`, `node_incremental`, `node_decremental`, and '
        .. '`scope_incremental` using the keys shown in the comments.',
      initial_content = {
        'require("nvim-treesitter.configs").setup({',
        '  incremental_selection = {',
        '    enable = true,',
        '    keymaps = {',
        '      -- gnn to start, grn to grow, grm to shrink, grc for scope',
        '    },',
        '  },',
        '})',
      },
      initial_cursor = { 5, 0 },
      par = 101,
      hints = {
        'Use `cc` to change the comment line, then type the four assignments separated by `<CR>`.',
        'Line 1: `init_selection = "gnn",` then `<CR>` for each subsequent entry.',
        'The four entries are: `init_selection = "gnn"`, `node_incremental = "grn"`, `node_decremental = "grm"`, `scope_incremental = "grc"`.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'require("nvim-treesitter.configs").setup({',
          '  incremental_selection = {',
          '    enable = true,',
          '    keymaps = {',
          '      init_selection = "gnn",',
          '      node_incremental = "grn",',
          '      node_decremental = "grm",',
          '      scope_incremental = "grc",',
          '    },',
          '  },',
          '})',
        } },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Add Treesitter-based move configuration for function and class motions. '
        .. 'Complete the `goto_next_start` table with `]f` for `@function.outer` and '
        .. '`]c` for `@class.outer`.',
      initial_content = {
        'require("nvim-treesitter.configs").setup({',
        '  textobjects = {',
        '    move = {',
        '      enable = true,',
        '      set_jumps = true,',
        '      goto_next_start = {',
        '      },',
        '      goto_previous_start = {',
        '        ["[f"] = "@function.outer",',
        '        ["[c"] = "@class.outer",',
        '      },',
        '    },',
        '  },',
        '})',
      },
      initial_cursor = { 6, 0 },
      par = 58,
      hints = {
        'Position on line 6 and press `o` to open a new line inside the empty table.',
        'Type: `["]f"] = "@function.outer",` then `<CR>` for the next entry.',
        'Type: `["]c"] = "@class.outer",` then `<Esc>`. Match the 8-space indent of the block above.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'require("nvim-treesitter.configs").setup({',
          '  textobjects = {',
          '    move = {',
          '      enable = true,',
          '      set_jumps = true,',
          '      goto_next_start = {',
          '        ["]f"] = "@function.outer",',
          '        ["]c"] = "@class.outer",',
          '      },',
          '      goto_previous_start = {',
          '        ["[f"] = "@function.outer",',
          '        ["[c"] = "@class.outer",',
          '      },',
          '    },',
          '  },',
          '})',
        } },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Complete this Treesitter highlight and indent configuration by enabling both '
        .. 'modules. Change `false` to `true` for both `enable` fields.',
      initial_content = {
        'require("nvim-treesitter.configs").setup({',
        '  ensure_installed = { "lua", "python", "rust", "javascript" },',
        '  highlight = {',
        '    enable = false,',
        '    additional_vim_regex_highlighting = false,',
        '  },',
        '  indent = {',
        '    enable = false,',
        '  },',
        '})',
      },
      initial_cursor = { 4, 13 },
      par = 18,
      hints = {
        'With cursor on `false` in line 4, use `cwtrue<Esc>` to replace it.',
        'Navigate to line 8: `4j` then `Ff` to land on the `f` in `false`.',
        'Repeat `cwtrue<Esc>` to change the second `enable` — leave line 5\'s `false` unchanged.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'require("nvim-treesitter.configs").setup({',
          '  ensure_installed = { "lua", "python", "rust", "javascript" },',
          '  highlight = {',
          '    enable = true,',
          '    additional_vim_regex_highlighting = false,',
          '  },',
          '  indent = {',
          '    enable = true,',
          '  },',
          '})',
        } },
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { 'gnn', 'grn', 'grm', 'grc', ']f', '[f', ']c', '[c' },
  xp_base = 130,

  summary = {
    text = 'Treesitter motions replace regex-based navigation with syntax-aware movement. '
      .. 'Incremental selection uses the AST to grow and shrink selections by node scope. '
      .. 'Move motions like `]f` / `[f` and `]c` / `[c` jump between functions and classes '
      .. 'regardless of language. These motions are configured through nvim-treesitter\'s '
      .. '`incremental_selection` and `textobjects.move` modules, and they work for any '
      .. 'language with a Treesitter grammar installed.',
    key_takeaways = {
      'Incremental selection: `gnn` starts, `grn` grows, `grm` shrinks by AST node',
      '`]f` / `[f` jump to next/previous function, `]c` / `[c` for classes',
      'All motions configured via `nvim-treesitter.configs` setup tables',
      'Treesitter motions are language-agnostic — one config, all languages',
    },
    next_lesson = '11.7',
  },
}
