-- tests/unit/keyblock_spec.lua
-- Covers stone/engine/keyblock.lua: ensures wrong keystrokes are swallowed
-- by buffer-local <expr> mappings before Vim processes them, while the
-- expected next key passes through.

local keyblock = require('stone.engine.keyblock')
local input = require('stone.engine.input')
local EventBus = require('stone.lib.events')
local State = require('stone.lib.state')

---Set up a workspace buffer wired into state.
---@return EventBus, State, integer bufnr, integer winid
local function fresh_setup(initial_lines, cursor)
  local events = EventBus.new()
  local state = State.new()

  local bufnr = vim.api.nvim_create_buf(false, true)
  vim.api.nvim_buf_set_lines(bufnr, 0, -1, false, initial_lines or { 'hello world' })
  local winid = vim.api.nvim_get_current_win()
  vim.api.nvim_win_set_buf(winid, bufnr)
  vim.api.nvim_win_set_cursor(winid, cursor or { 1, 0 })
  vim.cmd('stopinsert')

  state:set('session.workspace_buf', bufnr)
  state:set('session.workspace_win', winid)
  state:set('session.tab', vim.api.nvim_get_current_tabpage())
  state:set('session.active', true)

  return events, state, bufnr, winid
end

---Feed keys synchronously through the input pipeline (so mappings fire).
local function feed(keys)
  vim.api.nvim_feedkeys(
    vim.api.nvim_replace_termcodes(keys, true, false, true),
    'mtx', false)
end

describe('engine.keyblock', function()
  before_each(function()
    keyblock.stop()
    input.stop()
  end)
  after_each(function()
    keyblock.stop()
    input.stop()
  end)

  describe('_resolve (pure)', function()
    it('passes through a key when there is no armed expectation', function()
      local events, state = fresh_setup()
      keyblock.start(events, state)
      -- No exercise:start fired yet — expected_keystrokes is nil.
      assert.equals('b', keyblock._resolve('b'))
      assert.equals('X', keyblock._resolve('X'))
    end)

    it('passes through the expected key', function()
      local events, state = fresh_setup()
      keyblock.start(events, state)
      events:emit('exercise:start', {
        exercise = { expected_keystrokes = { { 'h' }, { 'j' } } },
      })
      assert.equals('h', keyblock._resolve('h'))
    end)

    it('swallows a non-expected key', function()
      local events, state = fresh_setup()
      keyblock.start(events, state)
      events:emit('exercise:start', {
        exercise = { expected_keystrokes = { { 'h' }, { 'j' } } },
      })
      assert.equals('', keyblock._resolve('b'))
      assert.equals('', keyblock._resolve('X'))
    end)

    it('always allows ":" so ex commands stay reachable', function()
      local events, state = fresh_setup()
      keyblock.start(events, state)
      events:emit('exercise:start', {
        exercise = { expected_keystrokes = { { 'h' } } },
      })
      assert.equals(':', keyblock._resolve(':'))
    end)

    it('always allows Esc so the user can exit a stuck mode', function()
      local events, state = fresh_setup()
      keyblock.start(events, state)
      events:emit('exercise:start', {
        exercise = { expected_keystrokes = { { 'h' } } },
      })
      assert.equals('\27', keyblock._resolve('\27'))
    end)

    it('advances expectation when keyboard:hit fires', function()
      local events, state = fresh_setup()
      keyblock.start(events, state)
      events:emit('exercise:start', {
        exercise = { expected_keystrokes = { { 'h' }, { 'j' } } },
      })
      assert.equals('h', keyblock._resolve('h'))
      assert.equals('', keyblock._resolve('j')) -- not yet
      events:emit('keyboard:hit', { key = 'h' })
      assert.equals('', keyblock._resolve('h')) -- already past
      assert.equals('j', keyblock._resolve('j'))
    end)

    it('returns to free-play after exercise:complete', function()
      local events, state = fresh_setup()
      keyblock.start(events, state)
      events:emit('exercise:start', {
        exercise = { expected_keystrokes = { { 'h' } } },
      })
      assert.equals('', keyblock._resolve('X'))
      events:emit('exercise:complete', {})
      assert.equals('X', keyblock._resolve('X'))
    end)

    it('resolves shifted symbols (shift+8 → *)', function()
      local events, state = fresh_setup()
      keyblock.start(events, state)
      events:emit('exercise:start', {
        exercise = { expected_keystrokes = { { 'shift', '8' } } },
      })
      assert.equals('*', keyblock._resolve('*'))
      assert.equals('', keyblock._resolve('8'))
    end)

    it('resolves shift+letter to uppercase', function()
      local events, state = fresh_setup()
      keyblock.start(events, state)
      events:emit('exercise:start', {
        exercise = { expected_keystrokes = { { 'shift', 'n' } } },
      })
      assert.equals('N', keyblock._resolve('N'))
      assert.equals('', keyblock._resolve('n'))
    end)
  end)

  describe('mapping integration', function()
    it('blocks a wrong key from moving the cursor', function()
      -- Cursor at col 5. Expected key is 'h'. User types 'b' (back-word).
      -- Without keyblock, 'b' would jump cursor back-word. With keyblock,
      -- 'b' is mapped to a function that returns '' (Nop) — cursor stays.
      local events, state, _, winid = fresh_setup({ 'hello world' }, { 1, 5 })
      keyblock.start(events, state)
      events:emit('exercise:start', {
        exercise = { expected_keystrokes = { { 'h' } } },
      })

      feed('b')

      assert.same({ 1, 5 }, vim.api.nvim_win_get_cursor(winid))
    end)

    it('blocks a wrong insert-mode-entering key (a)', function()
      -- 'a' in normal mode would enter insert mode. With keyblock, it is
      -- swallowed and we stay in normal mode.
      local events, state, _, winid = fresh_setup({ 'hello world' }, { 1, 5 })
      keyblock.start(events, state)
      events:emit('exercise:start', {
        exercise = { expected_keystrokes = { { 'h' } } },
      })

      feed('a')

      assert.equals('n', vim.fn.mode())
      assert.same({ 1, 5 }, vim.api.nvim_win_get_cursor(winid))
    end)

    it('lets the expected key pass through and act normally', function()
      -- 'h' moves the cursor left one column. Expected is 'h' so it fires.
      local events, state, _, winid = fresh_setup({ 'hello world' }, { 1, 5 })
      keyblock.start(events, state)
      events:emit('exercise:start', {
        exercise = { expected_keystrokes = { { 'h' } } },
      })

      feed('h')

      assert.same({ 1, 4 }, vim.api.nvim_win_get_cursor(winid))
    end)

    it('blocks wrong char in insert mode (no buffer mutation)', function()
      -- Set up an exercise where the next expected is 'r', user is in insert
      -- mode, and types 'X'. 'X' should be swallowed — buffer unchanged.
      local events, state, bufnr, winid = fresh_setup({ 'hello' }, { 1, 5 })
      keyblock.start(events, state)
      events:emit('exercise:start', {
        exercise = { expected_keystrokes = { { 'r' } } },
      })

      vim.cmd('startinsert!')  -- enter insert at end of line
      feed('X')

      -- Buffer must NOT have 'X' in it.
      assert.same({ 'hello' }, vim.api.nvim_buf_get_lines(bufnr, 0, -1, false))
    end)

    it('removes mappings after exercise:complete (free play)', function()
      -- After completion, all keys pass through — including ones that
      -- weren't the expected.
      local events, state, _, winid = fresh_setup({ 'hello world' }, { 1, 5 })
      keyblock.start(events, state)
      events:emit('exercise:start', {
        exercise = { expected_keystrokes = { { 'h' } } },
      })
      events:emit('exercise:complete', {})

      feed('b')

      -- 'b' (back-word) moved the cursor to start of word at col 0
      assert.same({ 1, 0 }, vim.api.nvim_win_get_cursor(winid))
    end)

    it('removes mappings on stop()', function()
      local events, state, _, winid = fresh_setup({ 'hello world' }, { 1, 5 })
      keyblock.start(events, state)
      events:emit('exercise:start', {
        exercise = { expected_keystrokes = { { 'h' } } },
      })
      keyblock.stop()

      feed('b')

      assert.same({ 1, 0 }, vim.api.nvim_win_get_cursor(winid))
    end)
  end)

  describe('tracker integration (resolver emits key:pressed)', function()
    -- Regression: blocked keys must still produce key:pressed (so the
    -- keyboard pane flashes a miss) and bump the keystroke counter.
    -- Earlier we relied on vim.on_key firing for empty-mapped keys, which
    -- it does inconsistently — wrong keys silently disappeared and the
    -- tracker pointer drifted out of sync with the resolver.
    --
    -- These tests call _resolve directly, which is exactly what the
    -- <expr> mapping does at runtime. Going through feedkeys/'tx' would
    -- artificially make on_key fire with key='\27' (the auto-Esc the
    -- 'x' flag injects), defeating the post-mapping `key == ''` skip in
    -- input.lua and causing spurious double-counts in the test harness.
    -- Real interactive use sees key='' for blocked keys.

    local Tracker = require('stone.keyboard.tracker')

    it('returns "" and emits key:pressed for a blocked wrong key', function()
      local events, state = fresh_setup({ 'hello' }, { 1, 0 })
      input.start(events, state)
      keyblock.start(events, state)

      local emitted = {}
      events:on('key:pressed', function(d) table.insert(emitted, d) end)

      events:emit('exercise:start', {
        exercise = { expected_keystrokes = { { 'h' } } },
      })

      local result = keyblock._resolve('b')
      assert.equals('', result)
      assert.equals(1, #emitted)
      assert.equals('b', emitted[1].key)
      assert.equals(1, emitted[1].count)
    end)

    it('bumps the keystroke counter on a blocked wrong key', function()
      local events, state = fresh_setup({ 'hello' }, { 1, 0 })
      input.start(events, state)
      keyblock.start(events, state)

      events:emit('exercise:start', {
        exercise = { expected_keystrokes = { { 'h' } } },
      })

      keyblock._resolve('b')

      assert.equals(1, state:get('current.keystrokes'))
    end)

    it('lets the tracker emit keyboard:miss on a blocked wrong key', function()
      local events, state = fresh_setup({ 'hello' }, { 1, 0 })
      input.start(events, state)
      keyblock.start(events, state)
      Tracker.new(events)

      local misses = {}
      events:on('keyboard:miss', function(d) table.insert(misses, d) end)

      events:emit('exercise:start', {
        exercise = { expected_keystrokes = { { 'h' } } },
      })

      keyblock._resolve('b')

      assert.equals(1, #misses)
      assert.equals('b', misses[1].actual)
    end)

    it('emits on a correct pass-through key (vim.on_key sees typed="" for mapping output)', function()
      -- For an <expr>-mapping result Neovim flags `typed = ''` because the
      -- post-mapping key is "from a mapping", and input.lua skips those.
      -- The resolver therefore records correct passthrough keys directly,
      -- otherwise the tracker would never see the user's correct input
      -- and the pointer would never advance — the symptom the user hit
      -- with "press 'i', enter insert mode, but next key 'H' is rejected
      -- because the tracker still expects 'i'."
      local events, state = fresh_setup({ 'hello' }, { 1, 0 })
      input.start(events, state)
      keyblock.start(events, state)

      local emitted = {}
      events:on('key:pressed', function(d) table.insert(emitted, d) end)

      events:emit('exercise:start', {
        exercise = { expected_keystrokes = { { 'h' } } },
      })

      local result = keyblock._resolve('h')
      assert.equals('h', result)
      assert.equals(1, #emitted)
      assert.equals('h', emitted[1].key)
    end)

    it('does not emit on free-play keys (no expectation armed)', function()
      -- When no exercise is armed, the resolver passes everything through
      -- unchanged and lets the normal on_key path handle emission.
      local events, state = fresh_setup({ 'hello' }, { 1, 0 })
      input.start(events, state)
      keyblock.start(events, state)

      local emitted = {}
      events:on('key:pressed', function(d) table.insert(emitted, d) end)

      -- No exercise:start emitted — free play.
      assert.equals('h', keyblock._resolve('h'))
      assert.equals(0, #emitted)
    end)

    it('keeps the tracker pointer in sync after a wrong-then-right sequence', function()
      local events, state = fresh_setup({ 'hello' }, { 1, 0 })
      input.start(events, state)
      keyblock.start(events, state)
      local tracker = Tracker.new(events)

      events:emit('exercise:start', {
        exercise = { expected_keystrokes = { { 'l' }, { 'l' } } },
      })

      -- Wrong key — resolver records it; tracker emits miss; pointer stays.
      keyblock._resolve('b')
      assert.equals(1, tracker:get_pointer())

      -- Correct key — resolver records it; tracker emits hit; pointer advances.
      keyblock._resolve('l')
      assert.equals(2, tracker:get_pointer())

      keyblock._resolve('l')
      assert.equals(3, tracker:get_pointer())
    end)

    it('types both letters of a doubled char (Hello, not Helo)', function()
      -- Regression: typing 'iHello<Esc>' through keyblock used to drop the
      -- second 'l' because input.lua's on_key emitted again for the post-
      -- mapping byte, so the tracker pointer advanced twice per user
      -- keypress. By the time the user typed the second 'l', the resolver
      -- saw expected='o' and blocked. Buffer ended up as 'Helo'.
      local events, state, bufnr = fresh_setup({ '' }, { 1, 0 })
      input.start(events, state)
      keyblock.start(events, state)
      Tracker.new(events)

      events:emit('exercise:start', {
        exercise = { expected_keystrokes = {
          {'i'}, {'shift','h'}, {'e'}, {'l'}, {'l'}, {'o'}, {'escape'},
        } },
      })

      feed('iHello<Esc>')

      assert.same({ 'Hello' }, vim.api.nvim_buf_get_lines(bufnr, 0, -1, false))
      -- 7 keystrokes: i H e l l o Esc
      assert.equals(7, state:get('current.keystrokes'))
    end)
  end)
end)
