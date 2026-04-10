-- stone/engine/coordinator.lua
-- Single-purpose: event hub wiring — subscribes to events, calls domain logic, persists results.
-- Dependencies: lib/events, core/scorer, core/stars, core/leveler, core/streaks, core/scheduler, data/store

local M = {}

---@type function[] unsubscribe handles
local unsubs = {}

---Initialize the coordinator — subscribe to all relevant events.
---@param events EventBus
---@param state State
function M.init(events, state)
  M.cleanup()

  local scorer = require('stone.core.scorer')
  local stars_mod = require('stone.core.stars')
  local leveler = require('stone.core.leveler')
  local streaks = require('stone.core.streaks')
  local badges = require('stone.core.badges')
  local scheduler = require('stone.core.scheduler')
  local store = require('stone.data.store')
  local date = require('stone.lib.date')

  -- Wire: dashboard:continue → resume last lesson or find next incomplete
  table.insert(unsubs, events:on('dashboard:continue', function()
    local registry = require('stone.data.registry')
    local progress = state:get('progress') or {}

    -- Resume the last-opened lesson if it exists and hasn't been completed
    local last_id = progress.current_lesson_id
    if last_id then
      local last_lesson = registry.get(last_id)
      if last_lesson then
        local lesson_progress = progress.lessons or {}
        if not lesson_progress[last_id] then
          require('stone').start(last_id, progress.current_lesson_state)
          return
        end
      end
    end

    -- Fall back to the first incomplete lesson
    local next_lesson = registry.get_next_incomplete(progress)
    if next_lesson then
      require('stone').start(next_lesson.id)
    else
      vim.notify('Stone: all available lessons completed!', vim.log.levels.INFO)
    end
  end))

  -- Wire: dashboard:browse → open curriculum browser
  table.insert(unsubs, events:on('dashboard:browse', function()
    require('stone.ui.curriculum_browser').open(events, state)
  end))

  -- Wire: dashboard:achievements → open badge gallery
  table.insert(unsubs, events:on('dashboard:achievements', function()
    require('stone.ui.badge_gallery').open(events, state)
  end))

  -- Wire: dashboard:recall → start recall drill session
  table.insert(unsubs, events:on('dashboard:recall', function()
    require('stone').review()
  end))

  -- Wire: dashboard:daily → start daily challenge
  table.insert(unsubs, events:on('dashboard:daily', function()
    require('stone').daily()
  end))

  -- Wire: dashboard:practice → open practice arena
  table.insert(unsubs, events:on('dashboard:practice', function()
    require('stone.ui.practice_arena').open(events, state)
  end))

  -- Wire: dashboard:stats → open stats view
  table.insert(unsubs, events:on('dashboard:stats', function()
    require('stone.ui.stats_view').open(events, state)
  end))

  -- Wire: lesson:start → persist current lesson + initialize session tracking
  table.insert(unsubs, events:on('lesson:start', function(data)
    -- Save current lesson ID to progress so "Continue" resumes here
    if data and data.lesson and data.lesson.id then
      local is_synthetic = data.lesson.is_drill or data.lesson.is_daily
      if not is_synthetic then
        local progress = state:get('progress') or {}
        progress.current_lesson_id = data.lesson.id
        -- Clear exercise state — it will be rebuilt as exercises complete.
        -- If this is a resume, the runner already restored accumulated stats
        -- from the saved state before emitting lesson:start.
        progress.current_lesson_state = nil
        state:set('progress', progress)
        store.save(progress)
      end
    end

    if not state:get('session.tracking_started') then
      state:set('session.tracking_started', true)
      state:set('session.xp_earned', 0)
      state:set('session.lessons_completed', 0)
      state:set('session.badges_earned', {})
      state:set('session.best_stars', 0)
    end
  end))

  -- Wire: exercise:complete → persist mid-lesson progress for resume
  table.insert(unsubs, events:on('exercise:complete', function(data)
    local lesson = state:get('current.lesson')
    if not lesson then
      return
    end
    local is_synthetic = lesson.is_drill or lesson.is_daily
    if is_synthetic then
      return
    end

    local exercise_index = state:get('current.exercise_index') or 1
    local is_last = exercise_index >= #lesson.exercises
    if is_last then
      -- lesson:complete will clear this
      return
    end

    -- Save progress so the next exercise can be resumed
    local progress = state:get('progress') or {}
    progress.current_lesson_state = {
      exercise_index = exercise_index + 1,
      total_keystrokes = state:get('current.total_keystrokes') or 0,
      hints_revealed = state:get('current.hints_revealed') or 0,
      elapsed_seconds = state:get('current.elapsed_seconds') or 0,
    }
    state:set('progress', progress)
    store.save(progress)
  end))

  -- Wire: key:pressed → live workspace status update
  table.insert(unsubs, events:on('key:pressed', function()
    if not state:get('session.active') then
      return
    end
    local lesson = state:get('current.lesson')
    local exercise_index = state:get('current.exercise_index')
    if not lesson or not exercise_index then
      return
    end
    local exercise = lesson.exercises[exercise_index]
    local workspace = require('stone.ui.workspace')
    local timer = require('stone.engine.timer')
    workspace.update_status(state, {
      keystrokes = state:get('current.keystrokes') or 0,
      par = exercise and exercise.par or nil,
      elapsed = timer.elapsed(),
    })
  end))

  -- Wire: timer:tick → live workspace status update (for time display)
  table.insert(unsubs, events:on('timer:tick', function(data)
    if not state:get('session.active') then
      return
    end
    local lesson = state:get('current.lesson')
    local exercise_index = state:get('current.exercise_index')
    if not lesson or not exercise_index then
      return
    end
    local exercise = lesson.exercises[exercise_index]
    local workspace = require('stone.ui.workspace')
    workspace.update_status(state, {
      keystrokes = state:get('current.keystrokes') or 0,
      par = exercise and exercise.par or nil,
      elapsed = data.elapsed,
    })
  end))

  -- Wire: timed:tick → update workspace with countdown display
  table.insert(unsubs, events:on('timed:tick', function(data)
    if not state:get('session.active') then
      return
    end
    local lesson = state:get('current.lesson')
    local exercise_index = state:get('current.exercise_index')
    if not lesson or not exercise_index then
      return
    end
    local exercise = lesson.exercises[exercise_index]
    local workspace = require('stone.ui.workspace')
    workspace.update_status(state, {
      keystrokes = state:get('current.keystrokes') or 0,
      par = exercise and exercise.par or nil,
      countdown = data.remaining,
      urgency = data.urgency,
    })
  end))

  -- Wire: timed:expired → apply penalty or force-complete
  table.insert(unsubs, events:on('timed:expired', function(data)
    if not state:get('session.active') then
      return
    end
    local action = data.action or 'penalty'
    if action == 'fail' then
      -- Auto-skip with 0 XP
      vim.notify('Stone: Time expired! Exercise skipped.', vim.log.levels.WARN)
      require('stone.engine.runner').skip(events, state)
    else
      -- 'penalty' — let the user continue but mark that time expired
      -- The time_multiplier in scorer will handle the penalty via the large elapsed value
      vim.notify('Stone: Time expired! Finish the exercise for reduced XP.', vim.log.levels.WARN)
      state:set('current.timed_expired', true)
    end
  end))

  -- validation:failed is intentionally not wired to any visual feedback —
  -- flashing red while the user is mid-edit is distracting

  -- Wire: lesson:complete → score → level → streak → persist
  table.insert(unsubs, events:on('lesson:complete', function(data)
    if data.skipped then
      return
    end

    local lesson = data.lesson
    local progress = state:get('progress') or {}

    -- Calculate raw XP from performance
    local raw_xp = scorer.calculate(
      lesson.xp_base,
      data.keystrokes,
      M._get_lesson_par(lesson),
      data.hints_used,
      data.elapsed,
      M._get_lesson_time_par(lesson)
    )

    -- Calculate stars from raw XP (before replay/drill reduction)
    local earned_stars = stars_mod.calculate(raw_xp, lesson.xp_base)

    -- Apply XP modifiers for drills, dailies, and replays
    local total_xp = raw_xp
    local is_replay = false
    local is_drill = lesson.is_drill or false
    local is_daily = lesson.is_daily or false

    if not progress.lessons then
      progress.lessons = {}
    end
    local prev = progress.lessons[lesson.id]

    if is_drill then
      -- Drills award 50% XP (already factored into xp_base via drill_generator,
      -- but we apply the review multiplier here for consistency with design doc)
      -- drill xp_base is already 50% of source belt — no further reduction needed
    elseif is_daily then
      -- Daily challenges: XP only awarded once per day (75% already in xp_base)
      local daily_mod = require('stone.core.daily')
      if daily_mod.is_completed_today(progress.daily) then
        -- Replay of today's daily — no additional XP
        total_xp = 0
        is_replay = true
      end
    elseif prev then
      -- Replay: award 50% of calculated XP
      is_replay = true
      total_xp = math.floor(raw_xp * 0.5)
    end

    -- Star improvement bonus for replays: (new_stars - old_stars) * base_xp * 0.25
    local improvement_xp = 0
    if is_replay and prev and earned_stars > (prev.stars or 0) then
      improvement_xp = math.floor((earned_stars - prev.stars) * lesson.xp_base * 0.25)
      total_xp = total_xp + improvement_xp
    end

    -- Update lesson progress (keep best) — skip for drills and dailies (synthetic IDs)
    if not is_drill and not is_daily then
      if not prev then
        progress.lessons[lesson.id] = {
          stars = earned_stars,
          best_xp = raw_xp,
          best_keystrokes = data.keystrokes,
          best_time_seconds = data.elapsed,
          attempts = 1,
          hints_used = data.hints_used,
          first_completed_at = date.now(),
          last_completed_at = date.now(),
        }
      else
        prev.attempts = (prev.attempts or 0) + 1
        prev.last_completed_at = date.now()
        if raw_xp > (prev.best_xp or 0) then
          prev.best_xp = raw_xp
        end
        if earned_stars > (prev.stars or 0) then
          prev.stars = earned_stars
        end
        if data.keystrokes < (prev.best_keystrokes or math.huge) then
          prev.best_keystrokes = data.keystrokes
        end
        if data.elapsed < (prev.best_time_seconds or math.huge) then
          prev.best_time_seconds = data.elapsed
        end
      end
    end

    -- Update profile XP
    if not progress.profile then
      progress.profile = { total_xp = 0, level = 1, rank = 'Wanderer', current_belt = 1 }
    end
    progress.profile.total_xp = (progress.profile.total_xp or 0) + total_xp

    -- Recalculate level
    local old_level = progress.profile.level or 1
    local new_level, new_rank = leveler.calculate(progress.profile.total_xp)
    progress.profile.level = new_level
    progress.profile.rank = new_rank

    -- Update streak
    if not progress.streak then
      progress.streak = { current = 0, longest = 0, last_date = nil, shield_available = false }
    end
    local new_streak, milestone = streaks.update(progress.streak)
    progress.streak = new_streak

    -- Check badges
    local newly_unlocked = badges.check_all(progress)
    for _, badge in ipairs(newly_unlocked) do
      if not progress.badges then
        progress.badges = {}
      end
      progress.badges[badge.id] = { unlocked_at = date.now() }
    end

    -- Store new badges for results popup
    local new_badge_info = {}
    for _, badge in ipairs(newly_unlocked) do
      table.insert(new_badge_info, { name = badge.name, description = badge.description })
    end
    state:set('current.new_badges', #new_badge_info > 0 and new_badge_info or nil)

    -- Spaced repetition: register or update concepts
    if not progress.spaced_rep then
      progress.spaced_rep = {}
    end
    if lesson.is_drill and lesson.source_concept then
      -- Drill completion: update the reviewed concept's interval/ease
      local concept_state = progress.spaced_rep[lesson.source_concept]
      if concept_state then
        progress.spaced_rep[lesson.source_concept] =
          scheduler.update_after_review(concept_state, earned_stars)
      end
    elseif lesson.concepts and #lesson.concepts > 0 then
      -- Regular lesson: register its concepts into tracking
      scheduler.register_lesson_concepts(progress.spaced_rep, lesson, earned_stars)
    end

    -- Daily challenge: record completion
    if is_daily then
      local daily_mod = require('stone.core.daily')
      progress.daily = daily_mod.record_completion(progress.daily)
      state:set('daily.active', false)
    end

    -- Clear current lesson marker and exercise state now that it's completed
    progress.current_lesson_id = nil
    progress.current_lesson_state = nil

    -- Persist
    state:set('progress', progress)
    store.save(progress)

    -- Emit badge events
    for _, badge in ipairs(newly_unlocked) do
      events:emit('badge:unlocked', { id = badge.id, name = badge.name, category = badge.category })
    end

    -- Emit result events
    events:emit('xp:gained', {
      amount = total_xp,
      total = progress.profile.total_xp,
      stars = earned_stars,
      source = is_daily and 'daily' or (is_drill and 'drill' or (is_replay and 'replay' or 'lesson')),
      improvement_xp = improvement_xp,
    })

    if new_level > old_level then
      events:emit('level:up', { new_level = new_level, rank_title = new_rank })
    end

    if milestone then
      -- Award milestone bonus XP
      if milestone.bonus_xp and milestone.bonus_xp > 0 then
        progress.profile.total_xp = progress.profile.total_xp + milestone.bonus_xp
        total_xp = total_xp + milestone.bonus_xp
        -- Recalculate level after bonus
        new_level, new_rank = leveler.calculate(progress.profile.total_xp)
        progress.profile.level = new_level
        progress.profile.rank = new_rank
      end
      events:emit('streak:milestone', milestone)
    end

    events:emit('streak:updated', progress.streak)

    -- Update session tracking
    state:set('session.xp_earned', (state:get('session.xp_earned') or 0) + total_xp)
    state:set('session.lessons_completed', (state:get('session.lessons_completed') or 0) + 1)
    if earned_stars > (state:get('session.best_stars') or 0) then
      state:set('session.best_stars', earned_stars)
    end
    if #newly_unlocked > 0 then
      local existing = state:get('session.badges_earned') or {}
      for _, badge in ipairs(newly_unlocked) do
        table.insert(existing, { name = badge.name, description = badge.description })
      end
      state:set('session.badges_earned', existing)
    end

    -- Store scoring result on state for UI to read
    state:set('current.result', {
      xp = total_xp,
      stars = earned_stars,
      keystrokes = data.keystrokes,
      par = M._get_lesson_par(lesson),
      elapsed = data.elapsed,
      hints_used = data.hints_used,
      lesson_title = lesson.title,
      level = new_level,
      rank = new_rank,
      total_xp = progress.profile.total_xp,
      is_replay = is_replay,
      is_drill = is_drill,
      is_daily = is_daily,
      improvement_xp = improvement_xp,
    })
  end))
end

---Sum the par values across all exercises in a lesson.
---@param lesson table
---@return integer
function M._get_lesson_par(lesson)
  local total = 0
  for _, ex in ipairs(lesson.exercises or {}) do
    total = total + (ex.par or 10)
  end
  return total
end

---Get the first exercise's time_par (simplified for now).
---@param lesson table
---@return integer?
function M._get_lesson_time_par(lesson)
  for _, ex in ipairs(lesson.exercises or {}) do
    if ex.time_par then
      return ex.time_par
    end
  end
  return nil
end

---Clean up all subscriptions.
function M.cleanup()
  for _, unsub in ipairs(unsubs) do
    unsub()
  end
  unsubs = {}
end

return M
