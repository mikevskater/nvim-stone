-- plugin/stone.lua
-- Single-purpose: register :Stone user command and forward to init.lua.
-- Dependencies: stone.init

if vim.g.loaded_stone then
  return
end
vim.g.loaded_stone = true

vim.api.nvim_create_user_command('Stone', function(opts)
  local stone = require('stone')
  local args = opts.fargs

  if #args == 0 then
    stone.dashboard()
    return
  end

  local subcmd = args[1]
  if subcmd == 'hint' then
    stone.hint()
  elseif subcmd == 'reset' then
    stone.reset()
  elseif subcmd == 'skip' then
    stone.skip()
  elseif subcmd == 'quit' then
    stone.quit()
  elseif subcmd == 'progress' then
    stone.progress()
  elseif subcmd == 'stats' then
    stone.stats()
  elseif subcmd == 'start' then
    stone.start(args[2])
  elseif subcmd == 'review' then
    stone.review()
  elseif subcmd == 'daily' then
    stone.daily()
  elseif subcmd == 'resetall' then
    stone.reset_all()
  elseif subcmd == 'keyboard' then
    if args[2] == 'toggle' then
      stone.keyboard_toggle()
    else
      vim.notify('Stone: usage — :Stone keyboard toggle', vim.log.levels.WARN)
    end
  else
    vim.notify('Stone: unknown command "' .. subcmd .. '"', vim.log.levels.WARN)
  end
end, {
  nargs = '*',
  complete = function(_, line)
    local subcmds = { 'daily', 'hint', 'keyboard', 'progress', 'reset', 'resetall', 'review', 'skip', 'start', 'stats', 'quit' }
    local trimmed = vim.trim(line)
    local trailing_space = line:sub(-1) == ' '
    local parts = vim.split(trimmed, '%s+')

    -- After "Stone keyboard ": suggest 'toggle'
    if parts[2] == 'keyboard' and (trailing_space or #parts >= 3) then
      local prefix = parts[3] or ''
      return vim.tbl_filter(function(s)
        return s:find(prefix, 1, true) == 1
      end, { 'toggle' })
    end

    if #parts <= 2 then
      local prefix = parts[2] or ''
      return vim.tbl_filter(function(s)
        return s:find(prefix, 1, true) == 1
      end, subcmds)
    end
    return {}
  end,
  desc = 'nvim-stone: learn Vim through interactive lessons',
})
