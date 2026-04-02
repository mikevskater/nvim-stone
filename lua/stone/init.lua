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
  -- require('stone.ui.theme').register()

  -- 4. Wire the coordinator (subscribes to events, connects domain -> persistence)
  -- require('stone.engine.coordinator').init(events, state, require('stone.data.store'))

  -- 5. Set up integrations if configured
  if config.statusline then
    -- require('stone.integrations.statusline').init(state)
  end

  initialized = true
end

---Open the dashboard (default :Stone behavior).
function M.dashboard()
  M._ensure_setup()
  -- require('stone.ui.dashboard').open(events, state)
  vim.notify('Stone: dashboard not yet implemented', vim.log.levels.INFO)
end

---Start a specific lesson.
---@param lesson_id string?
function M.start(lesson_id)
  M._ensure_setup()
  -- require('stone.engine.session').open(events, state)
  -- require('stone.engine.runner').start(lesson_id, events, state)
  vim.notify('Stone: lesson runner not yet implemented', vim.log.levels.INFO)
end

---Reveal the next hint tier.
function M.hint()
  M._ensure_setup()
  -- require('stone.engine.hints').reveal(events, state)
  vim.notify('Stone: hints not yet implemented', vim.log.levels.INFO)
end

---Reset the current exercise.
function M.reset()
  M._ensure_setup()
  -- require('stone.engine.runner').reset(events, state)
  vim.notify('Stone: reset not yet implemented', vim.log.levels.INFO)
end

---Skip the current lesson.
function M.skip()
  M._ensure_setup()
  -- require('stone.engine.runner').skip(events, state)
  vim.notify('Stone: skip not yet implemented', vim.log.levels.INFO)
end

---Quit the current session.
function M.quit()
  M._ensure_setup()
  -- require('stone.engine.session').close()
  -- events:emit('session:closed')
  vim.notify('Stone: quit not yet implemented', vim.log.levels.INFO)
end

---Show quick progress summary.
function M.progress()
  M._ensure_setup()
  vim.notify('Stone: progress not yet implemented', vim.log.levels.INFO)
end

---Ensure setup() has been called, auto-call with defaults if not.
function M._ensure_setup()
  if not initialized then
    M.setup()
  end
end

return M
