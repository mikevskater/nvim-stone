-- stone/init.lua
-- Single-purpose: public API surface and dependency wiring.
-- Dependencies: stone.config, stone.lib.events, stone.lib.state

local M = {}

---@type EventBus?
local events

---@type State?
local state

---@type boolean
local initialized = false

---Initialize nvim-stone with user configuration.
---@param user_config table?
function M.setup(user_config)
  if initialized then
    return
  end

  -- 1. Merge user config with defaults
  local config = require('stone.config').merge(user_config)

  -- 2. Create shared instances
  local EventBus = require('stone.lib.events')
  local State = require('stone.lib.state')
  events = EventBus.new()
  state = State.new({}, events)

  -- 3. Register stone styles/highlights with nvim-float
  local theme_ok, theme = pcall(require, 'stone.ui.theme')
  if theme_ok then
    theme.register()
  end

  -- 4. Initialize data store and load progress
  local store = require('stone.data.store')
  store.init()
  local progress, is_first_run = store.load()
  state:set('progress', progress)
  state:set('is_first_run', is_first_run)

  -- 5. Initialize the registry (index all available lessons)
  require('stone.data.registry').load()

  -- 6. Wire the coordinator (events → domain → persistence)
  require('stone.engine.coordinator').init(events, state)

  -- 7. Initialize notifications (subscribes to level/badge/streak events)
  if config.notifications.enabled then
    require('stone.ui.notify').init(events)
  end

  -- 8. Initialize checker (subscribes to workspace events)
  require('stone.engine.checker').init(events, state)

  -- 8. Set up integrations if configured
  if config.statusline then
    -- require('stone.integrations.statusline').init(state)
  end

  initialized = true
end

---Open the dashboard (default :Stone behavior).
function M.dashboard()
  M._ensure_setup()

  -- Show welcome screen on first run
  if state:get('is_first_run') then
    require('stone.ui.welcome').show(events, state)
    state:set('is_first_run', false)
    return
  end

  -- Open the dashboard
  require('stone.ui.dashboard').open(events, state)
end

---Start a specific lesson, optionally resuming from saved exercise progress.
---@param lesson_id string?
---@param resume_state? table saved exercise progress from a previous session
function M.start(lesson_id, resume_state)
  M._ensure_setup()

  -- Find lesson from registry
  local registry = require('stone.data.registry')
  local lesson = registry.get(lesson_id or 'test.1')

  if not lesson then
    vim.notify('Stone: lesson not found: ' .. tostring(lesson_id), vim.log.levels.WARN)
    return
  end

  -- Check belt unlock gating
  local progress = state:get('progress') or {}
  if not registry.is_belt_unlocked(lesson.belt or 1, progress) then
    vim.notify(
      string.format('Stone: Belt %d is locked — complete more lessons in the previous belt first', lesson.belt or 1),
      vim.log.levels.WARN
    )
    return
  end

  -- Open session layout
  local session = require('stone.engine.session')
  if not session.is_active() then
    local config = require('stone.config').get()
    session.open(events, state, config)

    -- Re-initialize checker (quit() cleans it up, but setup() won't re-run)
    require('stone.engine.checker').init(events, state)
  end

  -- Start the lesson runner (it will start input/timer when exercises begin)
  require('stone.engine.runner').start(lesson, events, state, resume_state)
end

---Reveal the next hint tier.
function M.hint()
  M._ensure_setup()
  if not state:get('session.active') then
    vim.notify('Stone: no active session', vim.log.levels.WARN)
    return
  end

  local hints_revealed = (state:get('current.hints_revealed') or 0) + 1
  state:set('current.hints_revealed', hints_revealed)

  -- Re-render lesson pane with updated hints
  local lesson = state:get('current.lesson')
  local exercise_index = state:get('current.exercise_index')
  if lesson and exercise_index then
    require('stone.ui.lesson_pane').render(
      state, lesson, exercise_index, hints_revealed
    )
  end

  events:emit('hint:revealed', { tier = hints_revealed })
end

---Reset the current exercise.
function M.reset()
  M._ensure_setup()
  require('stone.engine.input').reset(state)
  local timer = require('stone.engine.timer')
  timer.start()
  timer.start_live(events)
  require('stone.engine.runner').reset(events, state)
end

---Skip the current lesson.
function M.skip()
  M._ensure_setup()
  require('stone.engine.runner').skip(events, state)
end

---Quit the current session (show summary if work was done).
---Re-entrant-safe: a no-op if no session is active. This matters because
---:q on a Stone window routes WinClosed → session → require('stone').quit(),
---and the cascade of WinClosed events fired as we tear down the windows
---would otherwise re-enter M.quit and queue duplicate summary popups.
function M.quit()
  M._ensure_setup()
  if not state:get('session.active') then return end

  -- Show session summary if any lessons were completed
  local session_lessons = state:get('session.lessons_completed') or 0
  local session_xp = state:get('session.xp_earned') or 0

  local function do_close()
    require('stone.engine.input').stop()
    require('stone.engine.timer').reset()
    require('stone.engine.runner').cleanup(state)
    require('stone.engine.checker').cleanup()
    require('stone.engine.session').close()
    state:set('session.active', false)
    state:set('session.tracking_started', nil)
    state:set('current.lesson', nil)
  end

  if session_lessons > 0 or session_xp > 0 then
    -- Close session first, then show summary popup
    require('stone.engine.input').stop()
    require('stone.engine.timer').reset()
    require('stone.engine.runner').cleanup(state)
    require('stone.engine.checker').cleanup()
    require('stone.engine.session').close()
    state:set('session.active', false)

    vim.schedule(function()
      require('stone.ui.session_summary').show(state, function()
        state:set('session.tracking_started', nil)
        state:set('current.lesson', nil)
      end)
    end)
  else
    do_close()
  end
end

---Start a recall drill session from overdue spaced repetition concepts.
function M.review()
  M._ensure_setup()

  local progress = state:get('progress') or {}
  local spaced_rep = progress.spaced_rep or {}

  local scheduler = require('stone.core.scheduler')
  local due_count = scheduler.get_due_count(spaced_rep)

  if due_count == 0 then
    vim.notify('Stone: no concepts due for review — keep learning!', vim.log.levels.INFO)
    return
  end

  -- Get top 3 overdue concepts and generate drills
  local drill_queue = scheduler.get_drill_queue(spaced_rep, 3)
  local registry = require('stone.data.registry')
  local drill_gen = require('stone.core.drill_generator')

  local drills = drill_gen.generate_drills(drill_queue, function(lesson_id)
    return registry.get(lesson_id)
  end)

  if #drills == 0 then
    vim.notify('Stone: could not generate drills — source lessons not found', vim.log.levels.WARN)
    return
  end

  -- Start the first drill (runner will handle it like a regular lesson)
  local drill = drills[1]

  -- Store remaining drills for chaining
  state:set('review.drill_queue', drills)
  state:set('review.drill_index', 1)
  state:set('review.active', true)

  -- Open session layout if not already active
  local session = require('stone.engine.session')
  if not session.is_active() then
    local config = require('stone.config').get()
    session.open(events, state, config)
    require('stone.engine.checker').init(events, state)
  end

  -- Start the drill (runner handles input/timer start)
  require('stone.engine.runner').start(drill, events, state)

  vim.notify(
    string.format('Stone: %d concept%s due for review — starting drill 1/%d',
      due_count, due_count == 1 and '' or 's', #drills),
    vim.log.levels.INFO
  )
end

---Start the daily challenge.
function M.daily()
  M._ensure_setup()

  local progress = state:get('progress') or {}
  local spaced_rep = progress.spaced_rep or {}

  -- Check if there are any completed concepts to draw from
  local daily = require('stone.core.daily')
  local concept_ids, concept_lessons = daily.extract_concepts(spaced_rep)

  if #concept_ids == 0 then
    vim.notify('Stone: complete some lessons first to unlock daily challenges!', vim.log.levels.INFO)
    return
  end

  local today = require('stone.lib.date').today()

  -- Check if already completed today
  local daily_state = progress.daily or nil
  if daily.is_completed_today(daily_state, today) then
    vim.notify('Stone: daily challenge already completed today — come back tomorrow!', vim.log.levels.INFO)
    return
  end

  -- Generate today's challenge
  local registry = require('stone.data.registry')
  local challenge = daily.generate(today, concept_ids, concept_lessons, function(lesson_id)
    return registry.get(lesson_id)
  end)

  if not challenge then
    vim.notify('Stone: could not generate daily challenge — source lessons not found', vim.log.levels.WARN)
    return
  end

  -- Mark as daily session
  state:set('daily.active', true)
  state:set('daily.challenge', challenge)

  -- Open session layout if not already active
  local session = require('stone.engine.session')
  if not session.is_active() then
    local config = require('stone.config').get()
    session.open(events, state, config)
    require('stone.engine.checker').init(events, state)
  end

  -- Start the challenge (runner handles input/timer start)
  require('stone.engine.runner').start(challenge, events, state)

  vim.notify(
    string.format("Stone: today's daily challenge — %s", challenge.title),
    vim.log.levels.INFO
  )
end

---Show detailed stats and analytics.
function M.stats()
  M._ensure_setup()
  require('stone.ui.stats_view').open(events, state)
end

---Show quick progress summary.
function M.progress()
  M._ensure_setup()
  local progress = state:get('progress') or {}
  local profile = progress.profile or {}
  local streak = progress.streak or {}
  vim.notify(string.format(
    'Stone: Level %d (%s) | XP: %d | Streak: %d days',
    profile.level or 1,
    profile.rank or 'Wanderer',
    profile.total_xp or 0,
    streak.current or 0
  ), vim.log.levels.INFO)
end

---Toggle the keyboard visualization pane at runtime.
---Flips config.keyboard.enabled. If a session is active, the pane is
---created or torn down to match. Otherwise the new value applies on the
---next session open.
function M.keyboard_toggle()
  M._ensure_setup()

  local config = require('stone.config').get()
  config.keyboard = config.keyboard or {}
  config.keyboard.enabled = not config.keyboard.enabled

  local now_enabled = config.keyboard.enabled

  if not state:get('session.active') then
    vim.notify(
      'Stone: keyboard pane ' .. (now_enabled and 'enabled' or 'disabled')
        .. ' — applies on next session',
      vim.log.levels.INFO
    )
    return
  end

  local session = require('stone.engine.session')
  if now_enabled then
    -- Only open the pane mid-session if an exercise is actually active.
    -- Otherwise the user is on the intro/completion screen and the pane
    -- will appear automatically on the next exercise:start.
    if state:get('current.exercise_index') then
      local opened = session.open_keyboard_pane(events, config, state)
      if opened then
        vim.notify('Stone: keyboard pane enabled', vim.log.levels.INFO)
      else
        vim.notify(
          'Stone: keyboard pane could not open (window too short or geometry missing)',
          vim.log.levels.WARN
        )
      end
    else
      vim.notify('Stone: keyboard pane enabled — appears on next exercise', vim.log.levels.INFO)
    end
  else
    session.close_keyboard_pane()
    vim.notify('Stone: keyboard pane disabled', vim.log.levels.INFO)
  end
end

---Reset all progress after user confirmation.
function M.reset_all()
  M._ensure_setup()
  vim.ui.input({ prompt = 'Reset ALL progress? Type "yes" to confirm: ' }, function(input)
    if input ~= 'yes' then
      vim.notify('Stone: reset cancelled', vim.log.levels.INFO)
      return
    end
    local store = require('stone.data.store')
    local progress, _ = store.load()
    -- Overwrite with empty state by re-saving a fresh load
    local fs = require('stone.lib.fs')
    local path = store.get_path()
    fs.delete_file(path)
    local fresh, is_first = store.load()
    state:set('progress', fresh)
    state:set('is_first_run', is_first)
    vim.notify('Stone: all progress has been reset', vim.log.levels.INFO)
  end)
end

---Ensure setup() has been called, auto-call with defaults if not.
function M._ensure_setup()
  if not initialized then
    M.setup()
  end
end

return M
