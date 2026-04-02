-- tests/unit/scorer_spec.lua
local scorer = require('stone.core.scorer')

describe('scorer', function()
  describe('keystroke_multiplier', function()
    it('gives 1.5x for at or under par', function()
      assert.equals(1.5, scorer.keystroke_multiplier(5, 10))
      assert.equals(1.5, scorer.keystroke_multiplier(10, 10))
    end)

    it('gives 1.0x for par+1 to par+5', function()
      assert.equals(1.0, scorer.keystroke_multiplier(11, 10))
      assert.equals(1.0, scorer.keystroke_multiplier(15, 10))
    end)

    it('gives 0.8x for par+6 to par+10', function()
      assert.equals(0.8, scorer.keystroke_multiplier(16, 10))
      assert.equals(0.8, scorer.keystroke_multiplier(20, 10))
    end)

    it('gives 0.6x for par+11 to par+20', function()
      assert.equals(0.6, scorer.keystroke_multiplier(21, 10))
      assert.equals(0.6, scorer.keystroke_multiplier(30, 10))
    end)

    it('gives 0.5x floor for par+21+', function()
      assert.equals(0.5, scorer.keystroke_multiplier(31, 10))
      assert.equals(0.5, scorer.keystroke_multiplier(100, 10))
    end)
  end)

  describe('hint_multiplier', function()
    it('gives 1.0x for 0 hints', function()
      assert.equals(1.0, scorer.hint_multiplier(0))
    end)

    it('gives 0.85x for 1 hint', function()
      assert.equals(0.85, scorer.hint_multiplier(1))
    end)

    it('gives 0.70x for 2 hints', function()
      assert.equals(0.70, scorer.hint_multiplier(2))
    end)

    it('gives 0.55x floor for 3+ hints', function()
      assert.equals(0.55, scorer.hint_multiplier(3))
      assert.equals(0.55, scorer.hint_multiplier(5))
    end)
  end)

  describe('time_multiplier', function()
    it('returns 1.0 when time_par is nil', function()
      assert.equals(1.0, scorer.time_multiplier(999, nil))
    end)

    it('gives 1.15x for at or under time par', function()
      assert.equals(1.15, scorer.time_multiplier(10, 20))
      assert.equals(1.15, scorer.time_multiplier(20, 20))
    end)

    it('gives 1.0x for time_par+1 to time_par*1.5', function()
      assert.equals(1.0, scorer.time_multiplier(21, 20))
      assert.equals(1.0, scorer.time_multiplier(30, 20))
    end)

    it('gives 0.9x for time_par*1.5 to time_par*3', function()
      assert.equals(0.9, scorer.time_multiplier(31, 20))
      assert.equals(0.9, scorer.time_multiplier(60, 20))
    end)

    it('gives 0.85x floor beyond time_par*3', function()
      assert.equals(0.85, scorer.time_multiplier(61, 20))
    end)
  end)

  describe('calculate', function()
    it('perfect run: at par, 0 hints, no time', function()
      -- 100 * 1.5 * 1.0 = 150
      assert.equals(150, scorer.calculate(100, 10, 10, 0))
    end)

    it('good run: at par, 1 hint', function()
      -- 100 * 1.0 * 0.85 = 85 (par+1 to par+5 range for keystrokes... wait, at par = 1.5)
      -- Actually at par = 1.5, 1 hint = 0.85 → 100 * 1.5 * 0.85 = 127
      assert.equals(127, scorer.calculate(100, 10, 10, 1))
    end)

    it('struggling: par+15, 2 hints', function()
      -- 100 * 0.6 * 0.70 = 42
      assert.equals(42, scorer.calculate(100, 25, 10, 2))
    end)

    it('with time bonus', function()
      -- 100 * 1.5 * 1.0 * 1.15 = 172
      assert.equals(172, scorer.calculate(100, 10, 10, 0, 5, 20))
    end)

    it('returns 0 floor for skipped (0 base)', function()
      assert.equals(0, scorer.calculate(0, 0, 10, 0))
    end)
  end)
end)
