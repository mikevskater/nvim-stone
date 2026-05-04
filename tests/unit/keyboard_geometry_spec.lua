-- tests/unit/keyboard_geometry_spec.lua
-- Schema validation for the day-one geometries (ansi_101, matrix).
-- Verifies meta block, per-key field shapes/ranges, homing markers, and
-- that all keys fit within the declared meta bounds.

local FINGERS = { [1] = true, [2] = true, [3] = true, [4] = true, [5] = true }
local HANDS = { left = true, right = true }
local ROWS = { [0] = true, [1] = true, [2] = true, [3] = true, [4] = true, [5] = true }

local function check_geometry(geom)
  -- Meta block
  assert.is_table(geom.meta)
  assert.is_string(geom.meta.name)
  assert.is_number(geom.meta.rows)
  assert.is_number(geom.meta.units_wide)
  assert.is_number(geom.meta.units_tall)
  assert.is_true(geom.meta.units_wide > 0)
  assert.is_true(geom.meta.units_tall > 0)

  -- Keys table
  assert.is_table(geom.keys)
  local count = 0
  for code, key in pairs(geom.keys) do
    count = count + 1

    -- Code is a non-empty string
    assert.is_string(code)
    assert.is_true(#code > 0, 'empty key code')

    -- Required fields
    assert.is_number(key.x, code .. ': x must be number')
    assert.is_number(key.y, code .. ': y must be number')
    assert.is_number(key.w, code .. ': w must be number')
    assert.is_string(key.label, code .. ': label must be string')
    assert.is_true(FINGERS[key.finger], code .. ': finger must be 1..5, got ' .. tostring(key.finger))
    assert.is_true(HANDS[key.hand], code .. ': hand must be left|right, got ' .. tostring(key.hand))
    assert.is_true(ROWS[key.row], code .. ': row must be 0..5, got ' .. tostring(key.row))

    -- Non-negative geometry
    assert.is_true(key.x >= 0, code .. ': x must be >= 0')
    assert.is_true(key.y >= 0, code .. ': y must be >= 0')
    assert.is_true(key.w > 0, code .. ': w must be > 0')

    -- Fits inside declared bounds (assuming key height = 1U)
    assert.is_true(key.x + key.w <= geom.meta.units_wide + 0.001,
      code .. ': x+w (' .. (key.x + key.w) .. ') exceeds units_wide')
    assert.is_true(key.y + 1 <= geom.meta.units_tall + 0.001,
      code .. ': y+1 (' .. (key.y + 1) .. ') exceeds units_tall')

    -- homing flag, if set, must be boolean
    if key.homing ~= nil then
      assert.is_boolean(key.homing, code .. ': homing must be boolean')
    end
  end

  return count
end

describe('keyboard.geometry.ansi_101', function()
  local geom = require('stone.keyboard.geometry.ansi_101')

  it('passes the schema check', function()
    local count = check_geometry(geom)
    assert.is_true(count >= 60, 'ANSI 101 should have at least 60 keys, got ' .. count)
  end)

  it('declares its name', function()
    assert.equals('ansi_101', geom.meta.name)
  end)

  it('marks KeyF and KeyJ as homing', function()
    assert.is_true(geom.keys.KeyF.homing == true)
    assert.is_true(geom.keys.KeyJ.homing == true)
  end)

  it('includes essential modifier keys', function()
    assert.is_table(geom.keys.ShiftLeft)
    assert.is_table(geom.keys.ControlLeft)
    assert.is_table(geom.keys.AltLeft)
    assert.is_table(geom.keys.Escape)
    assert.is_table(geom.keys.Enter)
    assert.is_table(geom.keys.Space)
  end)

  it('places letters across the alpha rows (rows 2-4)', function()
    -- Spot-check: A is on home row (3), Q on top alpha row (2), Z on bottom (4)
    assert.equals(3, geom.keys.KeyA.row)
    assert.equals(2, geom.keys.KeyQ.row)
    assert.equals(4, geom.keys.KeyZ.row)
  end)
end)

describe('keyboard.geometry.matrix', function()
  local geom = require('stone.keyboard.geometry.matrix')

  it('passes the schema check', function()
    local count = check_geometry(geom)
    assert.is_true(count >= 30, 'matrix should have at least 30 keys, got ' .. count)
  end)

  it('declares its name', function()
    assert.equals('matrix', geom.meta.name)
  end)

  it('marks KeyF and KeyJ as homing', function()
    assert.is_true(geom.keys.KeyF.homing == true)
    assert.is_true(geom.keys.KeyJ.homing == true)
  end)

  it('leaves a 2U gap between halves at x=5.5..7.5', function()
    -- No key may occupy x in (5.5, 7.5)
    for code, key in pairs(geom.keys) do
      local center = key.x + key.w / 2
      assert.is_false(center > 5.5 and center < 7.5,
        code .. ' (center=' .. center .. ') sits inside the split gap')
    end
  end)

  it('splits letters by hand correctly', function()
    -- Q,A,Z left; P,L right
    assert.equals('left',  geom.keys.KeyQ.hand)
    assert.equals('left',  geom.keys.KeyA.hand)
    assert.equals('left',  geom.keys.KeyZ.hand)
    assert.equals('right', geom.keys.KeyP.hand)
    assert.equals('right', geom.keys.KeyL.hand)
  end)
end)
