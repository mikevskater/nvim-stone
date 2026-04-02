-- stone/engine/demo.lua
-- Single-purpose: animated keystroke replay for lesson intros.
-- Dependencies: lib/events

local M = {}

---@type boolean whether a demo is currently playing
local playing = false

---@type integer? timer handle
local timer = nil

---Play an animated keystroke demo in the workspace buffer.
---@param events EventBus
---@param state State
---@param demo table { keystrokes: string, initial_lines: string[]?, delay_ms: integer? }
---@param on_complete function? callback when demo finishes
function M.play(events, state, demo, on_complete)
  if playing then
    return
  end

  local workspace_buf = state:get('session.workspace_buf')
  if not workspace_buf or not vim.api.nvim_buf_is_valid(workspace_buf) then
    if on_complete then on_complete() end
    return
  end

  -- Set initial content if provided
  if demo.initial_lines then
    vim.api.nvim_buf_set_option(workspace_buf, 'modifiable', true)
    vim.api.nvim_buf_set_lines(workspace_buf, 0, -1, false, demo.initial_lines)
  end

  local keystrokes = demo.keystrokes or ''
  local delay = demo.delay_ms or 150
  local keys = M._parse_keystrokes(keystrokes)

  if #keys == 0 then
    if on_complete then on_complete() end
    return
  end

  playing = true
  local idx = 0

  local function step()
    idx = idx + 1
    if idx > #keys or not playing then
      M.stop()
      if on_complete then on_complete() end
      return
    end

    local workspace_win = state:get('session.workspace_win')
    if not workspace_win or not vim.api.nvim_win_is_valid(workspace_win) then
      M.stop()
      if on_complete then on_complete() end
      return
    end

    -- Feed the key to the workspace window
    vim.api.nvim_set_current_win(workspace_win)
    vim.api.nvim_feedkeys(
      vim.api.nvim_replace_termcodes(keys[idx], true, false, true),
      'n', false
    )

    events:emit('demo:keystroke', { key = keys[idx], index = idx, total = #keys })

    timer = vim.fn.timer_start(delay, function()
      vim.schedule(step)
    end)
  end

  -- Start after a brief initial delay
  timer = vim.fn.timer_start(500, function()
    vim.schedule(step)
  end)
end

---Stop a running demo.
function M.stop()
  playing = false
  if timer then
    vim.fn.timer_stop(timer)
    timer = nil
  end
end

---Check if a demo is playing.
---@return boolean
function M.is_playing()
  return playing
end

---Parse a keystroke string into individual key presses.
---Handles <Esc>, <CR>, <C-r>, etc.
---@param str string
---@return string[]
function M._parse_keystrokes(str)
  local keys = {}
  local i = 1
  while i <= #str do
    if str:sub(i, i) == '<' then
      local close = str:find('>', i, true)
      if close then
        table.insert(keys, str:sub(i, close))
        i = close + 1
      else
        table.insert(keys, str:sub(i, i))
        i = i + 1
      end
    else
      table.insert(keys, str:sub(i, i))
      i = i + 1
    end
  end
  return keys
end

return M
