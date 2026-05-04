-- tests/unit/keyboard_renderer_spec.lua
-- Verifies the pure renderer in stone/keyboard/renderer.lua emits the
-- expected ContentBuilder calls: row ordering, blank-line gaps between
-- non-adjacent rows, style resolution (next > home_row > base), and
-- highlight_map application.

local renderer = require('stone.keyboard.renderer')

---Build a stub ContentBuilder that records every call.
local function make_stub_cb()
  local calls = {}
  local cb = {}
  function cb:blank() table.insert(calls, { kind = 'blank' }) end
  function cb:spans(spans) table.insert(calls, { kind = 'spans', spans = spans }) end
  return cb, calls
end

---Build a tiny synthetic geometry: 3 keys on row 0, 2 keys on row 3.
---Gap from row 0 (y=0) to row 3 (y=3) > row_gap_threshold.
local function tiny_geometry()
  return {
    meta = { name = 'tiny', rows = 2, units_wide = 4, units_tall = 4 },
    keys = {
      KeyA = { x = 0, y = 0, w = 1, label = 'A', finger = 1, hand = 'left',  row = 0 },
      KeyB = { x = 1, y = 0, w = 1, label = 'B', finger = 2, hand = 'left',  row = 0 },
      KeyC = { x = 2, y = 0, w = 1, label = 'C', finger = 3, hand = 'left',  row = 0 },
      KeyF = { x = 0, y = 3, w = 1, label = 'F', finger = 4, hand = 'left',  row = 3, homing = true },
      KeyJ = { x = 3, y = 3, w = 1, label = 'J', finger = 4, hand = 'right', row = 3, homing = true },
    },
  }
end

---Find the spans entry for a given style+text combination.
local function find_span(spans, text)
  for _, s in ipairs(spans) do
    if s.text and s.text:match(text) then return s end
  end
  return nil
end

describe('keyboard.renderer', function()
  it('emits one spans call per row, in row index order', function()
    local cb, calls = make_stub_cb()
    renderer.render(tiny_geometry(), {}, { content_builder = cb })

    local rows = vim.tbl_filter(function(c) return c.kind == 'spans' end, calls)
    assert.equals(2, #rows)
  end)

  it('inserts a blank line between rows separated by more than the gap threshold', function()
    local cb, calls = make_stub_cb()
    renderer.render(tiny_geometry(), {}, { content_builder = cb })

    -- Sequence should be: spans (row 0), blank (gap), spans (row 3)
    assert.equals('spans', calls[1].kind)
    assert.equals('blank', calls[2].kind)
    assert.equals('spans', calls[3].kind)
  end)

  it('does not insert a blank line when rows are within the gap threshold', function()
    local cb, calls = make_stub_cb()
    -- Custom geometry with adjacent rows (y=0 and y=1)
    local geom = {
      meta = { name = 't2', rows = 2, units_wide = 2, units_tall = 2 },
      keys = {
        KeyA = { x = 0, y = 0, w = 1, label = 'A', finger = 1, hand = 'left', row = 0 },
        KeyB = { x = 0, y = 1, w = 1, label = 'B', finger = 2, hand = 'left', row = 1 },
      },
    }
    renderer.render(geom, {}, { content_builder = cb })
    for _, c in ipairs(calls) do
      assert.not_equals('blank', c.kind)
    end
  end)

  it('orders keys within a row by ascending x', function()
    local cb, calls = make_stub_cb()
    -- Geometry with one row whose Lua-table order does not match x order
    local geom = {
      meta = { name = 't3', rows = 1, units_wide = 3, units_tall = 1 },
      keys = {
        KeyC = { x = 2, y = 0, w = 1, label = 'C', finger = 3, hand = 'left', row = 0 },
        KeyA = { x = 0, y = 0, w = 1, label = 'A', finger = 1, hand = 'left', row = 0 },
        KeyB = { x = 1, y = 0, w = 1, label = 'B', finger = 2, hand = 'left', row = 0 },
      },
    }
    renderer.render(geom, {}, { content_builder = cb })

    local row = calls[1].spans
    -- Concatenate styled (label-bearing) spans in order
    local labels = {}
    for _, s in ipairs(row) do
      if s.style then table.insert(labels, vim.trim(s.text)) end
    end
    assert.same({ 'A', 'B', 'C' }, labels)
  end)

  it('applies highlight_map style to mapped keys, base style elsewhere', function()
    local cb, calls = make_stub_cb()
    renderer.render(tiny_geometry(), {
      KeyA = 'stone_kbd_next',
      KeyB = 'stone_kbd_upcoming_1',
    }, { content_builder = cb })

    local row0 = calls[1].spans
    assert.equals('stone_kbd_next',       find_span(row0, 'A').style)
    assert.equals('stone_kbd_upcoming_1', find_span(row0, 'B').style)
    assert.equals('stone_kbd_base',       find_span(row0, 'C').style)
  end)

  it('falls back to stone_kbd_home_row for homing keys when not mapped', function()
    local cb, calls = make_stub_cb()
    renderer.render(tiny_geometry(), {}, { content_builder = cb })

    -- Homing keys (KeyF, KeyJ) are on the second spans entry (row 3)
    local row1 = calls[3].spans
    assert.equals('stone_kbd_home_row', find_span(row1, 'F').style)
    assert.equals('stone_kbd_home_row', find_span(row1, 'J').style)
  end)

  it('lets highlight_map override the homing default', function()
    local cb, calls = make_stub_cb()
    renderer.render(tiny_geometry(), {
      KeyF = 'stone_kbd_next',
    }, { content_builder = cb })

    local row1 = calls[3].spans
    assert.equals('stone_kbd_next',     find_span(row1, 'F').style)
    assert.equals('stone_kbd_home_row', find_span(row1, 'J').style)
  end)

  it('respects custom char_per_unit width', function()
    local cb, calls = make_stub_cb()
    renderer.render(tiny_geometry(), {}, { content_builder = cb, char_per_unit = 5 })

    -- Each key occupies ~5 columns, so the styled span text is 5 chars wide.
    local row0 = calls[1].spans
    local first_styled = find_span(row0, 'A')
    assert.equals(5, #first_styled.text)
  end)

  it('returns the same ContentBuilder instance passed in', function()
    local cb = make_stub_cb()
    local result = renderer.render(tiny_geometry(), {}, { content_builder = cb })
    assert.equals(cb, result)
  end)
end)
