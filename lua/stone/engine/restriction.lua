-- stone/engine/restriction.lua
-- Single-purpose: enforce per-exercise key restrictions via buffer-local Nop mappings.
-- Dependencies: lib/events

local M = {}

---@type table<integer, string[]> bufnr -> list of keys that were mapped to Nop
local active_restrictions = {}

---All keys that can be restricted in normal mode.
---@type string[]
local ALL_NORMAL_KEYS = {
  'a', 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i', 'j', 'k', 'l', 'm',
  'n', 'o', 'p', 'q', 'r', 's', 't', 'u', 'v', 'w', 'x', 'y', 'z',
  'A', 'B', 'C', 'D', 'E', 'F', 'G', 'H', 'I', 'J', 'K', 'L', 'M',
  'N', 'O', 'P', 'Q', 'R', 'S', 'T', 'U', 'V', 'W', 'X', 'Y', 'Z',
  '0', '1', '2', '3', '4', '5', '6', '7', '8', '9',
  '.', ',', ';', ':', '/', '?', '!', '@', '#', '$', '%', '^', '&', '*',
  '(', ')', '-', '_', '=', '+', '[', ']', '{', '}', '|', '\\',
  "'", '"', '`', '~', '<', '>',
  '<Space>', '<BS>', '<Del>', '<Tab>',
}

---Build the set of keys to restrict.
---@param exercise table exercise definition
---@return string[]? keys_to_nop (nil if no restrictions)
local function resolve_restricted_keys(exercise)
  if exercise.allowed_keys then
    -- Whitelist mode: everything NOT in allowed_keys gets restricted
    local allowed_set = {}
    for _, k in ipairs(exercise.allowed_keys) do
      allowed_set[k] = true
    end
    -- Always allow Esc
    allowed_set['<Esc>'] = true
    -- Always allow ':' so the user can run Ex commands (:q, :w, :wq) at any
    -- time regardless of the lesson's whitelist.
    allowed_set[':'] = true

    local restricted = {}
    for _, k in ipairs(ALL_NORMAL_KEYS) do
      if not allowed_set[k] then
        table.insert(restricted, k)
      end
    end
    return restricted
  elseif exercise.restricted_keys then
    -- Blacklist mode: only listed keys are restricted, but ':' is always
    -- exempt — Ex commands must remain accessible.
    local out = {}
    for _, k in ipairs(exercise.restricted_keys) do
      if k ~= ':' then
        table.insert(out, k)
      end
    end
    return out
  end

  return nil
end

---Load key restrictions for an exercise onto a workspace buffer.
---@param exercise table exercise definition with optional allowed_keys/restricted_keys
---@param bufnr integer workspace buffer number
---@param events EventBus
function M.load(exercise, bufnr, events)
  M.unload(bufnr)

  local keys = resolve_restricted_keys(exercise)
  if not keys or #keys == 0 then
    return
  end

  active_restrictions[bufnr] = {}

  for _, key in ipairs(keys) do
    vim.keymap.set('n', key, function()
      events:emit('key:restricted', { key = key })
      vim.notify('Stone: key not available in this exercise', vim.log.levels.INFO)
    end, {
      buffer = bufnr,
      nowait = true,
      desc = 'Stone: restricted key',
    })
    table.insert(active_restrictions[bufnr], key)
  end
end

---Remove all restrictions from a buffer.
---@param bufnr integer workspace buffer number
function M.unload(bufnr)
  local keys = active_restrictions[bufnr]
  if not keys then
    return
  end

  if vim.api.nvim_buf_is_valid(bufnr) then
    for _, key in ipairs(keys) do
      pcall(vim.keymap.del, 'n', key, { buffer = bufnr })
    end
  end

  active_restrictions[bufnr] = nil
end

---Check if restrictions are active for a buffer.
---@param bufnr integer
---@return boolean
function M.is_active(bufnr)
  return active_restrictions[bufnr] ~= nil
end

---Clean up all restrictions across all buffers.
function M.cleanup()
  for bufnr, _ in pairs(active_restrictions) do
    M.unload(bufnr)
  end
  active_restrictions = {}
end

return M
