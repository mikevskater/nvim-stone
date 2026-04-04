-- stone/data/belts/diamond/lesson_07.lua
-- Lesson 11.7: Treesitter Text Objects

return {
  id = '11.7',
  belt = 11,
  lesson = 7,
  title = 'Treesitter Text Objects',
  belt_name = 'diamond',
  estimated_minutes = 8,
  concepts = { 'function-textobj', 'class-textobj', 'parameter-textobj', 'custom-captures' },

  intro = {
    text = 'Treesitter text objects extend Vim\'s built-in text objects (`iw`, `ap`, etc.) with '
      .. 'syntax-aware selections. `af` / `if` select around/inside a function, `ac` / `ic` select '
      .. 'around/inside a class, and `aa` / `ia` select around/inside a parameter. These are powered '
      .. 'by `nvim-treesitter-textobjects` and use capture names like `@function.outer`, '
      .. '`@function.inner`, `@class.outer`, `@class.inner`, and `@parameter.inner`. You can combine '
      .. 'them with any operator: `daf` deletes a function, `vic` selects inside a class, `cia` '
      .. 'changes a parameter.',
    key_takeaways = {
      '`af` / `if` select around/inside a function (`@function.outer` / `@function.inner`)',
      '`ac` / `ic` select around/inside a class (`@class.outer` / `@class.inner`)',
      '`aa` / `ia` select around/inside a parameter (`@parameter.inner`)',
      'Combine with operators: `daf` deletes a function, `cia` changes a parameter',
      'Configured via `textobjects.select` in nvim-treesitter setup',
    },
    demo = {
      description = 'Watch `daf` delete an entire function using Treesitter text objects.',
      keystrokes = { 'd', 'a', 'f' },
      initial_content = {
        'local function helper()',
        '  return 42',
        'end',
        '',
        'local function main()',
        '  print(helper())',
        'end',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'Configure Treesitter text object selection. Fill in the `select` keymaps table '
        .. 'with `af`, `if`, `ac`, `ic`, and `aa` mapped to their corresponding captures.',
      initial_content = {
        'require("nvim-treesitter.configs").setup({',
        '  textobjects = {',
        '    select = {',
        '      enable = true,',
        '      lookahead = true,',
        '      keymaps = {',
        '        -- TODO: add function, class, and parameter text objects',
        '      },',
        '    },',
        '  },',
        '})',
      },
      initial_cursor = { 7, 0 },
      par = 140,
      hints = {
        'Use `cc` to replace the comment, then type each entry separated by `<CR>`.',
        'Entries: `["af"] = "@function.outer",`, `["if"] = "@function.inner",`, `["ac"] = "@class.outer",`',
        'Continue: `["ic"] = "@class.inner",`, `["aa"] = "@parameter.inner",` then `<Esc>`.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'require("nvim-treesitter.configs").setup({',
          '  textobjects = {',
          '    select = {',
          '      enable = true,',
          '      lookahead = true,',
          '      keymaps = {',
          '        ["af"] = "@function.outer",',
          '        ["if"] = "@function.inner",',
          '        ["ac"] = "@class.outer",',
          '        ["ic"] = "@class.inner",',
          '        ["aa"] = "@parameter.inner",',
          '      },',
          '    },',
          '  },',
          '})',
        } },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Add swap configuration so that `<leader>s` swaps the current parameter with '
        .. 'the next one, and `<leader>S` swaps with the previous one. Complete the `swap` and '
        .. '`swap_previous` tables.',
      initial_content = {
        'require("nvim-treesitter.configs").setup({',
        '  textobjects = {',
        '    swap = {',
        '      enable = true,',
        '      swap_next = {',
        '      },',
        '      swap_previous = {',
        '      },',
        '    },',
        '  },',
        '})',
      },
      initial_cursor = { 5, 0 },
      par = 78,
      hints = {
        'Position on line 5 (`swap_next = {`) and press `o` to add a line inside.',
        'Type: `["<leader>s"] = "@parameter.inner",` then `<Esc>`.',
        'Navigate to `swap_previous = {` (now line 8), press `o`, and type: `["<leader>S"] = "@parameter.inner",` then `<Esc>`.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'require("nvim-treesitter.configs").setup({',
          '  textobjects = {',
          '    swap = {',
          '      enable = true,',
          '      swap_next = {',
          '        ["<leader>s"] = "@parameter.inner",',
          '      },',
          '      swap_previous = {',
          '        ["<leader>S"] = "@parameter.inner",',
          '      },',
          '    },',
          '  },',
          '})',
        } },
      },
      filetype = 'lua',
    },
    {
      instruction = 'Configure text object selection with `lookahead` enabled and add an '
        .. '`include_surrounding_whitespace` option set to `true`. Also add a `selection_modes` '
        .. 'table that maps `@function.outer` to linewise mode (`"V"`).',
      initial_content = {
        'require("nvim-treesitter.configs").setup({',
        '  textobjects = {',
        '    select = {',
        '      enable = true,',
        '      lookahead = false,',
        '    },',
        '  },',
        '})',
      },
      initial_cursor = { 5, 18 },
      par = 97,
      hints = {
        'With cursor on `false`, use `cwtrue<Esc>` to change it to `true`.',
        'Then `o` to add a new line: `include_surrounding_whitespace = true,`.',
        'Press `<CR>` and add: `selection_modes = { ["@function.outer"] = "V" },` then `<Esc>`.',
      },
      validation = {
        { type = 'buffer_match', expected = {
          'require("nvim-treesitter.configs").setup({',
          '  textobjects = {',
          '    select = {',
          '      enable = true,',
          '      lookahead = true,',
          '      include_surrounding_whitespace = true,',
          '      selection_modes = { ["@function.outer"] = "V" },',
          '    },',
          '  },',
          '})',
        } },
      },
      filetype = 'lua',
    },
  },

  keys_introduced = { 'af', 'if', 'ac', 'ic', 'aa', 'ia', 'daf', 'cia' },
  xp_base = 130,

  summary = {
    text = 'Treesitter text objects bring syntax awareness to Vim\'s operator-motion model. '
      .. '`af` / `if` operate on functions, `ac` / `ic` on classes, and `aa` / `ia` on parameters '
      .. '— all using the real parse tree rather than regex heuristics. The swap module lets you '
      .. 'reorder parameters with a single keystroke. With `lookahead`, `selection_modes`, and '
      .. '`include_surrounding_whitespace`, you can fine-tune how selections behave. These text '
      .. 'objects work with every operator (`d`, `c`, `y`, `v`) just like built-in ones.',
    key_takeaways = {
      '`af`/`if` for functions, `ac`/`ic` for classes, `aa`/`ia` for parameters',
      'Swap module: `<leader>s` / `<leader>S` reorder parameters',
      '`lookahead = true` selects the nearest node ahead when cursor is not inside one',
      '`selection_modes` controls linewise vs charwise selection per capture',
    },
    next_lesson = '11.8',
  },
}
