-- stone/engine/runner.lua
-- Single-purpose: lesson lifecycle coordinator (start -> exercises -> complete).
-- Dependencies: lib/events, ui/lesson_pane, ui/workspace, engine/timer, engine/input

local M = {}

---@type function? unsubscribe for exercise:complete
local unsub_complete = nil

---@type boolean guard against multiple completion fires
local completing = false

---@type integer? keymap buffer for Enter-to-continue
local continue_buf = nil

---Start a lesson, optionally resuming from saved progress.
---@param lesson table lesson definition
---@param events EventBus
---@param state State
---@param resume_state? table { exercise_index: integer, total_keystrokes: integer, hints_revealed: integer, elapsed_seconds: number }
function M.start(lesson, events, state, resume_state)
  completing = false
  state:set('current.lesson', lesson)
  state:set('current.keystrokes', 0)
  state:set('current.hints_revealed', 0)

  -- Restore accumulated stats from a previous session, or start fresh
  if resume_state then
    state:set('current.total_keystrokes', resume_state.total_keystrokes or 0)
    state:set('current.elapsed_seconds', resume_state.elapsed_seconds or 0)
  else
    state:set('current.total_keystrokes', 0)
    state:set('current.elapsed_seconds', 0)
  end

  -- Subscribe to exercise completion
  if unsub_complete then
    unsub_complete()
  end
  unsub_complete = events:on('exercise:complete', function(data)
    M._on_exercise_complete(events, state, data)
  end)

  -- Determine which exercise to start on
  local start_index = (resume_state and resume_state.exercise_index) or 1

  -- Show intro phase if lesson has intro content
  if lesson.intro and lesson.intro.text then
    -- Don't set exercise_index yet — the checker guards on it being nil,
    -- so no validation runs during the intro phase.
    state:set('current.exercise_index', nil)
    M._show_intro(events, state, lesson, start_index)
  else
    -- No intro — set exercise index and start immediately
    state:set('current.exercise_index', start_index)
    M._start_tracking(events, state)
    M._load_exercise(events, state)
  end

  events:emit('lesson:start', { lesson = lesson })
end

---Show the lesson intro phase and wait for Enter to begin exercises.
---@param events EventBus
---@param state State
---@param lesson table
---@param start_index integer exercise index to start on (1 for fresh, >1 for resume)
function M._show_intro(events, state, lesson, start_index)
  -- Render intro in lesson pane (with resume progress if applicable)
  require('stone.ui.lesson_pane').render_intro(state, lesson, start_index)

  -- Set workspace to a clean state with intro message
  local workspace_buf = state:get('session.workspace_buf')
  if workspace_buf and vim.api.nvim_buf_is_valid(workspace_buf) then
    -- Ensure buffer is modifiable (may have been locked by a previous intro)
    vim.api.nvim_buf_set_option(workspace_buf, 'modifiable', true)
    local resuming = start_index > 1
    local lines
    if resuming then
      lines = {
        '',
        string.format('  Resuming exercise %d of %d.', start_index, #lesson.exercises),
        '',
        '  Read the introduction on the right pane.',
        '',
        '  Press <Enter> when ready to continue.',
        '',
      }
    else
      lines = {
        '',
        '  Read the introduction on the right pane.',
        '',
        '  Press <Enter> when ready to begin.',
        '',
      }
    end
    vim.api.nvim_buf_set_lines(workspace_buf, 0, -1, false, lines)
    vim.api.nvim_buf_set_option(workspace_buf, 'filetype', 'markdown')
    vim.api.nvim_buf_set_option(workspace_buf, 'modifiable', false)
  end

  -- Play demo if lesson has one
  if lesson.intro.demo then
    local demo_ok, demo = pcall(require, 'stone.engine.demo')
    if demo_ok then
      demo.play(events, state, lesson.intro.demo, function()
        -- After demo, set up Enter keymap to start exercises
        M._set_intro_continue_keymap(events, state, start_index)
      end)
      return
    end
  end

  -- No demo — just set up Enter keymap
  M._set_intro_continue_keymap(events, state, start_index)
end

---Set a temporary <Enter> keymap to transition from intro to exercises.
---@param events EventBus
---@param state State
---@param start_index integer exercise index to begin on
function M._set_intro_continue_keymap(events, state, start_index)
  local workspace_buf = state:get('session.workspace_buf')
  if not workspace_buf or not vim.api.nvim_buf_is_valid(workspace_buf) then
    return
  end

  continue_buf = workspace_buf

  vim.keymap.set('n', '<CR>', function()
    M._clear_continue_keymap()
    -- Re-enable modifiable for exercises
    if workspace_buf and vim.api.nvim_buf_is_valid(workspace_buf) then
      vim.api.nvim_buf_set_option(workspace_buf, 'modifiable', true)
    end
    -- Set exercise index now that exercises are actually beginning
    state:set('current.exercise_index', start_index)
    -- Start input capture and timer now that exercises are beginning
    M._start_tracking(events, state)
    M._load_exercise(events, state)
  end, { buffer = workspace_buf, nowait = true, desc = 'Stone: begin exercises' })
end

---Start input capture for exercise tracking.
---Timer starts automatically on the first keystroke (see input.lua).
---@param events EventBus
---@param state State
function M._start_tracking(events, state)
  require('stone.engine.input').start(events, state)
end

---Get the previous exercise (for teardown), or nil if this is the first.
---@param state State
---@param lesson table
---@param current_index integer
---@return table?
function M._get_previous_exercise(state, lesson, current_index)
  if current_index > 1 then
    return lesson.exercises[current_index - 1]
  end
  return nil
end

---Load the current exercise into the workspace.
---@param events EventBus
---@param state State
function M._load_exercise(events, state)
  local lesson = state:get('current.lesson')
  local exercise_index = state:get('current.exercise_index')
  if not lesson or not exercise_index then
    return
  end

  local exercise = lesson.exercises[exercise_index]
  if not exercise then
    return
  end

  -- Reset completion guard for new exercise
  completing = false

  -- Reset per-exercise stats (keystrokes, command log, checkpoints)
  -- Timer will start on the first keystroke (see input.lua)
  require('stone.engine.input').reset(state)
  state:set('current.checkpoint_index', 1)

  -- Remove any pending continue keymap
  M._clear_continue_keymap()

  -- Tear down previous exercise if it had a teardown function
  local prev_exercise = M._get_previous_exercise(state, lesson, exercise_index)
  if prev_exercise and type(prev_exercise.teardown) == 'function' then
    pcall(prev_exercise.teardown)
  end

  -- Tear down mock LSP from previous exercise if it was active
  local lsp_mock = require('stone.engine.lsp_mock')
  if lsp_mock.is_active() then
    lsp_mock.teardown()
  end

  -- Clean up secondary buffers from previous exercise
  local session = require('stone.engine.session')
  session.cleanup_secondary_buffers(state)

  -- Set up workspace with exercise content
  local workspace = require('stone.ui.workspace')
  workspace.setup_exercise(state, exercise)
  workspace.clear_status(state)

  -- Run exercise setup function (e.g., pre-seed registers for macro exercises)
  if type(exercise.setup) == 'function' then
    pcall(exercise.setup)
  end

  -- Create secondary buffers if exercise defines them
  if exercise.secondary_buffers and #exercise.secondary_buffers > 0 then
    session.create_secondary_buffers(events, state, exercise.secondary_buffers, exercise.layout)
  end

  -- Set up mock LSP environment if exercise requests it
  if exercise.lsp_mock then
    local workspace_buf_for_lsp = state:get('session.workspace_buf')
    if workspace_buf_for_lsp then
      require('stone.engine.lsp_mock').setup(workspace_buf_for_lsp, exercise.lsp_mock)
    end
  end

  -- Start timed challenge if exercise or lesson defines one
  local timed = require('stone.engine.timed_challenge')
  timed.stop()
  local timed_config = exercise.timed_challenge
    or (state:get('current.lesson') and state:get('current.lesson').timed_challenge)
  if timed_config then
    timed.start(events, state, timed_config)
  end

  -- Load key restrictions for this exercise (if any)
  local workspace_buf = state:get('session.workspace_buf')
  if workspace_buf then
    require('stone.engine.restriction').load(exercise, workspace_buf, events)
  end

  -- Render lesson pane
  require('stone.ui.lesson_pane').render(
    state,
    lesson,
    exercise_index,
    state:get('current.hints_revealed') or 0
  )

  -- Notify subscribers (keyboard tracker, future telemetry) that the
  -- exercise is loaded and live. Carries the exercise object so consumers
  -- can read expected_keystrokes, time_par, etc.
  events:emit('exercise:start', {
    exercise = exercise,
    lesson = lesson,
    exercise_index = exercise_index,
  })
end

---Handle exercise completion — show results and wait for Enter.
---@param events EventBus
---@param state State
---@param data table { exercise_index, lesson_id }
function M._on_exercise_complete(events, state, data)
  if completing then
    return
  end
  completing = true

  -- Pause keystroke counting so post-completion keys don't inflate the score
  require('stone.engine.input').pause()

  local lesson = state:get('current.lesson')
  if not lesson then
    return
  end

  local exercise_index = state:get('current.exercise_index')
  local is_last = exercise_index >= #lesson.exercises

  -- Accumulate keystrokes across exercises
  local exercise_keystrokes = state:get('current.keystrokes') or 0
  local total_keystrokes = (state:get('current.total_keystrokes') or 0) + exercise_keystrokes
  state:set('current.total_keystrokes', total_keystrokes)

  -- Stop timer and accumulate elapsed time across exercises
  local timer = require('stone.engine.timer')
  local exercise_elapsed = timer.stop()
  local cumulative = (state:get('current.elapsed_seconds') or 0) + exercise_elapsed
  state:set('current.elapsed_seconds', cumulative)

  -- Show success in workspace
  require('stone.ui.workspace').show_success(state)

  -- For the last exercise, calculate scoring before rendering
  if is_last then
    local elapsed = cumulative

    -- Emit lesson:complete — coordinator will calculate score and set state.current.result
    events:emit('lesson:complete', {
      lesson = lesson,
      lesson_id = lesson.id,
      keystrokes = total_keystrokes,
      hints_used = state:get('current.hints_revealed') or 0,
      elapsed = elapsed,
    })
  end

  -- Render completion view in lesson pane (stars + all hints)
  require('stone.ui.lesson_pane').render_complete(
    state, lesson, exercise_index, is_last
  )

  if is_last then
    -- Wait for Enter before showing results (lesson pane already prompts)
    M._set_results_keymap(events, state)
  else
    -- Set up Enter keymap on workspace buffer to advance to next exercise
    M._set_continue_keymap(events, state, false)
  end
end

---Set a temporary <Enter> keymap on the workspace buffer to show results popup.
---@param events EventBus
---@param state State
function M._set_results_keymap(events, state)
  local workspace_buf = state:get('session.workspace_buf')
  if not workspace_buf or not vim.api.nvim_buf_is_valid(workspace_buf) then
    return
  end

  continue_buf = workspace_buf

  vim.keymap.set('n', '<CR>', function()
    M._clear_continue_keymap()
    vim.schedule(function()
      require('stone.ui.results').show(events, state,
        function() -- Continue
          M._advance_to_next_lesson(events, state)
        end,
        function() -- Dashboard
          require('stone').quit()
          vim.schedule(function()
            require('stone').dashboard()
          end)
        end,
        function() -- Quit
          require('stone').quit()
        end
      )
    end)
  end, { buffer = workspace_buf, nowait = true, desc = 'Stone: show results' })
end

---Set a temporary <Enter> keymap on the workspace buffer to advance to next exercise.
---@param events EventBus
---@param state State
function M._set_continue_keymap(events, state)
  local workspace_buf = state:get('session.workspace_buf')
  if not workspace_buf or not vim.api.nvim_buf_is_valid(workspace_buf) then
    return
  end

  continue_buf = workspace_buf

  vim.keymap.set('n', '<CR>', function()
    M._clear_continue_keymap()
    state:set('current.exercise_index', state:get('current.exercise_index') + 1)
    state:set('current.hints_revealed', 0)
    M._load_exercise(events, state)
  end, { buffer = workspace_buf, nowait = true, desc = 'Stone: continue' })
end

---Remove the temporary continue keymap.
function M._clear_continue_keymap()
  if continue_buf and vim.api.nvim_buf_is_valid(continue_buf) then
    pcall(vim.keymap.del, 'n', '<CR>', { buffer = continue_buf })
  end
  continue_buf = nil
end

---After lesson complete, try to advance to next lesson or drill.
---@param events EventBus
---@param state State
function M._advance_to_next_lesson(events, state)
  local lesson = state:get('current.lesson')
  if not lesson then
    return
  end

  -- Check if we're in a drill session with queued drills
  if state:get('review.active') then
    local drill_queue = state:get('review.drill_queue') or {}
    local drill_index = (state:get('review.drill_index') or 1) + 1

    if drill_index <= #drill_queue then
      state:set('review.drill_index', drill_index)
      local next_drill = drill_queue[drill_index]
      M.start(next_drill, events, state)
      return
    else
      -- All drills done
      state:set('review.active', false)
      state:set('review.drill_queue', nil)
      state:set('review.drill_index', nil)
      vim.notify('Stone: recall drill session complete!', vim.log.levels.INFO)
      return
    end
  end

  -- Regular lesson flow: advance to next in curriculum
  local registry = require('stone.data.registry')
  local next_lesson = registry.get_next(lesson.id)

  if next_lesson then
    M.start(next_lesson, events, state)
  else
    vim.notify('Stone: all available lessons completed!', vim.log.levels.INFO)
  end
end

---Reset the current exercise to its initial state.
---@param events EventBus
---@param state State
function M.reset(events, state)
  if not state:get('session.active') then
    return
  end

  completing = false
  state:set('current.keystrokes', 0)
  state:set('current.hints_revealed', 0)
  state:set('current.checkpoint_index', 1)
  M._load_exercise(events, state)

  local lesson = state:get('current.lesson')
  local exercise_index = state:get('current.exercise_index')
  events:emit('lesson:reset', { lesson = lesson, exercise_index = exercise_index })
end

---Skip the current lesson with 0 XP.
---@param events EventBus
---@param state State
function M.skip(events, state)
  if not state:get('session.active') then
    return
  end

  local lesson = state:get('current.lesson')
  if lesson then
    events:emit('lesson:complete', {
      lesson = lesson,
      lesson_id = lesson.id,
      keystrokes = 0,
      hints_used = 0,
      elapsed = 0,
      skipped = true,
    })
    vim.notify(string.format('Stone: Skipped "%s" (0 XP)', lesson.title), vim.log.levels.INFO)
    M._advance_to_next_lesson(events, state)
  end
end

---Clean up runner state.
---@param state? State
function M.cleanup(state)
  completing = false
  M._clear_continue_keymap()
  require('stone.engine.restriction').cleanup()
  require('stone.engine.lsp_mock').teardown()
  require('stone.engine.timed_challenge').reset()
  if state then
    require('stone.engine.session').cleanup_secondary_buffers(state)
  end
  if unsub_complete then
    unsub_complete()
    unsub_complete = nil
  end
end

return M
