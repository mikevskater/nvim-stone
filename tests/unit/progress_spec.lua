-- tests/unit/progress_spec.lua
-- Tests for leveler, streaks, and date modules (progress-related pure logic).

local leveler = require('stone.core.leveler')
local streaks = require('stone.core.streaks')
local date = require('stone.lib.date')

describe('leveler', function()
  describe('calculate', function()
    it('returns level 1 Wanderer at 0 XP', function()
      local level, rank = leveler.calculate(0)
      assert.equals(1, level)
      assert.equals('Wanderer', rank)
    end)

    it('returns level 2 at 200 XP', function()
      local level, rank = leveler.calculate(200)
      assert.equals(2, level)
      assert.equals('Wanderer', rank)
    end)

    it('interpolates levels between thresholds', function()
      -- Between level 2 (200 XP) and level 3 (500 XP)
      -- At 350: range = 500-200=300, into = 350-200=150, extra = floor(150/300 * 1) = 0
      local level, rank = leveler.calculate(350)
      assert.equals(2, level)
      assert.equals('Wanderer', rank)
    end)

    it('reaches Initiate rank at 2000 XP', function()
      local level, rank = leveler.calculate(2000)
      assert.equals(6, level)
      assert.equals('Initiate', rank)
    end)

    it('reaches Practitioner rank at 9000 XP', function()
      local level, rank = leveler.calculate(9000)
      assert.equals(15, level)
      assert.equals('Practitioner', rank)
    end)

    it('reaches max level at 250000 XP', function()
      local level, rank = leveler.calculate(250000)
      assert.equals(100, level)
      assert.equals('Grandmaster', rank)
    end)

    it('caps at max level for XP beyond 250000', function()
      local level, rank = leveler.calculate(999999)
      assert.equals(100, level)
      assert.equals('Grandmaster', rank)
    end)
  end)

  describe('xp_for_next_level', function()
    it('returns 200 for level 1', function()
      assert.equals(200, leveler.xp_for_next_level(1))
    end)

    it('returns next threshold XP', function()
      assert.equals(500, leveler.xp_for_next_level(2))
    end)

    it('returns 0 at max level', function()
      assert.equals(0, leveler.xp_for_next_level(100))
    end)
  end)
end)

describe('streaks', function()
  describe('update', function()
    it('starts streak at 1 on first activity', function()
      local streak = { current = 0, longest = 0, last_date = nil, shield_available = false }
      local result = streaks.update(streak, '2026-04-01')
      assert.equals(1, result.current)
      assert.equals(1, result.longest)
      assert.equals('2026-04-01', result.last_date)
    end)

    it('does not increment on same day', function()
      local streak = { current = 3, longest = 5, last_date = '2026-04-01', shield_available = false }
      local result = streaks.update(streak, '2026-04-01')
      assert.equals(3, result.current)
    end)

    it('increments on consecutive day', function()
      local streak = { current = 3, longest = 5, last_date = '2026-04-01', shield_available = false }
      local result = streaks.update(streak, '2026-04-02')
      assert.equals(4, result.current)
      assert.equals(5, result.longest)
    end)

    it('resets on missed day without shield', function()
      local streak = { current = 5, longest = 5, last_date = '2026-04-01', shield_available = false }
      local result = streaks.update(streak, '2026-04-04')
      assert.equals(1, result.current)
      assert.equals(5, result.longest)
    end)

    it('uses shield on exactly one missed day', function()
      local streak = { current = 5, longest = 5, last_date = '2026-04-01', shield_available = true }
      local result = streaks.update(streak, '2026-04-03')
      assert.equals(6, result.current)
      assert.equals(6, result.longest)
      assert.is_false(result.shield_available)
    end)

    it('does not use shield on two missed days', function()
      local streak = { current = 5, longest = 5, last_date = '2026-04-01', shield_available = true }
      local result = streaks.update(streak, '2026-04-04')
      assert.equals(1, result.current)
    end)

    it('updates longest when current exceeds it', function()
      local streak = { current = 5, longest = 5, last_date = '2026-04-01', shield_available = false }
      local result = streaks.update(streak, '2026-04-02')
      assert.equals(6, result.current)
      assert.equals(6, result.longest)
    end)

    it('recharges shield at 7 consecutive days', function()
      local streak = { current = 6, longest = 6, last_date = '2026-04-01', shield_available = false }
      local result = streaks.update(streak, '2026-04-02')
      assert.equals(7, result.current)
      assert.is_true(result.shield_available)
    end)

    it('returns milestone at 3 days', function()
      local streak = { current = 2, longest = 2, last_date = '2026-04-01', shield_available = false }
      local _, milestone = streaks.update(streak, '2026-04-02')
      assert.is_not_nil(milestone)
      assert.equals(3, milestone.days)
      assert.equals(50, milestone.bonus_xp)
    end)

    it('returns milestone at 7 days', function()
      local streak = { current = 6, longest = 6, last_date = '2026-04-01', shield_available = false }
      local _, milestone = streaks.update(streak, '2026-04-02')
      assert.is_not_nil(milestone)
      assert.equals(7, milestone.days)
      assert.equals(150, milestone.bonus_xp)
    end)

    it('returns nil milestone for non-milestone days', function()
      local streak = { current = 4, longest = 4, last_date = '2026-04-01', shield_available = false }
      local _, milestone = streaks.update(streak, '2026-04-02')
      assert.is_nil(milestone)
    end)
  end)
end)

describe('date', function()
  describe('parse', function()
    it('parses valid date string', function()
      local epoch = date.parse('2026-04-01')
      assert.is_not_nil(epoch)
      assert.is_true(epoch > 0)
    end)

    it('returns nil for invalid input', function()
      assert.is_nil(date.parse(nil))
      assert.is_nil(date.parse(''))
      assert.is_nil(date.parse('bad'))
    end)
  end)

  describe('diff_days', function()
    it('returns 0 for same date', function()
      assert.equals(0, date.diff_days('2026-04-01', '2026-04-01'))
    end)

    it('returns positive for later date first', function()
      assert.equals(1, date.diff_days('2026-04-02', '2026-04-01'))
    end)

    it('returns negative for earlier date first', function()
      assert.equals(-1, date.diff_days('2026-04-01', '2026-04-02'))
    end)

    it('handles month boundaries', function()
      assert.equals(1, date.diff_days('2026-05-01', '2026-04-30'))
    end)

    it('returns nil for invalid dates', function()
      assert.is_nil(date.diff_days('bad', '2026-04-01'))
    end)
  end)

  describe('same_day', function()
    it('returns true for same date', function()
      assert.is_true(date.same_day('2026-04-01', '2026-04-01'))
    end)

    it('returns false for different dates', function()
      assert.is_false(date.same_day('2026-04-01', '2026-04-02'))
    end)

    it('handles ISO timestamps by comparing first 10 chars', function()
      assert.is_true(date.same_day('2026-04-01T12:00:00Z', '2026-04-01T23:59:59Z'))
    end)

    it('returns false for nil input', function()
      assert.is_false(date.same_day(nil, '2026-04-01'))
      assert.is_false(date.same_day('2026-04-01', nil))
    end)
  end)

  describe('is_next_day', function()
    it('returns true for consecutive days', function()
      assert.is_true(date.is_next_day('2026-04-02', '2026-04-01'))
    end)

    it('returns false for same day', function()
      assert.is_false(date.is_next_day('2026-04-01', '2026-04-01'))
    end)

    it('returns false for gap of 2+ days', function()
      assert.is_false(date.is_next_day('2026-04-03', '2026-04-01'))
    end)
  end)
end)
