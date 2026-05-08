-- stone/engine/block.lua
-- Single-purpose: revert workspace buffer changes caused by incorrect
-- keystrokes when expected_keystrokes is active. On keyboard:miss, takes a
-- synchronous snapshot of the pre-key state (vim.on_key fires before Vim
-- processes the key, so the state at miss-emit time is still good) and
-- schedules a restore that runs once Vim has applied the offending key's
-- effect. Misses are still visualized + counted upstream — this only undoes
-- the buffer effect.
--
-- Design notes: an earlier version captured on every keyboard:hit and shared
-- a single `target` snapshot. That created a race — when a hit and a miss
-- fired close enough together that vim.schedule didn't drain between them,
-- the hit's deferred capture ran AFTER Vim processed the wrong key and
-- poisoned `target` with the bad state, so the restore reverted to the bad
-- state. Capturing synchronously at miss time, with a per-miss local
-- snapshot, eliminates that race entirely.
-- Dependencies: lib/events, lib/state (read-only)

local M = {}

---@class StoneBlockSnapshot
---@field lines string[]
---@field cursor integer[] {row, col}
---@field mode string vim.fn.mode() result, one of 'n','i','R','v','V','\22','no',...
---@field bufnr integer

---@type State?
local state_ref = nil

---@type function[]
local unsubs = {}

---@type boolean
local active = false

---@type boolean
---True between exercise:start and exercise:complete. Gates restore so a
---deferred callback queued by a wrong keystroke at the very end of an
---exercise doesn't fire during the post-completion free-play window.
local exercise_active = false

---@type boolean
---True from the moment a miss is detected until its scheduled restore has
---fired. Suppresses additional misses in the same restore window — without
---this, a chain of wrong keystrokes would each capture a progressively-worse
---state (each on_key sees the post-previous-wrong-key buffer because the
---earlier restore hasn't run yet) and the last restore would land on the
---worst snapshot. With the gate, only the first miss's pre-key snapshot is
---used, and the restore rolls back the entire run of wrong keystrokes.
local restore_pending = false

---Synchronously snapshot the workspace state at the call site. Called from
---inside the keyboard:miss handler so the snapshot reflects state BEFORE Vim
---has processed the wrong key (vim.on_key fires before key dispatch).
---@return StoneBlockSnapshot?
local function snapshot()
  if not state_ref then return nil end
  local bufnr = state_ref:get('session.workspace_buf')
  local winid = state_ref:get('session.workspace_win')
  if not bufnr or not vim.api.nvim_buf_is_valid(bufnr) then return nil end

  local cursor = { 1, 0 }
  if winid and vim.api.nvim_win_is_valid(winid) then
    local ok, c = pcall(vim.api.nvim_win_get_cursor, winid)
    if ok then cursor = c end
  end

  return {
    lines = vim.api.nvim_buf_get_lines(bufnr, 0, -1, false),
    cursor = cursor,
    mode = vim.fn.mode(),
    bufnr = bufnr,
  }
end

---Force out of insert/replace/visual/op-pending into normal mode, idempotently.
local function to_normal()
  local m = vim.fn.mode()
  if m == 'n' then return end
  if m:match('^[iR]') then
    pcall(vim.cmd, 'stopinsert')
    return
  end
  -- Visual / select / op-pending / cmdline: feedkeys Esc with 'nx' to flush
  pcall(vim.api.nvim_feedkeys,
    vim.api.nvim_replace_termcodes('<Esc>', true, false, true), 'nx', false)
end

---Apply a snapshot: force normal mode, set buffer lines, restore cursor,
---and re-enter insert/replace if the snapshot was in that mode. Operator-
---pending and visual modes are NOT re-entered — they're transient states
---the user re-creates with their next correct keystroke.
---@param snap StoneBlockSnapshot
local function apply(snap)
  if not snap then return end
  local bufnr = snap.bufnr
  if not vim.api.nvim_buf_is_valid(bufnr) then return end

  to_normal()

  pcall(vim.api.nvim_buf_set_lines, bufnr, 0, -1, false, snap.lines)

  local winid = state_ref and state_ref:get('session.workspace_win') or nil
  if winid and vim.api.nvim_win_is_valid(winid) then
    local row = math.max(1, math.min(snap.cursor[1], #snap.lines))
    local line = snap.lines[row] or ''
    local col = math.max(0, math.min(snap.cursor[2], #line))
    pcall(vim.api.nvim_win_set_cursor, winid, { row, col })
  end

  if snap.mode:match('^[iR]') then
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
  restore_pending = false

  table.insert(unsubs, events:on('exercise:start', function()
    exercise_active = true
    restore_pending = false
  end))

  -- Snapshot synchronously: the keyboard:miss event is dispatched from
  -- inside vim.on_key, BEFORE Vim has processed the offending key. The
  -- buffer/cursor/mode at this exact moment is the post-(last-correct-key)
  -- state — the state we want to restore to. Capturing here avoids any
  -- shared-mutable-target race with the deferred capture-on-hit that the
  -- previous design used.
  table.insert(unsubs, events:on('keyboard:miss', function()
    if not exercise_active or restore_pending then return end
    local snap = snapshot()
    if not snap then return end
    restore_pending = true
    vim.schedule(function()
      if exercise_active then apply(snap) end
      restore_pending = false
    end)
  end))

  table.insert(unsubs, events:on('exercise:complete', function()
    exercise_active = false
    restore_pending = false
  end))
end

---Stop the blocker and release subscriptions.
function M.stop()
  for _, fn in ipairs(unsubs) do
    if type(fn) == 'function' then pcall(fn) end
  end
  unsubs = {}
  state_ref = nil
  active = false
  exercise_active = false
  restore_pending = false
end

---@return boolean
function M.is_active() return active end

return M
