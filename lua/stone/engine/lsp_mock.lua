-- stone/engine/lsp_mock.lua
-- Single-purpose: provide a mock LSP environment for Diamond Belt lessons.
-- Dependencies: none (uses only vim.lsp and vim.diagnostic APIs)

local M = {}

---@type integer? mock LSP client id
local mock_client_id = nil

---@type integer namespace for mock diagnostics
local ns = vim.api.nvim_create_namespace('stone_lsp_mock')

---@type integer? buffer the mock is attached to
local attached_buf = nil

---@class StoneLspMockConfig
---@field diagnostics? StoneMockDiagnostic[] mock diagnostics to inject
---@field symbols? StoneMockSymbol[] mock symbols for hover/definition
---@field server_name? string display name for the mock server

---@class StoneMockDiagnostic
---@field lnum integer 0-indexed line number
---@field col integer 0-indexed column
---@field end_lnum? integer 0-indexed end line
---@field end_col? integer 0-indexed end column
---@field severity integer vim.diagnostic.severity value
---@field message string diagnostic message text

---@class StoneMockSymbol
---@field name string symbol name
---@field kind? integer LSP SymbolKind
---@field lnum integer 0-indexed line where symbol is defined
---@field col integer 0-indexed column
---@field hover? string hover documentation text

---Build mock LSP handlers that respond to common requests.
---@param config StoneLspMockConfig
---@return table<string, function>
local function build_handlers(config)
  local symbols = config.symbols or {}

  return {
    ['textDocument/hover'] = function(_, result, ctx, _config)
      -- Find symbol under cursor
      local pos = vim.api.nvim_win_get_cursor(0)
      local line = pos[1] - 1
      local col = pos[2]
      local bufnr = ctx.bufnr or vim.api.nvim_get_current_buf()
      local line_text = ''
      if vim.api.nvim_buf_is_valid(bufnr) then
        local lines = vim.api.nvim_buf_get_lines(bufnr, line, line + 1, false)
        line_text = lines[1] or ''
      end

      -- Check if cursor is on a known symbol
      for _, sym in ipairs(symbols) do
        local start_col = line_text:find(sym.name, 1, true)
        if start_col then
          start_col = start_col - 1 -- 0-indexed
          if col >= start_col and col < start_col + #sym.name then
            vim.lsp.util.open_floating_preview(
              { '```lua', sym.hover or ('Mock: ' .. sym.name), '```' },
              'markdown',
              { focus = false }
            )
            return
          end
        end
      end

      vim.lsp.util.open_floating_preview(
        { 'No documentation available (mock LSP)' },
        'markdown',
        { focus = false }
      )
    end,

    ['textDocument/definition'] = function(_, result, ctx, _config)
      local pos = vim.api.nvim_win_get_cursor(0)
      local line = pos[1] - 1
      local col = pos[2]
      local bufnr = ctx.bufnr or vim.api.nvim_get_current_buf()
      local line_text = ''
      if vim.api.nvim_buf_is_valid(bufnr) then
        local lines = vim.api.nvim_buf_get_lines(bufnr, line, line + 1, false)
        line_text = lines[1] or ''
      end

      for _, sym in ipairs(symbols) do
        local start_col = line_text:find(sym.name, 1, true)
        if start_col then
          start_col = start_col - 1
          if col >= start_col and col < start_col + #sym.name then
            vim.api.nvim_win_set_cursor(0, { sym.lnum + 1, sym.col })
            vim.notify('Stone mock LSP: jumped to definition of ' .. sym.name, vim.log.levels.INFO)
            return
          end
        end
      end

      vim.notify('Stone mock LSP: no definition found', vim.log.levels.INFO)
    end,

    ['textDocument/references'] = function(_, result, ctx, _config)
      local bufnr = ctx.bufnr or vim.api.nvim_get_current_buf()
      local pos = vim.api.nvim_win_get_cursor(0)
      local line = pos[1] - 1
      local col = pos[2]
      local line_text = ''
      if vim.api.nvim_buf_is_valid(bufnr) then
        local lines = vim.api.nvim_buf_get_lines(bufnr, line, line + 1, false)
        line_text = lines[1] or ''
      end

      -- Find which symbol is under cursor
      local target_sym = nil
      for _, sym in ipairs(symbols) do
        local start_col = line_text:find(sym.name, 1, true)
        if start_col then
          start_col = start_col - 1
          if col >= start_col and col < start_col + #sym.name then
            target_sym = sym
            break
          end
        end
      end

      if not target_sym then
        vim.notify('Stone mock LSP: no references found', vim.log.levels.INFO)
        return
      end

      -- Scan buffer for all occurrences of the symbol name
      local all_lines = vim.api.nvim_buf_get_lines(bufnr, 0, -1, false)
      local qf_items = {}
      local fname = vim.api.nvim_buf_get_name(bufnr)
      for i, l in ipairs(all_lines) do
        local search_start = 1
        while true do
          local s = l:find(target_sym.name, search_start, true)
          if not s then break end
          table.insert(qf_items, {
            filename = fname,
            lnum = i,
            col = s,
            text = l,
          })
          search_start = s + #target_sym.name
        end
      end

      if #qf_items > 0 then
        vim.fn.setqflist(qf_items, 'r')
        vim.cmd('copen')
        vim.notify(
          string.format('Stone mock LSP: %d references to "%s"', #qf_items, target_sym.name),
          vim.log.levels.INFO
        )
      end
    end,
  }
end

---Start a mock LSP client and attach it to the given buffer.
---@param bufnr integer buffer to attach to
---@param config StoneLspMockConfig
function M.setup(bufnr, config)
  if not bufnr or not vim.api.nvim_buf_is_valid(bufnr) then
    return
  end

  -- Tear down any existing mock first
  M.teardown()

  config = config or {}
  attached_buf = bufnr

  local handlers = build_handlers(config)

  -- Create a mock LSP client
  mock_client_id = vim.lsp.start_client({
    name = config.server_name or 'stone-mock-lsp',
    cmd = function(dispatchers)
      -- Return a mock transport that does nothing
      -- The client just needs to exist so vim.lsp.buf.* has a target
      return {
        request = function(method, params, callback, notify_reply_callback)
          -- Handle requests by calling our mock handlers
          local handler = handlers[method]
          if handler then
            vim.schedule(function()
              handler(nil, nil, {
                bufnr = bufnr,
                client_id = mock_client_id,
                method = method,
                params = params,
              })
            end)
          end
          return true, 1
        end,
        notify = function(method, params)
          return true
        end,
        is_closing = function()
          return false
        end,
        terminate = function() end,
      }
    end,
    root_dir = vim.fn.getcwd(),
    capabilities = vim.lsp.protocol.make_client_capabilities(),
    on_init = function(client)
      client.server_capabilities = {
        hoverProvider = true,
        definitionProvider = true,
        referencesProvider = true,
        declarationProvider = true,
        implementationProvider = true,
        renameProvider = true,
        codeActionProvider = true,
      }
    end,
    on_attach = function() end,
  })

  if mock_client_id then
    vim.lsp.buf_attach_client(bufnr, mock_client_id)
  end

  -- Inject mock diagnostics
  if config.diagnostics and #config.diagnostics > 0 then
    vim.schedule(function()
      if not vim.api.nvim_buf_is_valid(bufnr) then
        return
      end
      vim.diagnostic.set(ns, bufnr, config.diagnostics)
    end)
  end
end

---Tear down the mock LSP environment.
function M.teardown()
  -- Clear diagnostics
  if attached_buf and vim.api.nvim_buf_is_valid(attached_buf) then
    vim.diagnostic.reset(ns, attached_buf)
  end

  -- Stop mock client
  if mock_client_id then
    pcall(function()
      if attached_buf and vim.api.nvim_buf_is_valid(attached_buf) then
        vim.lsp.buf_detach_client(attached_buf, mock_client_id)
      end
      vim.lsp.stop_client(mock_client_id, true)
    end)
    mock_client_id = nil
  end

  attached_buf = nil
end

---Check if mock LSP is currently active.
---@return boolean
function M.is_active()
  return mock_client_id ~= nil
end

return M
