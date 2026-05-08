-- tests/unit/block_spec.lua
-- Covers stone/engine/block.lua: ensures wrong keystrokes are reverted from
-- the workspace buffer using the synchronous-snapshot-on-miss design.
-- Specifically guards against the race where rapid hit+miss sequences would
-- previously poison a shared target with the post-miss bad state.

local block = require('stone.engine.block')
local EventBus = require('stone.lib.events')
local State = require('stone.lib.state')

---Create a fresh workspace buffer wired into state and return the deps.
local function fresh_setup(initial_lines, cursor)
  local events = EventBus.new()
  local state = State.new()

  local bufnr = vim.api.nvim_create_buf(false, true)
  vim.api.nvim_buf_set_lines(bufnr, 0, -1, false, initial_lines or { 'hello world' })
  local winid = vim.api.nvim_get_current_win()
  vim.api.nvim_win_set_buf(winid, bufnr)
  vim.api.nvim_win_set_cursor(winid, cursor or { 1, 0 })

  state:set('session.workspace_buf', bufnr)
  state:set('session.workspace_win', winid)
  state:set('session.tab', vim.api.nvim_get_current_tabpage())
  state:set('session.active', true)

  return events, state, bufnr, winid
end

---Pump pending vim.schedule callbacks.
local function pump()
  vim.wait(50, function() return false end)
end

describe('engine.block', function()
  before_each(function()
    block.stop()
  end)

  after_each(function()
    block.stop()
  end)

  it('does nothing on hit alone', function()
    local events, state, bufnr = fresh_setup({ 'hello world' })
    block.start(events, state)
    events:emit('exercise:start', {})
    pump()

    events:emit('keyboard:hit', { key = 'h' })
    pump()

    -- Buffer untouched (block doesn't proactively modify on hit)
    assert.same({ 'hello world' }, vim.api.nvim_buf_get_lines(bufnr, 0, -1, false))
  end)

  it('reverts buffer mutation on miss', function()
    local events, state, bufnr = fresh_setup({ 'hello world' })
    block.start(events, state)
    events:emit('exercise:start', {})
    pump()

    -- Synchronously: emit miss FIRST (this is when block snapshots the
    -- "good" pre-key state), THEN mutate the buffer to simulate Vim
    -- processing the wrong key.
    events:emit('keyboard:miss', { expected = { 'h' }, actual = 'X' })
    vim.api.nvim_buf_set_lines(bufnr, 0, -1, false, { 'corrupted!!' })
    pump()

    assert.same({ 'hello world' }, vim.api.nvim_buf_get_lines(bufnr, 0, -1, false))
  end)

  it('survives a rapid hit-then-miss without target poisoning', function()
    -- Regression: previous design captured on hit (deferred) and restored
    -- on miss (deferred). When both fired in the same scheduler drain, the
    -- hit's capture saw the post-miss bad state and target was poisoned —
    -- restore became a no-op.
    local events, state, bufnr = fresh_setup({ 'hello world' })
    block.start(events, state)
    events:emit('exercise:start', {})
    pump()

    -- Simulate fast typing: hit, then miss, then Vim mutates buffer to bad
    -- state, all before vim.schedule drains.
    events:emit('keyboard:hit', { key = 'h' })
    events:emit('keyboard:miss', { expected = { 'e' }, actual = 'Z' })
    vim.api.nvim_buf_set_lines(bufnr, 0, -1, false, { 'BAD STATE' })
    pump()

    assert.same({ 'hello world' }, vim.api.nvim_buf_get_lines(bufnr, 0, -1, false))
  end)

  it('chained misses restore once to the pre-first-miss state', function()
    -- Two consecutive wrong keystrokes should not double-restore — the
    -- second miss arrives with a now-bad pre-key snapshot. The
    -- restore_pending gate suppresses it so only the first miss's good
    -- snapshot is used.
    local events, state, bufnr = fresh_setup({ 'hello world' })
    block.start(events, state)
    events:emit('exercise:start', {})
    pump()

    events:emit('keyboard:miss', { expected = { 'h' }, actual = 'X' })
    -- Vim processes X — buffer becomes bad
    vim.api.nvim_buf_set_lines(bufnr, 0, -1, false, { 'BAD1' })
    -- Second miss arrives BEFORE the first restore drains
    events:emit('keyboard:miss', { expected = { 'h' }, actual = 'Y' })
    vim.api.nvim_buf_set_lines(bufnr, 0, -1, false, { 'BAD2' })
    pump()

    assert.same({ 'hello world' }, vim.api.nvim_buf_get_lines(bufnr, 0, -1, false))
  end)

  it('does not restore after exercise:complete', function()
    local events, state, bufnr = fresh_setup({ 'hello world' })
    block.start(events, state)
    events:emit('exercise:start', {})
    pump()
    events:emit('exercise:complete', {})

    events:emit('keyboard:miss', { expected = { 'h' }, actual = 'X' })
    vim.api.nvim_buf_set_lines(bufnr, 0, -1, false, { 'free play' })
    pump()

    -- Free play preserved — block.lua should not interfere post-completion
    assert.same({ 'free play' }, vim.api.nvim_buf_get_lines(bufnr, 0, -1, false))
  end)

  it('preserves cursor on restore', function()
    local events, state, bufnr, winid = fresh_setup({ 'hello world' }, { 1, 5 })
    block.start(events, state)
    events:emit('exercise:start', {})
    pump()

    events:emit('keyboard:miss', { expected = { 'h' }, actual = 'X' })
    -- Mutate cursor + buffer
    vim.api.nvim_buf_set_lines(bufnr, 0, -1, false, { 'corrupted' })
    vim.api.nvim_win_set_cursor(winid, { 1, 0 })
    pump()

    assert.same({ 1, 5 }, vim.api.nvim_win_get_cursor(winid))
    assert.same({ 'hello world' }, vim.api.nvim_buf_get_lines(bufnr, 0, -1, false))
  end)
end)
