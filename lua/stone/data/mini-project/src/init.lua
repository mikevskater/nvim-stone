-- Mini-project entry point
-- Used as context for Diamond Belt exercises

local utils = require("mini-project.utils")

local M = {}

---@class Config
---@field greeting string
---@field verbose boolean
M.defaults = {
  greeting = "Hello",
  verbose = false,
}

M.config = vim.deepcopy(M.defaults)

---Setup the mini-project module.
---@param opts Config|nil
function M.setup(opts)
  M.config = vim.tbl_deep_extend("force", M.defaults, opts or {})
end

---Greet a user by name.
---@param name string
---@return string
function M.greet(name)
  local capitalized = utils.capitalize(name)
  local msg = M.config.greeting .. ", " .. capitalized .. "!"
  if M.config.verbose then
    vim.notify(msg, vim.log.levels.INFO)
  end
  return msg
end

return M
