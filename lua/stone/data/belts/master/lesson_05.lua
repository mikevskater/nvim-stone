-- stone/data/belts/master/lesson_05.lua
-- Lesson 12.5: Git Integration

return {
  id = '12.5',
  belt = 12,
  lesson = 5,
  title = 'Git Integration',
  belt_name = 'master',
  estimated_minutes = 12,
  concepts = { 'git-conflict-resolution', 'git-commit-messages', 'git-diff-navigation', 'git-blame', 'git-hunk-staging' },

  intro = {
    text = 'Modern Vim workflows integrate tightly with Git through plugins like Fugitive and '
      .. 'Gitsigns. You can resolve merge conflicts, navigate diffs with `]c` and `[c`, write '
      .. 'well-formatted commit messages, and stage individual hunks — all without leaving your '
      .. 'editor. In these exercises you will practice editing the kinds of content that Git '
      .. 'workflows produce: conflict markers, commit messages, and diff output.',
    key_takeaways = {
      '`]c` and `[c` jump to next/previous change (diff hunk) in diff mode',
      'Merge conflict markers (`<<<<<<<`, `=======`, `>>>>>>>`) bracket conflicting sections',
      'Commit messages follow conventions: 50-char subject, blank line, wrapped body',
      '`:Gdiff` opens a side-by-side diff view of the current file against the index',
      'Hunk staging lets you commit individual changes, not just whole files',
    },
    demo = {
      description = 'Watch resolving a merge conflict by keeping one side and removing conflict markers.',
      keystrokes = { '/', '<', '<', '<', '<CR>', 'd', 'd', 'j', 'd', 'd', 'j', 'd', 'd', 'j', 'd', 'd' },
      initial_content = {
        'def get_timeout():',
        '<<<<<<< HEAD',
        '    return 30',
        '=======',
        '    return 60',
        '>>>>>>> feature/new-timeout',
        '',
      },
      initial_cursor = { 1, 0 },
    },
  },

  exercises = {
    {
      instruction = 'Resolve this merge conflict by keeping the incoming change (the "theirs" side, '
        .. 'after `=======`). Delete all conflict markers and the "ours" side so only the '
        .. 'incoming `import` statements remain alongside the existing code.',
      initial_content = {
        'import os',
        'import sys',
        '<<<<<<< HEAD',
        'import json',
        'import hashlib',
        '=======',
        'import yaml',
        'import toml',
        '>>>>>>> feature/config-format',
        '',
        'def load_config(path):',
        '    with open(path) as f:',
        '        return yaml.safe_load(f)',
      },
      initial_cursor = { 3, 0 },
      par = 8,
      hints = {
        'You need to delete lines 3-6 (HEAD marker, "ours" lines, and separator) and line 9 (closing marker).',
        'Use `4dd` to delete lines 3-6 in one shot, then `2jdd` to skip the two "theirs" lines and delete the closing marker.',
        'Or use `:g/^[<=>]\\{7\\}/d` to delete all conflict marker lines at once.',
      },
      validation = {
        {
          type = 'buffer_match',
          expected = {
            'import os',
            'import sys',
            'import yaml',
            'import toml',
            '',
            'def load_config(path):',
            '    with open(path) as f:',
            '        return yaml.safe_load(f)',
          },
        },
      },
      filetype = 'python',
    },
    {
      instruction = 'This merge conflict has overlapping function signatures. Resolve it by keeping '
        .. 'BOTH changes — the new parameter from HEAD and the type annotation from the feature '
        .. 'branch. Combine them into a single correct signature.',
      initial_content = {
        'class DatabasePool:',
        '<<<<<<< HEAD',
        '    def connect(self, host, port, timeout=30):',
        '=======',
        '    def connect(self, host: str, port: int):',
        '>>>>>>> feature/type-hints',
        '        self.connection = create_conn(host, port)',
        '        return self.connection',
      },
      initial_cursor = { 2, 0 },
      par = 30,
      hints = {
        'The final signature should be: `    def connect(self, host: str, port: int, timeout=30):`',
        'Keep the "ours" line (which has `timeout=30`) and edit it to add the type hints from "theirs".',
        'Delete markers: `dd` (HEAD), `jdd` (separator), `2dd` (theirs + closing). Then `k` to line 2, `fhea: str<Esc>fpea: int<Esc>`.',
      },
      validation = {
        {
          type = 'buffer_match',
          expected = {
            'class DatabasePool:',
            '    def connect(self, host: str, port: int, timeout=30):',
            '        self.connection = create_conn(host, port)',
            '        return self.connection',
          },
        },
      },
      filetype = 'python',
    },
    {
      instruction = 'This commit message has formatting issues. Fix three things: (1) Change '
        .. '`fixed` to `Fix` on line 1 (imperative mood). (2) Capitalize `the` to `The` at the '
        .. 'start of lines 3 and 4. The blank line between subject and body is already correct.',
      initial_content = {
        'fixed login failure on expired session tokens',
        '',
        'the refresh endpoint returned a 500 error when',
        'the client did not handle token expiry gracefully.',
      },
      initial_cursor = { 1, 0 },
      par = 12,
      hints = {
        'Use `cw` to change `fixed` to `Fix` on line 1.',
        'Jump to line 3 and use `gU` with a motion to capitalize the first letter: `~` toggles case of a single character.',
        '`cwFix<Esc>2j~j~` changes the verb to imperative and capitalizes both body lines.',
      },
      validation = {
        {
          type = 'buffer_match',
          expected = {
            'Fix login failure on expired session tokens',
            '',
            'The refresh endpoint returned a 500 error when',
            'The client did not handle token expiry gracefully.',
          },
        },
      },
      filetype = 'gitcommit',
    },
    {
      instruction = 'You are reviewing a unified diff. Remove the two lines that were added by '
        .. 'mistake (the debug print statements starting with `+    print("DEBUG`). Keep all '
        .. 'other diff lines intact, including the `+` prefixed lines that are legitimate additions.',
      initial_content = {
        '@@ -15,6 +15,10 @@ def process_order(order):',
        '     total = calculate_total(order.items)',
        '+    tax = total * order.tax_rate',
        '+    print("DEBUG: tax =", tax)',
        '+    shipping = get_shipping_cost(order.address)',
        '+    print("DEBUG: shipping =", shipping)',
        '+    order.final_total = total + tax + shipping',
        '     order.status = "processed"',
        '     return order',
      },
      initial_cursor = { 1, 0 },
      par = 7,
      hints = {
        'You need to delete lines 4 and 6 — the two debug print lines.',
        'Jump to line 4 with `4G`, delete with `dd`, then the next debug line is now line 5, so `jdd`.',
        'Or use `:g/DEBUG/d` to delete all lines containing "DEBUG" in one command.',
      },
      validation = {
        {
          type = 'buffer_match',
          expected = {
            '@@ -15,6 +15,10 @@ def process_order(order):',
            '     total = calculate_total(order.items)',
            '+    tax = total * order.tax_rate',
            '+    shipping = get_shipping_cost(order.address)',
            '+    order.final_total = total + tax + shipping',
            '     order.status = "processed"',
            '     return order',
          },
        },
      },
      filetype = 'diff',
    },
  },

  keys_introduced = { ']c', '[c', ':Gdiff', ':Gblame', ':g//d' },
  xp_base = 150,

  summary = {
    text = 'Git integration in Vim goes far beyond running shell commands. Resolving merge conflicts '
      .. 'is a core editing skill — recognizing the `<<<<<<<`, `=======`, and `>>>>>>>` markers and '
      .. 'surgically choosing (or combining) the right changes. Well-formatted commit messages with '
      .. 'a short subject line and wrapped body are a hallmark of professional workflows. The `:g` '
      .. 'command is particularly useful for cleaning up debug statements in diff reviews.',
    key_takeaways = {
      'Resolve conflicts by deleting markers and choosing/merging the right content',
      'Commit messages: imperative subject under 50 chars, blank line, wrapped body',
      '`]c` and `[c` navigate between diff hunks in diff mode',
      '`:g/pattern/d` efficiently removes all lines matching a pattern',
    },
    next_lesson = '12.6',
  },
}
