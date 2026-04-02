-- tests/minimal_init.lua
-- Minimal Neovim config for running plenary tests.
-- Usage: nvim --headless -u tests/minimal_init.lua -c "PlenaryBustedFile tests/unit/events_spec.lua"

-- Add plugin paths
local plugin_root = vim.fn.fnamemodify(debug.getinfo(1, 'S').source:sub(2), ':h:h')
vim.opt.runtimepath:prepend(plugin_root)

-- Add nvim-float (local development copy)
local nvim_float_path = 'E:/nvim/plugin_dev/nvim-float'
if vim.fn.isdirectory(nvim_float_path) == 1 then
  vim.opt.runtimepath:prepend(nvim_float_path)
end

-- Add plenary (from lazy.nvim data dir)
local plenary_path = vim.fn.stdpath('data') .. '/lazy/plenary.nvim'
if vim.fn.isdirectory(plenary_path) == 1 then
  vim.opt.runtimepath:prepend(plenary_path)
end

-- Minimal settings
vim.o.swapfile = false
vim.o.backup = false
vim.o.writebackup = false
vim.cmd('filetype plugin indent on')
vim.cmd('syntax enable')
