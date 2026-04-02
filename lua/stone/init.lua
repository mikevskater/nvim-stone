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

  -- 4. Initialize data store
  local store = require('stone.data.store')
  store.init()

  -- 5. Load progress (detects first run)
  local progress, is_first_run = store.load()
  state:set('progress', progress)
  state:set('is_first_run', is_first_run)

  -- 6. Initialize checker (subscribes to workspace events)
  require('stone.engine.checker').init(events, state)

  -- 7. Set up integrations if configured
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
    require('stone.ui.welcome').show(events)
    state:set('is_first_run', false)
    return
  end

  -- Dashboard not yet implemented — start first test lesson as demo
  vim.notify('Stone: dashboard coming soon. Starting test lesson...', vim.log.levels.INFO)
  M.start('test.1')
end

---Start a specific lesson.
---@param lesson_id string?
function M.start(lesson_id)
  M._ensure_setup()

  -- Find lesson from test lessons
  local test_lessons = require('stone.data.test_lessons').get_lessons()
  local lesson = nil
  for _, l in ipairs(test_lessons) do
    if l.id == (lesson_id or 'test.1') then
      lesson = l
      break
    end
  end

  if not lesson then
    vim.notify('Stone: lesson not found: ' .. tostring(lesson_id), vim.log.levels.WARN)
    return
  end

  -- Open session layout
  local session = require('stone.engine.session')
  if not session.is_active() then
    local config = require('stone.config').get()
    session.open(events, state, config)
  end

  -- Start the lesson runner
  require('stone.engine.runner').start(lesson, events, state)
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
  local panel_state_val = state:get('session.panel_state')
  local lesson = state:get('current.lesson')
  local exercise_index = state:get('current.exercise_index')
  if panel_state_val and lesson and exercise_index then
    require('stone.ui.lesson_pane').render(
      panel_state_val, state, lesson, exercise_index, hints_revealed
    )
  end

  events:emit('hint:revealed', { tier = hints_revealed })
end

---Reset the current exercise.
function M.reset()
  M._ensure_setup()
  require('stone.engine.runner').reset(events, state)
end

---Skip the current lesson.
function M.skip()
  M._ensure_setup()
  require('stone.engine.runner').skip(events, state)
end

---Quit the current session.
function M.quit()
  M._ensure_setup()
  require('stone.engine.runner').cleanup()
  require('stone.engine.checker').cleanup()
  require('stone.engine.session').close()
  state:set('session.active', false)
  state:set('session.panel_state', nil)
  state:set('current.lesson', nil)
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

---Ensure setup() has been called, auto-call with defaults if not.
function M._ensure_setup()
  if not initialized then
    M.setup()
  end
end

return M
