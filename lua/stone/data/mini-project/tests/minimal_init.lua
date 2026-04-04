-- Minimal init for running tests in isolation
-- Referenced by Diamond Belt lesson 11.13

local plenary_path = vim.fn.stdpath("data") .. "/lazy/plenary.nvim"
if vim.fn.isdirectory(plenary_path) == 1 then
  vim.opt.rtp:append(plenary_path)
end

-- Add the project source to runtime path
vim.opt.rtp:append(".")

vim.cmd("runtime plugin/plenary.vim")
