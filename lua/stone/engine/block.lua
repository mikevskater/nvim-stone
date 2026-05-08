-- stone/engine/block.lua
-- Single-purpose: revert workspace buffer changes caused by incorrect
-- keystrokes when expected_keystrokes is active. Maintains a "rollback
-- target" snapshot (lines + cursor + mode) anchored at exercise:start and
-- refreshed after each keyboard:hit. On keyboard:miss, schedules a restore
-- that runs after Vim has processed the offending key. Misses are still
-- visualized + counted upstream — this only undoes the buffer effect.
-- Dependencies: lib/events, lib/state (read-only)

local M = {}

---@class StoneBlockSnapshot
---@field lines string[]
---@field cursor integer[] {row, col}
---@field mode string vim.fn.mode() result, one of 'n','i','R','v','V','\22'
---@field bufnr integer

---@type StoneBlockSnapshot?
local target = nil

---@type State?
local state_ref = nil

---@type function[]
local unsubs = {}

---@type boolean
local active = false

---@type boolean
---True between exercise:start and exercise:complete. Gates capture/restore
---so deferred (vim.schedule) callbacks queued by a final correct keystroke
---don't run after the exercise finishes — that would leave a fresh target
---armed during the post-completion free-play window.
local exercise_active = false

---Capture the current workspace state as the new rollback target. Skips
---when no workspace buffer is registered or the buffer is invalid.
---@return boolean captured
local function capture()
  if not state_ref then return false end
  local bufnr = state_ref:get('session.workspace_buf')
  local winid = state_ref:get('session.workspace_win')
  if not bufnr or not vim.api.nvim_buf_is_valid(bufnr) then return false end

  local cursor = { 1, 0 }
  if winid and vim.api.nvim_win_is_valid(winid) then
    local ok, c = pcall(vim.api.nvim_win_get_cursor, winid)
    if ok then cursor = c end
  end

  target = {
    lines = vim.api.nvim_buf_get_lines(bufnr, 0, -1, false),
    cursor = cursor,
    mode = vim.fn.mode(),
    bufnr = bufnr,
  }
  return true
end

---Force out of insert/replace/visual into normal mode, idempotently.
local function to_normal()
  local m = vim.fn.mode()
  if m == 'n' then return end
  if m:match('^[iR]') then
    pcall(vim.cmd, 'stopinsert')
    return
  end
  -- Visual / select / cmdline-pending: feedkeys Esc with 'nx' to flush
  pcall(vim.api.nvim_feedkeys,
    vim.api.nvim_replace_termcodes('<Esc>', true, false, true), 'nx', false)
end

---Restore the buffer + cursor + mode from the current target snapshot.
local function restore()
  if not target then return end
  local bufnr = target.bufnr
  if not vim.api.nvim_buf_is_valid(bufnr) then return end

  to_normal()

  pcall(vim.api.nvim_buf_set_lines, bufnr, 0, -1, false, target.lines)

  local winid = state_ref and state_ref:get('session.workspace_win') or nil
  if winid and vim.api.nvim_win_is_valid(winid) then
    local row = math.max(1, math.min(target.cursor[1], #target.lines))
    local line = target.lines[row] or ''
    local col = math.max(0, math.min(target.cursor[2], #line))
    pcall(vim.api.nvim_win_set_cursor, winid, { row, col })
  end

  -- Re-enter the snapshot mode if it was insert; visual is not restored
  -- because re-establishing the selection is fragile and the user's next
  -- correct keystroke usually re-enters the desired mode anyway.
  if target.mode:match('^[iR]') then
    pcall(vim.cmd, 'startinsert')
  end
end

---Start the blocker. Idempotent — calling twice is a no-op.
---@param events EventBus
---@param state State
function M.start(events, state)
  if active then return end
  active = true
  state_ref = state
  target = nil

  -- Anchor on exercise start: this is the canonical "user is at a valid
  -- starting point" moment.
  table.insert(unsubs, events:on('exercise:start', function()
    exercise_active = true
    -- Defer one tick so the workspace's initial_content has settled before
    -- we snapshot.
    vim.schedule(function()
      if exercise_active then capture() end
    end)
  end))

  -- After a correct keystroke, the post-key buffer state is the new valid
  -- rollback target. Defer until vim has actually processed the key.
  table.insert(unsubs, events:on('keyboard:hit', function()
    vim.schedule(function()
      if exercise_active then capture() end
    end)
  end))

  -- On a wrong keystroke, schedule a revert. Vim processes the key after
  -- on_key returns; vim.schedule queues our restore for the following tick,
  -- so by then any buffer effect of the wrong key is in place and gets
  -- overwritten by the snapshot.
  table.insert(unsubs, events:on('keyboard:miss', function()
    vim.schedule(function()
      if exercise_active then restore() end
    end)
  end))

  -- Once the exercise completes, blocking is no longer wanted — the user
  -- may want to experiment freely before advancing.
  table.insert(unsubs, events:on('exercise:complete', function()
    exercise_active = false
    target = nil
  end))
end

---Stop the blocker and release subscriptions.
function M.stop()
  for _, fn in ipairs(unsubs) do
    if type(fn) == 'function' then pcall(fn) end
  end
  unsubs = {}
  target = nil
  state_ref = nil
  active = false
  exercise_active = false
end

---@return boolean
function M.is_active() return active end

return M
