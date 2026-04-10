-- stone/ui/lesson_pane.lua
-- Single-purpose: build instruction pane content using nvim-float ContentBuilder.
-- Dependencies: nvim-float (ContentBuilder only), lib/events

local M = {}

---Build star display spans.
---@param stars integer earned stars (0-3)
---@param max_stars integer total possible stars
---@return table[] spans
local function build_star_spans(stars, max_stars)
  local spans = {}
  for i = 1, max_stars do
    if i <= stars then
      table.insert(spans, { text = '★ ', style = 'stone_star_filled' })
    else
      table.insert(spans, { text = '☆ ', style = 'stone_star_empty' })
    end
  end
  return spans
end

---Build a text progress bar as spans.
---@param current integer
---@param total integer
---@param width integer bar character width
---@return table[] spans
local function build_progress_bar(current, total, width)
  local ratio = total > 0 and (current / total) or 0
  local filled = math.floor(ratio * width)
  local empty = width - filled

  return {
    { text = string.rep('█', filled), style = 'stone_progress_filled' },
    { text = string.rep('░', empty), style = 'stone_progress_empty' },
    { text = string.format(' %d/%d', current, total), style = 'muted' },
  }
end

---Get the lesson pane buffer from state, validating it exists.
---@param state State
---@return integer? bufnr
local function get_lesson_buf(state)
  local bufnr = state:get('session.lesson_buf')
  if bufnr and vim.api.nvim_buf_is_valid(bufnr) then
    return bufnr
  end
  return nil
end

---Render ContentBuilder output into the lesson pane buffer.
---@param bufnr integer lesson pane buffer number
---@param cb table ContentBuilder instance
local function render_cb(bufnr, cb)
  local ns = vim.api.nvim_create_namespace('stone_lesson_pane')
  -- Temporarily make buffer modifiable for rendering
  vim.api.nvim_buf_set_option(bufnr, 'modifiable', true)
  cb:render_to_buffer(bufnr, ns)
  vim.api.nvim_buf_set_option(bufnr, 'modifiable', false)
end

---Render the header section (belt, title, stars) into a ContentBuilder.
---@param cb table ContentBuilder
---@param state State
---@param lesson table
local function render_header(cb, state, lesson)
  local belt_style = 'stone_belt_' .. lesson.belt_name

  cb:blank()
  cb:spans({
    { text = '  Belt: ', style = 'label' },
    { text = lesson.belt_name:upper(), style = belt_style },
    { text = string.format('  Lesson %s', lesson.id), style = 'muted' },
  })
  cb:blank()

  cb:styled('  ' .. lesson.title, 'stone_title')
  cb:blank()

  local progress = state:get('progress.lessons.' .. lesson.id) or {}
  local stars = progress.stars or 0
  local star_spans = build_star_spans(stars, 3)
  table.insert(star_spans, 1, { text = '  ', style = 'muted' })
  cb:spans(star_spans)
  cb:blank()
end

---Render the lesson intro phase (concept explanation before exercises begin).
---@param state State
---@param lesson table lesson definition
---@param resume_index? integer exercise index to resume from (nil or 1 = fresh start)
function M.render_intro(state, lesson, resume_index)
  local bufnr = get_lesson_buf(state)
  if not bufnr then
    return
  end

  local intro = lesson.intro
  if not intro then
    return
  end

  local resuming = resume_index and resume_index > 1

  local nf = require('nvim-float')
  local cb = nf.content_builder()

  render_header(cb, state, lesson)

  -- Resume banner
  if resuming then
    cb:separator()
    cb:blank()
    cb:styled('  RESUMING LESSON', 'stone_success')
    cb:blank()
    cb:spans({
      { text = string.format('  Picking up at exercise %d of %d', resume_index, #lesson.exercises), style = 'muted' },
    })
    cb:blank()

    -- Progress bar
    local bar_spans = build_progress_bar(resume_index - 1, #lesson.exercises, 25)
    table.insert(bar_spans, 1, { text = '  ', style = 'muted' })
    cb:spans(bar_spans)
    cb:blank()
  end

  -- Introduction section
  cb:separator()
  cb:blank()
  cb:styled('  INTRODUCTION', 'stone_objective')
  cb:blank()

  -- Wrap intro text at ~60 chars for readability
  local text = intro.text or ''
  local words = {}
  for word in text:gmatch('%S+') do
    table.insert(words, word)
  end
  local line = '  '
  for _, word in ipairs(words) do
    if #line + #word + 1 > 62 then
      cb:text(line)
      line = '  ' .. word
    else
      line = line .. (line == '  ' and '' or ' ') .. word
    end
  end
  if line ~= '  ' then
    cb:text(line)
  end
  cb:blank()

  -- Key takeaways
  if intro.key_takeaways and #intro.key_takeaways > 0 then
    cb:separator()
    cb:blank()
    cb:styled('  KEY TAKEAWAYS', 'label')
    cb:blank()
    for _, takeaway in ipairs(intro.key_takeaways) do
      cb:spans({
        { text = '  • ', style = 'stone_star_filled' },
        { text = takeaway, style = 'stone_hint' },
      })
    end
    cb:blank()
  end

  -- Keys introduced
  if lesson.keys_introduced and #lesson.keys_introduced > 0 then
    cb:separator()
    cb:blank()
    cb:spans({
      { text = '  KEYS: ', style = 'label' },
      { text = table.concat(lesson.keys_introduced, '  '), style = 'stone_keystroke' },
    })
    cb:blank()
  end

  -- Exercise count preview
  cb:separator()
  cb:blank()
  cb:spans({
    { text = '  Exercises: ', style = 'label' },
    { text = tostring(#lesson.exercises), style = 'muted' },
    { text = string.format('  (~%d min)', lesson.estimated_minutes or 5), style = 'stone_timer' },
  })
  cb:blank()

  -- Prompt to begin/continue
  cb:separator()
  cb:blank()
  if resuming then
    cb:styled('  Press <Enter> to continue...', 'stone_objective')
  else
    cb:styled('  Press <Enter> to begin exercises...', 'stone_objective')
  end
  cb:blank()

  render_cb(bufnr, cb)
end

---Render the lesson pane for the current exercise (in-progress state).
---@param state State
---@param lesson table lesson definition
---@param exercise_index integer
---@param hints_revealed integer
function M.render(state, lesson, exercise_index, hints_revealed)
  local bufnr = get_lesson_buf(state)
  if not bufnr then
    return
  end

  local nf = require('nvim-float')
  local cb = nf.content_builder()
  local exercise = lesson.exercises[exercise_index]

  render_header(cb, state, lesson)

  -- Objective
  cb:separator()
  cb:styled('  OBJECTIVE:', 'stone_objective')
  cb:text('  ' .. exercise.instruction)
  cb:blank()

  -- Keys introduced
  if lesson.keys_introduced and #lesson.keys_introduced > 0 then
    cb:spans({
      { text = '  KEYS: ', style = 'label' },
      { text = table.concat(lesson.keys_introduced, '  '), style = 'stone_keystroke' },
    })
    cb:blank()
  end

  -- Hints (hidden/revealed based on count)
  cb:separator()
  cb:styled('  HINTS', 'label')
  local hints = exercise.hints or {}
  for i, hint_text in ipairs(hints) do
    if i <= hints_revealed then
      cb:spans({
        { text = string.format('  [%d] ', i), style = 'muted' },
        { text = hint_text, style = 'stone_hint' },
      })
    else
      cb:spans({
        { text = string.format('  [%d] ', i), style = 'muted' },
        { text = string.rep('─', 30), style = 'stone_hint_hidden' },
      })
    end
  end
  cb:blank()

  -- Exercise progress bar
  cb:separator()
  cb:styled('  PROGRESS', 'label')
  local bar_spans = build_progress_bar(exercise_index - 1, #lesson.exercises, 25)
  table.insert(bar_spans, 1, { text = '  ', style = 'muted' })
  cb:spans(bar_spans)
  cb:blank()

  -- Controls reminder
  cb:separator()
  cb:muted('  :Stone hint  :Stone reset')
  cb:muted('  :Stone skip  :Stone quit')

  render_cb(bufnr, cb)
end

---Render the lesson pane in exercise-complete state (stars + all hints revealed).
---@param state State
---@param lesson table lesson definition
---@param exercise_index integer
---@param is_last_exercise boolean
function M.render_complete(state, lesson, exercise_index, is_last_exercise)
  local bufnr = get_lesson_buf(state)
  if not bufnr then
    return
  end

  local nf = require('nvim-float')
  local cb = nf.content_builder()
  local exercise = lesson.exercises[exercise_index]

  render_header(cb, state, lesson)

  -- Success banner
  cb:separator()
  cb:blank()
  if is_last_exercise then
    cb:styled('  LESSON COMPLETE!', 'stone_success')
  else
    cb:styled('  EXERCISE COMPLETE!', 'stone_success')
  end
  cb:blank()

  -- Show objective as completed
  cb:spans({
    { text = '  ✓ ', style = 'stone_success' },
    { text = exercise.instruction, style = 'muted' },
  })
  cb:blank()

  -- Stars and scoring
  local result = state:get('current.result')
  if result and is_last_exercise then
    -- Real scoring from coordinator
    cb:styled('  RATING:', 'label')
    local star_spans = build_star_spans(result.stars, 3)
    table.insert(star_spans, 1, { text = '  ', style = 'muted' })
    cb:spans(star_spans)
    cb:blank()

    cb:spans({
      { text = '  XP Earned: ', style = 'label' },
      { text = string.format('+%d XP', result.xp), style = 'stone_xp' },
    })
    cb:spans({
      { text = '  Keystrokes: ', style = 'label' },
      { text = string.format('%d (par: %d)', result.keystrokes, result.par), style = 'muted' },
    })
    cb:spans({
      { text = '  Time: ', style = 'label' },
      { text = string.format('%ds', result.elapsed or 0), style = 'stone_timer' },
    })
    cb:spans({
      { text = '  Hints Used: ', style = 'label' },
      { text = tostring(result.hints_used), style = 'muted' },
    })
    cb:blank()
    cb:spans({
      { text = '  Total XP: ', style = 'label' },
      { text = string.format('%d', result.total_xp), style = 'stone_xp' },
      { text = string.format('  Level %d (%s)', result.level, result.rank), style = 'muted' },
    })
    cb:blank()
  else
    -- Mid-lesson exercise complete (no scoring yet)
    cb:styled('  EXERCISE PASSED', 'label')
    cb:blank()
  end

  -- All hints revealed
  local hints = exercise.hints or {}
  if #hints > 0 then
    cb:separator()
    cb:styled('  HINTS (revealed)', 'label')
    for i, hint_text in ipairs(hints) do
      cb:spans({
        { text = string.format('  [%d] ', i), style = 'muted' },
        { text = hint_text, style = 'stone_hint' },
      })
    end
    cb:blank()
  end

  -- Progress bar (mark current exercise as done)
  cb:separator()
  cb:styled('  PROGRESS', 'label')
  local bar_spans = build_progress_bar(exercise_index, #lesson.exercises, 25)
  table.insert(bar_spans, 1, { text = '  ', style = 'muted' })
  cb:spans(bar_spans)
  cb:blank()

  -- Next action prompt
  cb:separator()
  cb:blank()
  if is_last_exercise then
    cb:styled('  Press <Enter> to finish lesson', 'stone_objective')
  else
    cb:styled('  Press <Enter> for next exercise', 'stone_objective')
  end
  cb:muted('  :Stone quit to exit')

  render_cb(bufnr, cb)
end

return M
