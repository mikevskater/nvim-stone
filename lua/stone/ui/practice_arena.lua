-- stone/ui/practice_arena.lua
-- Single-purpose: practice arena — browse and replay completed lessons for better scores.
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

---Get completed lessons for a belt.
---@param belt_num integer
---@param lessons table[]
---@param lesson_progress table
---@return table[] completed lessons with progress info
local function get_completed(belt_num, lessons, lesson_progress)
  local result = {}
  for _, lesson in ipairs(lessons) do
    local lp = lesson_progress[lesson.id]
    if lp then
      table.insert(result, { lesson = lesson, progress = lp })
    end
  end
  return result
end

---Open the practice arena floating window.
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

  -- Count total completed lessons
  local total_completed = 0
  for _, _ in pairs(lesson_progress) do
    total_completed = total_completed + 1
  end

  if total_completed == 0 then
    vim.notify('Stone: complete some lessons first to unlock Practice Arena!', vim.log.levels.INFO)
    return
  end

  -- Auto-expand first belt with completable lessons that aren't 3-star
  for _, belt in ipairs(BELTS) do
    local lessons = registry.get_belt_lessons(belt.num)
    local completed = get_completed(belt.num, lessons, lesson_progress)
    for _, entry in ipairs(completed) do
      if (entry.progress.stars or 0) < 3 then
        expanded[belt.num] = true
        break
      end
    end
    if expanded[belt.num] then
      break
    end
  end

  ---@type FloatWindow?
  local win

  ---Rebuild and re-render the content.
  local function render()
    local cb = nf.content_builder()

    cb:blank()
    cb:header('PRACTICE ARENA')
    cb:blank()
    cb:muted('  Replay completed lessons to improve your star ratings.')
    cb:muted('  Replays award 50% XP + bonus for star improvements.')
    cb:blank()
    cb:muted('  j/k navigate  |  Enter select  |  q close')
    cb:blank()
    cb:separator()
    cb:blank()

    local any_shown = false

    for _, belt in ipairs(BELTS) do
      local lessons = registry.get_belt_lessons(belt.num)
      local completed = get_completed(belt.num, lessons, lesson_progress)

      if #completed == 0 then
        goto continue_belt
      end

      any_shown = true
      local is_expanded = expanded[belt.num]
      local chevron = is_expanded and '▾' or '▸'

      -- Count stars for belt summary
      local total_stars = 0
      local max_stars = #completed * 3
      for _, entry in ipairs(completed) do
        total_stars = total_stars + (entry.progress.stars or 0)
      end

      cb:spans({ cb:action(
        string.format('  %s  %s  (%d lessons, %d/%d ★)', chevron, belt.name, #completed, total_stars, max_stars),
        {
          name = 'belt_' .. belt.num,
          on_interact = function()
            expanded[belt.num] = not expanded[belt.num]
            render()
          end,
        }
      ) })

      if is_expanded then
        for _, entry in ipairs(completed) do
          local lesson = entry.lesson
          local lp = entry.progress
          local star_filled, star_empty = star_strings(lp.stars or 0)
          local best_ks = lp.best_keystrokes and string.format('  %dk', lp.best_keystrokes) or ''

          cb:spans({ cb:action(
            string.format('      %s%s %s%s', star_filled, star_empty, lesson.title or lesson.id, best_ks),
            {
              name = 'lesson_' .. lesson.id,
              on_interact = function()
                if win then
                  win:close()
                end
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

    if not any_shown then
      cb:muted('  No completed lessons yet. Go learn something!')
      cb:blank()
    end

    cb:separator()
    cb:blank()
    cb:muted('  j/k navigate  |  Enter select  |  q close')

    if win and win:is_valid() then
      win:update_styled(cb)
      win:enable_element_tracking()
    else
      win = float.create_styled(cb, {
        width = 60,
        height = 40,
        border = 'rounded',
        title = ' Practice Arena ',
        title_pos = 'center',
        keymaps = {
          j = function() win:focus_next_element() end,
          k = function() win:focus_prev_element() end,
          ['<Down>'] = function() win:focus_next_element() end,
          ['<Up>'] = function() win:focus_prev_element() end,
          ['<CR>'] = function() win:interact_at_cursor() end,
          q = function() if win then win:close() end end,
          Q = function() if win then win:close() end end,
        },
      })
      win:enable_element_tracking()
    end
  end

  render()
end

return M
