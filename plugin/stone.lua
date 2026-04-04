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
  else
    vim.notify('Stone: unknown command "' .. subcmd .. '"', vim.log.levels.WARN)
  end
end, {
  nargs = '*',
  complete = function(_, line)
    local subcmds = { 'daily', 'hint', 'progress', 'reset', 'resetall', 'review', 'skip', 'start', 'stats', 'quit' }
    local parts = vim.split(vim.trim(line), '%s+')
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
