-- stone/ui/workspace.lua
-- Single-purpose: workspace pane setup and status rendering.
-- Dependencies: nvim-float, lib/events

local M = {}

---@type integer? namespace for status virtual text
local ns = nil

---@type integer? namespace for exercise hint extmarks
local hint_ns = nil

-- ---------------------------------------------------------------------------
-- Exercise hint highlighting
-- ---------------------------------------------------------------------------

---Normalize initial_content into a flat list of strings.
---@param content string|string[]|nil
---@return string[]
local function normalize_lines(content)
  if not content then return { '' } end
  if type(content) == 'string' then
    return vim.split(content, '\n', { plain = true })
  end
  return content
end

---Highlight the target position for a cursor_position validation.
---@param buf integer
---@param target table { row: integer?, col: integer? }
local function apply_cursor_target(buf, target)
  local row = (target.row or 1) - 1 -- 0-indexed
  local line_count = vim.api.nvim_buf_line_count(buf)
  if row >= line_count then return end

  if target.col then
    local line = vim.api.nvim_buf_get_lines(buf, row, row + 1, false)[1] or ''
    if target.col < #line then
      vim.api.nvim_buf_set_extmark(buf, hint_ns, row, target.col, {
        end_col = target.col + 1,
        hl_group = 'StoneHintTarget',
      })
    else
      -- Column is at or past end of line — highlight the full line instead
      vim.api.nvim_buf_set_extmark(buf, hint_ns, row, 0, {
        line_hl_group = 'StoneHintTarget',
      })
    end
  else
    vim.api.nvim_buf_set_extmark(buf, hint_ns, row, 0, {
      line_hl_group = 'StoneHintTarget',
    })
  end
end

---Find character-level differences between two strings and highlight them.
---@param buf integer
---@param row integer 0-indexed
---@param initial string
---@param expected string
local function highlight_char_diff(buf, row, initial, expected)
  if #initial <= #expected then
    -- Expected is same length or longer (insertion/change) — highlight where
    -- initial characters diverge from expected.
    for i = 1, #initial do
      local ic = initial:sub(i, i)
      local ec = (i <= #expected) and expected:sub(i, i) or nil
      if ic ~= ec then
        vim.api.nvim_buf_set_extmark(buf, hint_ns, row, i - 1, {
          end_col = i,
          hl_group = 'StoneHintChange',
        })
      end
    end
  else
    -- Initial is longer than expected (characters being deleted).
    -- Find the extra characters by comparing from both ends.
    local extra = #initial - #expected
    -- Scan forward to find where they first diverge
    local prefix = 0
    while prefix < #expected and initial:sub(prefix + 1, prefix + 1) == expected:sub(prefix + 1, prefix + 1) do
      prefix = prefix + 1
    end
    -- Highlight the extra/wrong characters starting at the divergence point
    local hl_end = prefix + extra
    if hl_end > #initial then hl_end = #initial end
    if prefix < #initial then
      vim.api.nvim_buf_set_extmark(buf, hint_ns, row, prefix, {
        end_col = hl_end,
        hl_group = 'StoneHintChange',
      })
    end
  end
end

---Compare initial and expected buffers and apply delete/change highlights.
---@param buf integer
---@param initial string[]
---@param expected string[]
local function apply_buffer_hints(buf, initial, expected)
  -- Two-pointer walk: match initial lines against expected lines.
  -- Lines in initial that don't appear in expected are deletions;
  -- lines that exist in both positions but differ are changes.
  local ei = 1 -- index into expected
  for ii = 1, #initial do
    if ei <= #expected and initial[ii] == expected[ei] then
      -- Lines match — advance both
      ei = ei + 1
    else
      -- Check whether this initial line is absent from expected
      -- (i.e. deleting it would re-align the sequences).
      local is_delete = false
      if #initial > #expected then
        -- More initial lines than expected — check if skipping this line
        -- brings us back into alignment.
        local next_initial = (ii < #initial) and initial[ii + 1] or nil
        if next_initial and ei <= #expected and next_initial == expected[ei] then
          is_delete = true
        elseif ei > #expected then
          -- Past end of expected — remaining initial lines are all deletes
          is_delete = true
        end
      end

      if is_delete then
        -- Whole-line deletion highlight
        vim.api.nvim_buf_set_extmark(buf, hint_ns, ii - 1, 0, {
          line_hl_group = 'StoneHintDelete',
          end_row = ii - 1,
        })
      elseif ei <= #expected then
        -- Lines exist at same position but differ — character-level change
        highlight_char_diff(buf, ii - 1, initial[ii], expected[ei])
        ei = ei + 1
      end
    end
  end
end

---Analyze exercise validations and apply hint highlights to the workspace buffer.
---@param buf integer
---@param exercise table
local function apply_exercise_hints(buf, exercise)
  if not hint_ns then
    hint_ns = vim.api.nvim_create_namespace('stone_exercise_hints')
  end
  vim.api.nvim_buf_clear_namespace(buf, hint_ns, 0, -1)

  if not exercise.validation then return end

  local initial = normalize_lines(exercise.initial_content)

  for _, v in ipairs(exercise.validation) do
    if v.type == 'cursor_position' and v.expected then
      apply_cursor_target(buf, v.expected)
    elseif v.type == 'buffer_match' and v.expected then
      apply_buffer_hints(buf, initial, v.expected)
    end
  end
end

-- ---------------------------------------------------------------------------
-- Public API
-- ---------------------------------------------------------------------------

---Set up the workspace buffer with initial content for an exercise.
---@param state State
---@param exercise table exercise definition with initial_content
function M.setup_exercise(state, exercise)
  local workspace_buf = state:get('session.workspace_buf')
  if not workspace_buf or not vim.api.nvim_buf_is_valid(workspace_buf) then
    return
  end

  -- Make buffer modifiable and set content
  vim.api.nvim_buf_set_option(workspace_buf, 'modifiable', true)

  local initial_lines = normalize_lines(exercise.initial_content)

  vim.api.nvim_buf_set_lines(workspace_buf, 0, -1, false, initial_lines)

  -- Set cursor to initial position if specified
  local workspace_win = state:get('session.workspace_win')
  if workspace_win and vim.api.nvim_win_is_valid(workspace_win) then
    local cursor = exercise.initial_cursor or { 1, 0 }
    pcall(vim.api.nvim_win_set_cursor, workspace_win, cursor)
  end

  -- Set filetype (reset to empty if not specified, so previous exercise's filetype doesn't bleed)
  vim.api.nvim_buf_set_option(workspace_buf, 'filetype', exercise.filetype or '')

  -- Disable all auto-indentation AFTER setting filetype (ftplugins may set indentexpr/cindent).
  -- This ensures exercises behave identically regardless of user config.
  vim.api.nvim_buf_set_option(workspace_buf, 'autoindent', false)
  vim.api.nvim_buf_set_option(workspace_buf, 'smartindent', false)
  vim.api.nvim_buf_set_option(workspace_buf, 'cindent', false)
  vim.api.nvim_buf_set_option(workspace_buf, 'indentexpr', '')

  -- Disable diagnostics so LSP errors from mock content don't distract
  vim.diagnostic.enable(false, { bufnr = workspace_buf })

  -- Apply visual hints based on validation targets
  apply_exercise_hints(workspace_buf, exercise)
end

---Update the status virtual text on the workspace buffer.
---@param state State
---@param info table { keystrokes: integer, par: integer?, elapsed: integer?, countdown: integer?, urgency: string? }
function M.update_status(state, info)
  local workspace_buf = state:get('session.workspace_buf')
  if not workspace_buf or not vim.api.nvim_buf_is_valid(workspace_buf) then
    return
  end

  if not ns then
    ns = vim.api.nvim_create_namespace('stone_workspace_status')
  end

  -- Clear previous status
  vim.api.nvim_buf_clear_namespace(workspace_buf, ns, 0, -1)

  -- Build status chunks
  local chunks = {
    { string.format(' Keystrokes: %d', info.keystrokes), 'StoneKeystroke' },
  }
  if info.par then
    table.insert(chunks, { string.format('  Par: %d', info.par), 'StoneTimer' })
  end

  if info.countdown then
    -- Timed challenge mode: show countdown with urgency coloring
    local timer_hl = 'StoneTimer'
    if info.urgency == 'critical' then
      timer_hl = 'StoneTimerCritical'
    elseif info.urgency == 'warn' then
      timer_hl = 'StoneTimerWarn'
    end
    local minutes = math.floor(info.countdown / 60)
    local seconds = info.countdown % 60
    table.insert(chunks, { string.format('  %d:%02d', minutes, seconds), timer_hl })
  elseif info.elapsed then
    table.insert(chunks, { string.format('  Time: %ds', info.elapsed), 'StoneTimer' })
  end

  -- Place as virtual text on line 0
  vim.api.nvim_buf_set_extmark(workspace_buf, ns, 0, 0, {
    virt_text = chunks,
    virt_text_pos = 'right_align',
  })
end

---@type integer? namespace for flash extmarks (separate from status)
local flash_ns = nil

---@type integer? timer handle for clearing flash
local flash_timer = nil

---Show success feedback on the workspace with auto-clear.
---@param state State
function M.show_success(state)
  local workspace_buf = state:get('session.workspace_buf')
  if not workspace_buf or not vim.api.nvim_buf_is_valid(workspace_buf) then
    return
  end

  if not flash_ns then
    flash_ns = vim.api.nvim_create_namespace('stone_workspace_flash')
  end

  -- Clear any previous flash and exercise hints (no longer needed on success)
  vim.api.nvim_buf_clear_namespace(workspace_buf, flash_ns, 0, -1)
  if hint_ns then
    vim.api.nvim_buf_clear_namespace(workspace_buf, hint_ns, 0, -1)
  end
  if flash_timer then
    vim.fn.timer_stop(flash_timer)
    flash_timer = nil
  end

  local line_count = vim.api.nvim_buf_line_count(workspace_buf)
  vim.api.nvim_buf_set_extmark(workspace_buf, flash_ns, math.max(0, line_count - 1), 0, {
    virt_text = { { ' ✓ Correct!', 'StoneSuccess' } },
    virt_text_pos = 'eol',
  })

  -- Highlight all lines briefly with success
  for i = 0, line_count - 1 do
    vim.api.nvim_buf_set_extmark(workspace_buf, flash_ns, i, 0, {
      line_hl_group = 'StoneSuccessFlash',
    })
  end

  -- Clear the line highlight after 400ms (keep the checkmark)
  flash_timer = vim.fn.timer_start(400, function()
    vim.schedule(function()
      if workspace_buf and vim.api.nvim_buf_is_valid(workspace_buf) and flash_ns then
        vim.api.nvim_buf_clear_namespace(workspace_buf, flash_ns, 0, -1)
        -- Re-add just the checkmark without line highlight
        local lc = vim.api.nvim_buf_line_count(workspace_buf)
        vim.api.nvim_buf_set_extmark(workspace_buf, flash_ns, math.max(0, lc - 1), 0, {
          virt_text = { { ' ✓ Correct!', 'StoneSuccess' } },
          virt_text_pos = 'eol',
        })
      end
    end)
    flash_timer = nil
  end)
end

---Show error feedback flash on the workspace (brief red flash).
---@param state State
function M.show_error(state)
  local workspace_buf = state:get('session.workspace_buf')
  if not workspace_buf or not vim.api.nvim_buf_is_valid(workspace_buf) then
    return
  end

  if not flash_ns then
    flash_ns = vim.api.nvim_create_namespace('stone_workspace_flash')
  end

  -- Clear any previous flash
  vim.api.nvim_buf_clear_namespace(workspace_buf, flash_ns, 0, -1)
  if flash_timer then
    vim.fn.timer_stop(flash_timer)
    flash_timer = nil
  end

  local line_count = vim.api.nvim_buf_line_count(workspace_buf)

  -- Highlight all lines with error flash
  for i = 0, line_count - 1 do
    vim.api.nvim_buf_set_extmark(workspace_buf, flash_ns, i, 0, {
      line_hl_group = 'StoneErrorFlash',
    })
  end

  -- Clear after 300ms
  flash_timer = vim.fn.timer_start(300, function()
    vim.schedule(function()
      if workspace_buf and vim.api.nvim_buf_is_valid(workspace_buf) and flash_ns then
        vim.api.nvim_buf_clear_namespace(workspace_buf, flash_ns, 0, -1)
      end
    end)
    flash_timer = nil
  end)
end

---Clear all workspace status virtual text.
---@param state State
function M.clear_status(state)
  local workspace_buf = state:get('session.workspace_buf')
  if not workspace_buf or not vim.api.nvim_buf_is_valid(workspace_buf) then
    return
  end

  if ns then
    vim.api.nvim_buf_clear_namespace(workspace_buf, ns, 0, -1)
  end
end

return M
