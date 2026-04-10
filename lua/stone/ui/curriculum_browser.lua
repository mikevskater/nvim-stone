-- stone/ui/curriculum_browser.lua
-- Single-purpose: navigable belt/lesson tree for browsing the full curriculum.
-- Dependencies: nvim-float, data/registry, lib/events, lib/state

local M = {}

---@type table belt number -> {name, style}
local BELTS = {
  { name = 'White Belt',   style = 'stone_belt_white',   num = 1 },
  { name = 'Yellow Belt',  style = 'stone_belt_yellow',  num = 2 },
  { name = 'Orange Belt',  style = 'stone_belt_orange',  num = 3 },
  { name = 'Green Belt',   style = 'stone_belt_green',   num = 4 },
  { name = 'Blue Belt',    style = 'stone_belt_blue',    num = 5 },
  { name = 'Purple Belt',  style = 'stone_belt_purple',  num = 6 },
  { name = 'Red Belt',     style = 'stone_belt_red',     num = 7 },
  { name = 'Brown Belt',   style = 'stone_belt_brown',   num = 8 },
  { name = 'Steel Belt',   style = 'stone_belt_steel',   num = 9 },
  { name = 'Black Belt',   style = 'stone_belt_black',   num = 10 },
  { name = 'Diamond Belt', style = 'stone_belt_diamond', num = 11 },
  { name = 'Master Belt',  style = 'stone_belt_master',  num = 12 },
}

---Build star display string.
---@param star_count integer
---@return string filled, string empty
local function star_strings(star_count)
  local filled = string.rep('★', star_count)
  local empty = string.rep('☆', 3 - star_count)
  return filled, empty
end

---Get belt completion stats.
---@param belt_num integer
---@param lessons table[] lessons for this belt
---@param lesson_progress table lesson_id -> progress data
---@return integer completed, integer total
local function belt_stats(belt_num, lessons, lesson_progress)
  local completed = 0
  for _, lesson in ipairs(lessons) do
    if lesson_progress[lesson.id] then
      completed = completed + 1
    end
  end
  return completed, #lessons
end

---Open the curriculum browser floating window.
---@param events EventBus
---@param state State
function M.open(events, state)
  local nf = require('nvim-float')
  local float = require('nvim-float.window')
  local registry = require('stone.data.registry')
  local progress = state:get('progress') or {}
  local lesson_progress = progress.lessons or {}

  -- Track which belts are expanded
  local expanded = {}
  -- Auto-expand the current belt (first belt with incomplete lessons)
  for _, belt in ipairs(BELTS) do
    local lessons = registry.get_belt_lessons(belt.num)
    if #lessons > 0 then
      local done, total = belt_stats(belt.num, lessons, lesson_progress)
      if done < total then
        expanded[belt.num] = true
        break
      end
    end
  end

  ---@type FloatWindow?
  local win

  ---Rebuild and re-render the content.
  local function render()
    local cb = nf.content_builder()

    cb:blank()
    cb:header('CURRICULUM')
    cb:blank()
    cb:muted('  j/k navigate  |  Enter select  |  q close')
    cb:blank()
    cb:separator()
    cb:blank()

    for _, belt in ipairs(BELTS) do
      local lessons = registry.get_belt_lessons(belt.num)
      if #lessons == 0 then
        goto continue_belt
      end

      local done, total = belt_stats(belt.num, lessons, lesson_progress)
      local unlocked = registry.is_belt_unlocked(belt.num, progress)
      local is_expanded = expanded[belt.num]
      local chevron = is_expanded and '▾' or '▸'

      -- Belt header row (tracked action — Enter to expand/collapse)
      local progress_text = string.format(' (%d/%d)', done, total)
      local suffix = not unlocked and ' 🔒' or (done == total and ' ✓' or '')

      cb:spans({ cb:action(
        string.format('  %s  %s%s%s', chevron, belt.name, progress_text, suffix),
        {
          name = 'belt_' .. belt.num,
          on_interact = function()
            if not unlocked then
              vim.notify(
                string.format('Stone: %s is locked — complete more of the previous belt', belt.name),
                vim.log.levels.INFO
              )
              return
            end
            expanded[belt.num] = not expanded[belt.num]
            render()
          end,
        }
      ) })

      -- Expanded: show lessons
      if is_expanded then
        for _, lesson in ipairs(lessons) do
          local lp = lesson_progress[lesson.id]
          local star_filled = ''
          local star_empty = ''
          local ex_total = #lesson.exercises
          local ex_done = 0

          if lp then
            star_filled, star_empty = star_strings(lp.stars or 0)
            ex_done = ex_total
          else
            star_filled = '   '
            star_empty = ''
            -- Check if this is the in-progress lesson
            local resume = progress.current_lesson_state
            if progress.current_lesson_id == lesson.id and resume then
              ex_done = (resume.exercise_index or 1) - 1
            end
          end

          local ex_label = string.format('(%d/%d)', ex_done, ex_total)

          cb:spans({ cb:action(
            string.format('      %s %s%s %s %s', lp and '●' or '○', star_filled, star_empty, lesson.title or lesson.id, ex_label),
            {
              name = 'lesson_' .. lesson.id,
              on_interact = function()
                if win then
                  win:close()
                end
                vim.notify(string.format('Starting lesson: %s', lesson.title or lesson.id), vim.log.levels.INFO)
                vim.schedule(function()
                  require('stone').start(lesson.id)
                end)
              end,
            }
          ) })
        end
        cb:blank()
      end

      ::continue_belt::
    end

    cb:separator()
    cb:blank()
    cb:muted('  j/k navigate  |  Enter select  |  q close')

    if win and win:is_valid() then
      win:update_styled(cb)
      -- Re-enable element tracking after content update
      win:enable_element_tracking()
    else
      win = float.create_styled(cb, {
        width = 60,
        height = 40,
        border = 'rounded',
        title = ' Browse Curriculum ',
        title_pos = 'center',
        keymaps = {
          j = function() win:focus_next_element() end,
          k = function() win:focus_prev_element() end,
          ['<Down>'] = function() win:focus_next_element() end,
          ['<Up>'] = function() win:focus_prev_element() end,
          ['<CR>'] = function() win:interact_at_cursor() end,
          q = function()
            if win then win:close() end
            vim.schedule(function()
              require('stone.ui.dashboard').open(events, state)
            end)
          end,
          Q = function()
            if win then win:close() end
            vim.schedule(function()
              require('stone.ui.dashboard').open(events, state)
            end)
          end,
        },
      })
      -- Enable element tracking for hover highlighting
      win:enable_element_tracking()
    end
  end

  render()
end

return M
