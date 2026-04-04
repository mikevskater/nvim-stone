-- stone/config.lua
-- Single-purpose: default configuration and user config merge logic.
-- Dependencies: none

---@class StoneConfig
---@field ui StoneUiConfig
---@field cache StoneCacheConfig
---@field scoring StoneScoringConfig
---@field notifications StoneNotifyConfig
---@field statusline boolean
---@field keymaps StoneKeymapConfig

---@class StoneUiConfig
---@field lesson_position 'left'|'right'
---@field lesson_width number
---@field width number
---@field height number
---@field border string

---@class StoneCacheConfig
---@field ttl integer

---@class StoneScoringConfig
---@field xp_multiplier number
---@field belt_unlock_threshold number

---@class StoneNotifyConfig
---@field enabled boolean
---@field use_nvim_notify boolean

---@class StoneKeymapConfig
---@field hint string
---@field reset string
---@field skip string
---@field quit string

local M = {}

---@type StoneConfig
M.defaults = {
  ui = {
    lesson_position = 'left',
    lesson_width = 0.35,
    width = 0.9,
    height = 0.85,
    border = 'rounded',
  },
  cache = {
    ttl = 300,
  },
  scoring = {
    xp_multiplier = 1.0,
    belt_unlock_threshold = 0.8,
  },
  notifications = {
    enabled = true,
    use_nvim_notify = false,
  },
  statusline = false,
  keymaps = {
    hint = '<leader>sh',
    reset = '<leader>sr',
    skip = '<leader>ss',
    quit = '<leader>sq',
  },
}

---@type StoneConfig
M.values = vim.deepcopy(M.defaults)

---Merge user config with defaults and store result.
---@param user_config table?
---@return StoneConfig
function M.merge(user_config)
  if user_config then
    M.values = vim.tbl_deep_extend('force', vim.deepcopy(M.defaults), user_config)
  else
    M.values = vim.deepcopy(M.defaults)
  end
  return M.values
end

---Get current config.
---@return StoneConfig
function M.get()
  return M.values
end

return M
