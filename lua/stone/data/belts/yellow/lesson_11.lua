-- stone/data/belts/yellow/lesson_11.lua
-- Lesson 2.11: Scrolling & Screen Position — Ctrl-d Ctrl-u Ctrl-f Ctrl-b zz zt zb H M L

local C = {
  lua_client = {
    'local HttpClient = {}',
    'HttpClient.__index = HttpClient',
    '',
    'function HttpClient.new(base_url, options)',
    '  local self = setmetatable({}, HttpClient)',
    '  self.base_url = base_url',
    '  self.timeout = options.timeout or 5000',
    '  self.retries = options.retries or 3',
    '  self.headers = options.headers or {}',
    '  return self',
    'end',
    '',
    'function HttpClient:get(path, params)',
    '  local url = self.base_url .. path',
    '  if params then',
    '    url = url .. "?" .. encode_params(params)',
    '  end',
    '  return self:request("GET", url)',
    'end',
    '',
    'function HttpClient:post(path, body)',
    '  local url = self.base_url .. path',
    '  local encoded = vim.json.encode(body)',
    '  return self:request("POST", url, encoded)',
    'end',
    '',
    'function HttpClient:request(method, url, body)',
    '  for attempt = 1, self.retries do',
    '    local ok, response = pcall(curl[method:lower()], {',
    '      url = url,',
    '      headers = self.headers,',
    '      body = body,',
    '      timeout = self.timeout,',
    '    })',
    '    if ok and response.status < 500 then',
    '      return response',
    '    end',
    '  end',
    '  error("Request failed after " .. self.retries .. " attempts")',
    'end',
    '',
    'return HttpClient',
  },
  js_emitter = {
    'class EventEmitter {',
    '  constructor() {',
    '    this.listeners = new Map();',
    '  }',
    '',
    '  on(event, callback) {',
    '    if (!this.listeners.has(event)) {',
    '      this.listeners.set(event, []);',
    '    }',
    '    this.listeners.get(event).push(callback);',
    '    return this;',
    '  }',
    '',
    '  off(event, callback) {',
    '    const list = this.listeners.get(event);',
    '    if (!list) return this;',
    '    const idx = list.indexOf(callback);',
    '    if (idx !== -1) list.splice(idx, 1);',
    '    return this;',
    '  }',
    '',
    '  emit(event, ...args) {',
    '    const list = this.listeners.get(event);',
    '    if (!list) return false;',
    '    for (const fn of list) {',
    '      fn.apply(this, args);',
    '    }',
    '    return true;',
    '  }',
    '',
    '  once(event, callback) {',
    '    const wrapper = (...args) => {',
    '      this.off(event, wrapper);',
    '      callback.apply(this, args);',
    '    };',
    '    return this.on(event, wrapper);',
    '  }',
    '',
    '  removeAllListeners(event) {',
    '    if (event) {',
    '      this.listeners.delete(event);',
    '    } else {',
    '      this.listeners.clear();',
    '    }',
    '    return this;',
    '  }',
    '}',
  },
  elixir_router = {
    'defmodule Router do',
    '  use Plug.Router',
    '',
    '  plug :match',
    '  plug :dispatch',
    '',
    '  get "/api/users" do',
    '    users = Repo.all(User)',
    '    send_resp(conn, 200, Jason.encode!(users))',
    '  end',
    '',
    '  get "/api/users/:id" do',
    '    case Repo.get(User, id) do',
    '      nil -> send_resp(conn, 404, "Not found")',
    '      user -> send_resp(conn, 200, Jason.encode!(user))',
    '    end',
    '  end',
    '',
    '  post "/api/users" do',
    '    changeset = User.changeset(%User{}, conn.body_params)',
    '    case Repo.insert(changeset) do',
    '      {:ok, user} -> send_resp(conn, 201, Jason.encode!(user))',
    '      {:error, cs} -> send_resp(conn, 422, Jason.encode!(cs.errors))',
    '    end',
    '  end',
    '',
    '  match _ do',
    '    send_resp(conn, 404, "Route not found")',
    '  end',
    'end',
  },
  go_server = {
    'package main',
    '',
    'import (',
    '    "fmt"',
    '    "net/http"',
    '    "encoding/json"',
    ')',
    '',
    'type Server struct {',
    '    port    int',
    '    router  *http.ServeMux',
    '    logger  *Logger',
    '}',
    '',
    'func NewServer(port int) *Server {',
    '    return &Server{',
    '        port:   port,',
    '        router: http.NewServeMux(),',
    '        logger: NewLogger(),',
    '    }',
    '}',
    '',
    'func (s *Server) Start() error {',
    '    s.logger.Info("Starting server on port %d", s.port)',
    '    s.setupRoutes()',
    '    addr := fmt.Sprintf(":%d", s.port)',
    '    return http.ListenAndServe(addr, s.router)',
    '}',
    '',
    'func (s *Server) setupRoutes() {',
    '    s.router.HandleFunc("/health", s.healthCheck)',
    '    s.router.HandleFunc("/api/data", s.getData)',
    '}',
    '',
    'func (s *Server) healthCheck(w http.ResponseWriter, r *http.Request) {',
    '    w.WriteHeader(http.StatusOK)',
    '    json.NewEncoder(w).Encode(map[string]string{"status": "ok"})',
    '}',
    '',
    'func (s *Server) getData(w http.ResponseWriter, r *http.Request) {',
    '    data := fetchFromDB()',
    '    w.Header().Set("Content-Type", "application/json")',
    '    json.NewEncoder(w).Encode(data)',
    '}',
  },
}

return {
  id = '2.11',
  belt = 2,
  lesson = 11,
  title = 'Scrolling & Screen Position',
  belt_name = 'yellow',
  estimated_minutes = 5,
  concepts = { 'half-page-scroll', 'full-page-scroll', 'scroll-line', 'center-screen', 'screen-position' },

  intro = {
    text = 'When files grow large, line-by-line movement is slow. Vim gives you scrolling commands '
      .. 'that move the viewport and cursor together. `Ctrl-d` scrolls down half a page, `Ctrl-u` scrolls '
      .. 'up half a page. `Ctrl-f` and `Ctrl-b` scroll a full page. '
      .. '`zz` centers the current line on screen, `zt` puts it at the top, `zb` at the bottom. '
      .. '`H`, `M`, and `L` jump the cursor to the top, middle, or bottom of the visible screen.',
    key_takeaways = {
      '`Ctrl-d`/`Ctrl-u` scroll half a page down/up',
      '`Ctrl-f`/`Ctrl-b` scroll a full page forward/backward',
      '`zz` centers the line, `zt` tops it, `zb` bottoms it',
      '`H`/`M`/`L` jump to top/middle/bottom of visible screen',
    },
  },

  exercises = {
    -- 1. Ctrl-d — half page down
    {
      instruction = 'Your cursor is on line 1 of a long file. Use `Ctrl-d` to scroll down half a page.',
      initial_content = C.lua_client,
      initial_cursor = { 1, 0 },
      par = 2,
      hints = {
        'Press Ctrl-d to scroll down half a page.',
        'Ctrl-d moves the cursor down by half the window height.',
        'Optimal: `<C-d>`',
      },
      validation = {
        { type = 'custom_fn', expected = { fn = function(ctx)
          local row = ctx.cursor_pos[1]
          if row >= 10 then
            return { passed = true }
          end
          return { passed = false, message = string.format('Expected cursor past line 10, got line %d', row) }
        end } },
      },
      expected_keystrokes = {
        {'ctrl','d'},
      },
      filetype = 'lua',
    },
    -- 2. Ctrl-u — half page up
    {
      instruction = 'Your cursor is near the bottom of the file (line 30). Use `Ctrl-u` to scroll up half a page.',
      initial_content = C.lua_client,
      initial_cursor = { 30, 0 },
      par = 2,
      hints = {
        'Press Ctrl-u to scroll up half a page.',
        'Ctrl-u is the opposite of Ctrl-d — it moves the cursor up by half the window height.',
        'Optimal: `<C-u>`',
      },
      validation = {
        { type = 'custom_fn', expected = { fn = function(ctx)
          local row = ctx.cursor_pos[1]
          if row <= 22 then
            return { passed = true }
          end
          return { passed = false, message = string.format('Expected cursor before line 22, got line %d', row) }
        end } },
      },
      expected_keystrokes = {
        {'ctrl','u'},
      },
      filetype = 'lua',
    },
    -- 3. Ctrl-f — full page forward
    {
      instruction = 'Your cursor is on line 1. Use `Ctrl-f` to scroll a full page forward.',
      initial_content = C.go_server,
      initial_cursor = { 1, 0 },
      par = 2,
      hints = {
        'Press Ctrl-f to scroll forward one full page.',
        '`Ctrl-f` moves both the viewport and cursor a full screen height.',
        'Optimal: `<C-f>`',
      },
      validation = {
        { type = 'custom_fn', expected = { fn = function(ctx)
          local row = ctx.cursor_pos[1]
          if row >= 15 then
            return { passed = true }
          end
          return { passed = false, message = string.format('Expected cursor past line 15, got line %d', row) }
        end } },
      },
      expected_keystrokes = {
        {'ctrl','f'},
      },
      filetype = 'go',
    },
    -- 4. zz — center current line
    {
      instruction = 'Your cursor is on line 20. Use `zz` to center this line on the screen. '
        .. 'The cursor stays on line 20 but the viewport adjusts.',
      initial_content = C.js_emitter,
      initial_cursor = { 20, 2 },
      par = 2,
      hints = {
        'Press `zz` to center the current line on screen.',
        'The cursor does not move — only the viewport scrolls so line 20 is centered.',
        'Optimal: `zz`',
      },
      validation = {
        { type = 'cursor_position', expected = { row = 20, col = 2 } },
      },
      expected_keystrokes = {
        {'z'}, {'z'},
      },
      filetype = 'javascript',
    },
    -- 5. zt — put current line at top
    {
      instruction = 'Your cursor is on line 15. Use `zt` to put this line at the top of the screen.',
      initial_content = C.js_emitter,
      initial_cursor = { 15, 0 },
      par = 2,
      hints = {
        '`zt` scrolls so the current line is at the top of the visible window.',
        'The cursor stays on the same line — only the viewport moves.',
        'Optimal: `zt`',
      },
      validation = {
        { type = 'cursor_position', expected = { row = 15, col = 0 } },
      },
      expected_keystrokes = {
        {'z'}, {'t'},
      },
      filetype = 'javascript',
    },
    -- 6. L — jump to bottom of screen
    {
      instruction = 'Your cursor is in the middle of the file. Press `L` to jump to the last visible line.',
      initial_content = C.elixir_router,
      initial_cursor = { 15, 0 },
      par = 1,
      hints = {
        '`L` moves the cursor to the last line visible on screen (Low).',
        'If the entire file fits on screen, `L` jumps to the last line of the buffer.',
        'Optimal: `L`',
      },
      validation = {
        { type = 'custom_fn', expected = { fn = function(ctx)
          local row = ctx.cursor_pos[1]
          local total = #ctx.buffer_lines
          if row >= total - 2 then
            return { passed = true }
          end
          return {
            passed = false,
            message = string.format('Expected cursor near bottom (line %d+), got line %d', total - 2, row),
          }
        end } },
      },
      expected_keystrokes = {
        {'shift','l'},
      },
      filetype = 'elixir',
    },
    -- 7. M — jump to middle of screen
    {
      instruction = 'Your cursor is on line 1. Press `M` to jump to the middle of the visible screen.',
      initial_content = C.elixir_router,
      initial_cursor = { 1, 0 },
      par = 1,
      hints = {
        '`M` moves the cursor to the middle line of the visible window.',
        'This is useful for quickly getting to the center of what you can see.',
        'Optimal: `M`',
      },
      validation = {
        { type = 'custom_fn', expected = { fn = function(ctx)
          local row = ctx.cursor_pos[1]
          local total = #ctx.buffer_lines
          local mid = math.floor(total / 2)
          if row >= mid - 5 and row <= mid + 5 then
            return { passed = true }
          end
          return {
            passed = false,
            message = string.format('Expected cursor near middle (around line %d), got line %d', mid, row),
          }
        end } },
      },
      expected_keystrokes = {
        {'shift','m'},
      },
      filetype = 'elixir',
    },
  },

  keys_introduced = { '<C-d>', '<C-u>', '<C-f>', '<C-b>', 'zz', 'zt', 'zb', 'H', 'M', 'L' },
  xp_base = 100,

  summary = {
    text = 'You can now navigate large files efficiently without holding j or k. Scrolling commands '
      .. 'move you in big jumps, and screen-position commands let you control exactly where the current '
      .. 'line appears in your viewport.',
    key_takeaways = {
      '`Ctrl-d`/`Ctrl-u` for half-page, `Ctrl-f`/`Ctrl-b` for full-page scrolling',
      '`zz`/`zt`/`zb` reposition the screen around the cursor',
      '`H`/`M`/`L` jump the cursor to top/middle/bottom of the visible window',
    },
    next_lesson = '2.12',
  },
}
