-- tests/unit/scheduler_spec.lua
local scheduler = require('stone.core.scheduler')

describe('scheduler', function()
  describe('init_concept', function()
    it('creates state with correct defaults', function()
      local state = scheduler.init_concept('1.1', 2, '2026-01-10')
      assert.equals(2, state.interval_days)
      assert.equals(scheduler.DEFAULT_EASE, state.ease_factor)
      assert.equals('2026-01-12', state.next_review)
      assert.equals(2, state.last_star)
      assert.equals(0, state.review_count)
      assert.same({ '1.1' }, state.source_lessons)
    end)

    it('gives 3-day interval for 3 stars', function()
      local state = scheduler.init_concept('1.1', 3, '2026-01-10')
      assert.equals(3, state.interval_days)
      assert.equals('2026-01-13', state.next_review)
    end)

    it('gives 1-day interval for 1 star', function()
      local state = scheduler.init_concept('1.1', 1, '2026-01-10')
      assert.equals(1, state.interval_days)
      assert.equals('2026-01-11', state.next_review)
    end)
  end)

  describe('add_source_lesson', function()
    it('adds a new source lesson', function()
      local state = scheduler.init_concept('1.1', 2, '2026-01-10')
      scheduler.add_source_lesson(state, '2.3')
      assert.same({ '1.1', '2.3' }, state.source_lessons)
    end)

    it('does not duplicate existing source', function()
      local state = scheduler.init_concept('1.1', 2, '2026-01-10')
      scheduler.add_source_lesson(state, '1.1')
      assert.same({ '1.1' }, state.source_lessons)
    end)
  end)

  describe('update_after_review', function()
    local base_state

    before_each(function()
      base_state = {
        source_lessons = { '1.1' },
        interval_days = 4,
        ease_factor = 2.5,
        next_review = '2026-01-14',
        last_star = 2,
        review_count = 1,
      }
    end)

    it('increases interval and ease for 3 stars', function()
      local updated = scheduler.update_after_review(base_state, 3, '2026-01-14')
      assert.equals(10, updated.interval_days) -- floor(4 * 2.5)
      assert.equals(2.6, updated.ease_factor)
      assert.equals(3, updated.last_star)
      assert.equals(2, updated.review_count)
    end)

    it('doubles interval for 2 stars, ease unchanged', function()
      local updated = scheduler.update_after_review(base_state, 2, '2026-01-14')
      assert.equals(8, updated.interval_days) -- floor(4 * 2.0)
      assert.equals(2.5, updated.ease_factor)
    end)

    it('slightly increases interval and decreases ease for 1 star', function()
      local updated = scheduler.update_after_review(base_state, 1, '2026-01-14')
      assert.equals(4, updated.interval_days) -- floor(4 * 1.2)
      assert.equals(2.4, updated.ease_factor)
    end)

    it('resets interval and decreases ease for 0 stars (fail)', function()
      local updated = scheduler.update_after_review(base_state, 0, '2026-01-14')
      assert.equals(1, updated.interval_days)
      assert.equals(2.3, updated.ease_factor)
    end)

    it('enforces minimum ease factor', function()
      base_state.ease_factor = 1.3
      local updated = scheduler.update_after_review(base_state, 0, '2026-01-14')
      assert.equals(scheduler.MIN_EASE, updated.ease_factor)
    end)

    it('caps interval at 180 days', function()
      base_state.interval_days = 100
      local updated = scheduler.update_after_review(base_state, 3, '2026-01-14')
      assert.equals(180, updated.interval_days) -- floor(100 * 2.5) = 250, capped
    end)

    it('increments review_count', function()
      local updated = scheduler.update_after_review(base_state, 2, '2026-01-14')
      assert.equals(2, updated.review_count)
    end)

    it('preserves source_lessons', function()
      local updated = scheduler.update_after_review(base_state, 2, '2026-01-14')
      assert.same({ '1.1' }, updated.source_lessons)
    end)
  end)

  describe('overdue_score', function()
    it('returns positive score for overdue concepts', function()
      local state = scheduler.init_concept('1.1', 2, '2026-01-01')
      -- next_review = 2026-01-03, checking on 2026-01-10 = 7 days overdue
      local score = scheduler.overdue_score(state, '2026-01-10')
      assert.is_true(score > 0)
    end)

    it('returns negative score for not-yet-due concepts', function()
      local state = scheduler.init_concept('1.1', 2, '2026-01-10')
      -- next_review = 2026-01-12, checking on 2026-01-10 = 2 days early
      local score = scheduler.overdue_score(state, '2026-01-10')
      assert.is_true(score < 0)
    end)

    it('returns zero when due exactly today', function()
      local state = scheduler.init_concept('1.1', 2, '2026-01-10')
      -- next_review = 2026-01-12
      local score = scheduler.overdue_score(state, '2026-01-12')
      assert.equals(0, score)
    end)

    it('ranks lower-star concepts as more urgent', function()
      local state_1star = scheduler.init_concept('1.1', 1, '2026-01-01')
      local state_3star = scheduler.init_concept('1.2', 3, '2026-01-01')
      -- Both overdue by same amount from their respective next_review
      local score_1 = scheduler.overdue_score(state_1star, '2026-01-20')
      local score_3 = scheduler.overdue_score(state_3star, '2026-01-20')
      assert.is_true(score_1 > score_3)
    end)
  end)

  describe('get_overdue', function()
    it('returns empty list when nothing is overdue', function()
      local spaced_rep = {
        motion = scheduler.init_concept('1.1', 2, '2026-01-10'),
      }
      local overdue = scheduler.get_overdue(spaced_rep, '2026-01-10')
      assert.equals(0, #overdue)
    end)

    it('returns overdue concepts sorted by urgency', function()
      local spaced_rep = {
        motion = scheduler.init_concept('1.1', 2, '2026-01-01'),
        yank = scheduler.init_concept('1.2', 3, '2026-01-01'),
      }
      local overdue = scheduler.get_overdue(spaced_rep, '2026-01-20')
      assert.is_true(#overdue >= 1)
      -- First entry should have highest score
      if #overdue >= 2 then
        assert.is_true(overdue[1].score >= overdue[2].score)
      end
    end)

    it('includes concept_id in results', function()
      local spaced_rep = {
        motion = scheduler.init_concept('1.1', 1, '2026-01-01'),
      }
      local overdue = scheduler.get_overdue(spaced_rep, '2026-01-20')
      assert.equals(1, #overdue)
      assert.equals('motion', overdue[1].concept_id)
    end)
  end)

  describe('get_due_count', function()
    it('returns 0 when empty', function()
      assert.equals(0, scheduler.get_due_count({}, '2026-01-10'))
    end)

    it('counts overdue concepts', function()
      local spaced_rep = {
        motion = scheduler.init_concept('1.1', 1, '2026-01-01'),
        yank = scheduler.init_concept('1.2', 2, '2026-01-01'),
        paste = scheduler.init_concept('1.3', 3, '2026-01-10'), -- not due yet
      }
      local count = scheduler.get_due_count(spaced_rep, '2026-01-10')
      assert.equals(2, count) -- motion and yank are overdue
    end)
  end)

  describe('get_drill_queue', function()
    it('returns at most n concepts', function()
      local spaced_rep = {}
      for i = 1, 10 do
        spaced_rep['concept_' .. i] = scheduler.init_concept('1.' .. i, 1, '2026-01-01')
      end
      local queue = scheduler.get_drill_queue(spaced_rep, 3, '2026-01-20')
      assert.equals(3, #queue)
    end)

    it('returns all if fewer than n are overdue', function()
      local spaced_rep = {
        motion = scheduler.init_concept('1.1', 1, '2026-01-01'),
      }
      local queue = scheduler.get_drill_queue(spaced_rep, 5, '2026-01-20')
      assert.equals(1, #queue)
    end)

    it('defaults to 3 when n not specified', function()
      local spaced_rep = {}
      for i = 1, 10 do
        spaced_rep['concept_' .. i] = scheduler.init_concept('1.' .. i, 1, '2026-01-01')
      end
      local queue = scheduler.get_drill_queue(spaced_rep, nil, '2026-01-20')
      assert.equals(3, #queue)
    end)
  end)

  describe('register_lesson_concepts', function()
    it('adds new concepts to spaced_rep', function()
      local spaced_rep = {}
      local lesson = { id = '1.1', concepts = { 'motion-h', 'motion-j' } }
      scheduler.register_lesson_concepts(spaced_rep, lesson, 2, '2026-01-10')
      assert.is_not_nil(spaced_rep['motion-h'])
      assert.is_not_nil(spaced_rep['motion-j'])
    end)

    it('adds source lesson to existing concepts', function()
      local spaced_rep = {
        ['motion-h'] = scheduler.init_concept('1.1', 2, '2026-01-05'),
      }
      local lesson = { id = '2.1', concepts = { 'motion-h' } }
      scheduler.register_lesson_concepts(spaced_rep, lesson, 3, '2026-01-10')
      assert.same({ '1.1', '2.1' }, spaced_rep['motion-h'].source_lessons)
    end)

    it('handles lessons without concepts field', function()
      local spaced_rep = {}
      local lesson = { id = '1.1' }
      local result = scheduler.register_lesson_concepts(spaced_rep, lesson, 2, '2026-01-10')
      assert.same({}, result)
    end)
  end)
end)
