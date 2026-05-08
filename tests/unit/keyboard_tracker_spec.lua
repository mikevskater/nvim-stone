-- tests/unit/keyboard_tracker_spec.lua
-- Covers stone/keyboard/tracker.lua: advance on match, mismatch handling,
-- modifier translation (shift+letter, shifted symbols), special bytes,
-- highlight-map computation (next + upcoming-N), exhaustion, and dispose.

local Tracker = require('stone.keyboard.tracker')
local EventBus = require('stone.lib.events')

---Recorder that captures every event emitted on a bus.
---@return EventBus, table
local function fresh_bus()
  local bus = EventBus.new()
  local events = {}
  -- Wildcard recorder: subscribe to each event we care about.
  for _, name in ipairs({ 'keyboard:hit', 'keyboard:miss', 'keyboard:highlight' }) do
    bus:on(name, function(data)
      table.insert(events, { name = name, data = data })
    end)
  end
  return bus, events
end

---Filter recorded events by name.
local function only(events, name)
  local out = {}
  for _, e in ipairs(events) do
    if e.name == name then table.insert(out, e.data) end
  end
  return out
end

describe('keyboard.tracker', function()
  describe('initial state', function()
    it('starts with no expected keystrokes and pointer=1', function()
      local bus = EventBus.new()
      local tr = Tracker.new(bus)
      assert.is_nil(tr.expected_keystrokes)
      assert.equals(1, tr:get_pointer())
      assert.same({}, tr:get_highlight_map())
    end)
  end)

  describe('exercise:start', function()
    it('arms the tracker with expected_keystrokes and emits highlight', function()
      local bus, events = fresh_bus()
      local tr = Tracker.new(bus)

      bus:emit('exercise:start', {
        exercise = { expected_keystrokes = { {'h'}, {'i'} } },
      })

      assert.same({ {'h'}, {'i'} }, tr.expected_keystrokes)
      assert.equals(1, tr:get_pointer())
      local highlights = only(events, 'keyboard:highlight')
      assert.equals(1, #highlights)
      assert.equals('stone_kbd_next', highlights[1].map.KeyH)
    end)

    it('disarms when exercise has no expected_keystrokes', function()
      local bus = EventBus.new()
      local tr = Tracker.new(bus)
      bus:emit('exercise:start', { exercise = { expected_keystrokes = { {'a'} } } })
      bus:emit('exercise:start', { exercise = {} })
      assert.is_nil(tr.expected_keystrokes)
    end)
  end)

  describe('lesson:start', function()
    it('clears any prior arming and resets pointer', function()
      local bus = EventBus.new()
      local tr = Tracker.new(bus)
      bus:emit('exercise:start', { exercise = { expected_keystrokes = { {'a'}, {'b'} } } })
      bus:emit('key:pressed', { key = 'a', count = 1 })
      assert.equals(2, tr:get_pointer())

      bus:emit('lesson:start', {})
      assert.is_nil(tr.expected_keystrokes)
      assert.equals(1, tr:get_pointer())
    end)
  end)

  describe('key:pressed — match', function()
    it('emits keyboard:hit, advances pointer, emits new highlight', function()
      local bus, events = fresh_bus()
      Tracker.new(bus)
      bus:emit('exercise:start', { exercise = { expected_keystrokes = { {'a'}, {'b'} } } })

      -- Drain the highlight emitted by exercise:start
      local before = #only(events, 'keyboard:highlight')

      bus:emit('key:pressed', { key = 'a', count = 1 })

      local hits = only(events, 'keyboard:hit')
      assert.equals(1, #hits)
      assert.equals('KeyA', hits[1].code)
      assert.equals('a', hits[1].key)
      assert.equals(1, hits[1].pointer)

      local highlights = only(events, 'keyboard:highlight')
      assert.equals(before + 1, #highlights)
      -- After advancing, KeyB is the new "next"
      assert.equals('stone_kbd_next', highlights[#highlights].map.KeyB)
      assert.is_nil(highlights[#highlights].map.KeyA)
    end)

    it('translates shift+letter to uppercase byte', function()
      local bus, events = fresh_bus()
      Tracker.new(bus)
      bus:emit('exercise:start', { exercise = { expected_keystrokes = { {'shift','i'} } } })
      bus:emit('key:pressed', { key = 'I', count = 1 })

      local hits = only(events, 'keyboard:hit')
      assert.equals(1, #hits)
      assert.equals('KeyI', hits[1].code)
    end)

    it('translates shifted punctuation (shift+; → :)', function()
      local bus, events = fresh_bus()
      Tracker.new(bus)
      bus:emit('exercise:start', { exercise = { expected_keystrokes = { {'shift',';'} } } })
      bus:emit('key:pressed', { key = ':', count = 1 })
      assert.equals(1, #only(events, 'keyboard:hit'))
    end)

    it('translates special-key escape to \\27', function()
      local bus, events = fresh_bus()
      Tracker.new(bus)
      bus:emit('exercise:start', { exercise = { expected_keystrokes = { {'escape'} } } })
      bus:emit('key:pressed', { key = '\27', count = 1 })
      assert.equals(1, #only(events, 'keyboard:hit'))
    end)

    it('tracks digit keystrokes (count prefixes like 5j)', function()
      local bus, events = fresh_bus()
      local tr = Tracker.new(bus)
      bus:emit('exercise:start', { exercise = { expected_keystrokes = { {'5'}, {'j'} } } })

      bus:emit('key:pressed', { key = '5', count = 1 })
      bus:emit('key:pressed', { key = 'j', count = 2 })

      local hits = only(events, 'keyboard:hit')
      assert.equals(2, #hits)
      assert.equals('Digit5', hits[1].code)
      assert.equals('KeyJ', hits[2].code)
      assert.equals(3, tr:get_pointer())
    end)

    it('translates space to " "', function()
      local bus, events = fresh_bus()
      Tracker.new(bus)
      bus:emit('exercise:start', { exercise = { expected_keystrokes = { {'space'} } } })
      bus:emit('key:pressed', { key = ' ', count = 1 })
      assert.equals(1, #only(events, 'keyboard:hit'))
    end)
  end)

  describe('key:pressed — mismatch', function()
    it('emits keyboard:miss, does not advance, does not re-emit highlight', function()
      local bus, events = fresh_bus()
      local tr = Tracker.new(bus)
      bus:emit('exercise:start', { exercise = { expected_keystrokes = { {'a'}, {'b'} } } })
      local highlights_before = #only(events, 'keyboard:highlight')

      bus:emit('key:pressed', { key = 'x', count = 1 })

      local misses = only(events, 'keyboard:miss')
      assert.equals(1, #misses)
      assert.same({'a'}, misses[1].expected)
      assert.equals('x', misses[1].actual)
      -- KeyX exists in qwerty layout
      assert.equals('KeyX', misses[1].code)

      assert.equals(0, #only(events, 'keyboard:hit'))
      assert.equals(1, tr:get_pointer())
      assert.equals(highlights_before, #only(events, 'keyboard:highlight'))
    end)
  end)

  describe('exhaustion', function()
    it('ignores key events after pointer passes end', function()
      local bus, events = fresh_bus()
      Tracker.new(bus)
      bus:emit('exercise:start', { exercise = { expected_keystrokes = { {'a'} } } })
      bus:emit('key:pressed', { key = 'a', count = 1 })
      assert.equals(1, #only(events, 'keyboard:hit'))

      -- Past end — neither hit nor miss
      bus:emit('key:pressed', { key = 'a', count = 2 })
      bus:emit('key:pressed', { key = 'x', count = 3 })
      assert.equals(1, #only(events, 'keyboard:hit'))
      assert.equals(0, #only(events, 'keyboard:miss'))
    end)
  end)

  describe('lone modifier keystroke', function()
    -- Keystroke containing only a modifier ({'shift'}) has no main key,
    -- so expected_typed() returns nil and the tracker drops the event
    -- on the floor — neither hit nor miss is emitted.
    it('emits no hit and no miss', function()
      local bus, events = fresh_bus()
      Tracker.new(bus)
      bus:emit('exercise:start', { exercise = { expected_keystrokes = { {'shift'} } } })
      bus:emit('key:pressed', { key = 'a', count = 1 })
      assert.equals(0, #only(events, 'keyboard:hit'))
      assert.equals(0, #only(events, 'keyboard:miss'))
    end)
  end)

  describe('get_highlight_map', function()
    it('emits stone_kbd_next for next + upcoming_N for the rest', function()
      local bus = EventBus.new()
      -- upcoming=4 means 4 total visible groups: next + upcoming_1..3
      local tr = Tracker.new(bus, { upcoming = 4 })
      bus:emit('exercise:start', {
        exercise = { expected_keystrokes = { {'a'}, {'b'}, {'c'}, {'d'}, {'e'} } },
      })

      local map = tr:get_highlight_map()
      assert.equals('stone_kbd_next',         map.KeyA)
      assert.equals('stone_kbd_upcoming_1',   map.KeyB)
      assert.equals('stone_kbd_upcoming_2',   map.KeyC)
      assert.equals('stone_kbd_upcoming_3',   map.KeyD)
      assert.is_nil(map.KeyE) -- beyond upcoming horizon
    end)

    it('upcoming=1 highlights only the next keystroke', function()
      local bus = EventBus.new()
      local tr = Tracker.new(bus, { upcoming = 1 })
      bus:emit('exercise:start', {
        exercise = { expected_keystrokes = { {'a'}, {'b'}, {'c'} } },
      })

      local map = tr:get_highlight_map()
      assert.equals('stone_kbd_next', map.KeyA)
      assert.is_nil(map.KeyB)
      assert.is_nil(map.KeyC)
    end)

    it('highlights both modifier and main key for shifted keystrokes', function()
      local bus = EventBus.new()
      local tr = Tracker.new(bus)
      bus:emit('exercise:start', {
        exercise = { expected_keystrokes = { {'shift','i'} } },
      })

      local map = tr:get_highlight_map()
      assert.equals('stone_kbd_next', map.KeyI)
      assert.equals('stone_kbd_next', map.ShiftLeft)
    end)

    describe('side-aware modifiers (with geometry)', function()
      local geometry = require('stone.keyboard.geometry.ansi_101')

      it('uses ShiftLeft when the main key is on the right hand', function()
        local bus = EventBus.new()
        local tr = Tracker.new(bus, { geometry = geometry })
        bus:emit('exercise:start', {
          -- KeyI is right-hand, so opposite-hand shift = ShiftLeft
          exercise = { expected_keystrokes = { {'shift', 'i'} } },
        })

        local map = tr:get_highlight_map()
        assert.equals('stone_kbd_next', map.KeyI)
        assert.equals('stone_kbd_next', map.ShiftLeft)
        assert.is_nil(map.ShiftRight)
      end)

      it('uses ShiftRight when the main key is on the left hand', function()
        local bus = EventBus.new()
        local tr = Tracker.new(bus, { geometry = geometry })
        bus:emit('exercise:start', {
          -- KeyA is left-hand, so opposite-hand shift = ShiftRight
          exercise = { expected_keystrokes = { {'shift', 'a'} } },
        })

        local map = tr:get_highlight_map()
        assert.equals('stone_kbd_next', map.KeyA)
        assert.equals('stone_kbd_next', map.ShiftRight)
        assert.is_nil(map.ShiftLeft)
      end)

      it('applies the same rule to ctrl', function()
        local bus = EventBus.new()
        local tr = Tracker.new(bus, { geometry = geometry })
        bus:emit('exercise:start', {
          exercise = { expected_keystrokes = { {'ctrl', 'r'} } },
        })

        local map = tr:get_highlight_map()
        assert.equals('stone_kbd_next', map.KeyR)
        -- KeyR is left-hand → ControlRight
        assert.equals('stone_kbd_next', map.ControlRight)
        assert.is_nil(map.ControlLeft)
      end)
    end)

    it('returns empty map when not armed', function()
      local bus = EventBus.new()
      local tr = Tracker.new(bus)
      assert.same({}, tr:get_highlight_map())
    end)
  end)

  describe(':-passthrough', function()
    it('emits freeplay (not miss) when expected is not ":"', function()
      local bus = EventBus.new()
      local misses, free = {}, {}
      bus:on('keyboard:miss',     function(d) table.insert(misses, d) end)
      bus:on('keyboard:freeplay', function(d) table.insert(free, d) end)
      local tr = Tracker.new(bus)
      bus:emit('exercise:start', { exercise = { expected_keystrokes = { {'h'}, {'j'} } } })

      bus:emit('key:pressed', { key = ':', count = 1 })
      assert.equals(0, #misses)
      assert.equals(1, #free)
      assert.equals('Semicolon', free[1].code)
      -- Pointer must NOT advance on passthrough
      assert.equals(1, tr:get_pointer())
    end)

    it('still hits when ":" is the expected key', function()
      local bus, events = fresh_bus()
      Tracker.new(bus)
      bus:emit('exercise:start', { exercise = { expected_keystrokes = { {'shift',';'} } } })
      bus:emit('key:pressed', { key = ':', count = 1 })
      assert.equals(1, #only(events, 'keyboard:hit'))
      assert.equals(0, #only(events, 'keyboard:miss'))
    end)
  end)

  describe('keyboard:freeplay', function()
    it('emits freeplay when expected_keystrokes is unset', function()
      local bus = EventBus.new()
      local seen = {}
      bus:on('keyboard:freeplay', function(d) table.insert(seen, d) end)
      Tracker.new(bus)

      bus:emit('key:pressed', { key = 'a', count = 1 })
      assert.equals(1, #seen)
      assert.equals('KeyA', seen[1].code)
      assert.equals('a', seen[1].key)
    end)

    it('emits freeplay after the pointer passes the last keystroke', function()
      local bus = EventBus.new()
      local hits, free = {}, {}
      bus:on('keyboard:hit',      function(d) table.insert(hits, d) end)
      bus:on('keyboard:freeplay', function(d) table.insert(free, d) end)
      Tracker.new(bus)
      bus:emit('exercise:start', { exercise = { expected_keystrokes = { {'a'} } } })

      bus:emit('key:pressed', { key = 'a', count = 1 })
      assert.equals(1, #hits)
      assert.equals(0, #free)

      -- Past end — freeplay, not miss
      bus:emit('key:pressed', { key = 'x', count = 2 })
      assert.equals(1, #hits)
      assert.equals(1, #free)
      assert.equals('KeyX', free[1].code)
    end)
  end)

  describe('dispose', function()
    it('removes all subscriptions', function()
      local bus, events = fresh_bus()
      local tr = Tracker.new(bus)
      bus:emit('exercise:start', { exercise = { expected_keystrokes = { {'a'} } } })
      tr:dispose()

      bus:emit('key:pressed', { key = 'a', count = 1 })
      assert.equals(0, #only(events, 'keyboard:hit'))
    end)
  end)
end)
