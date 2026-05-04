-- stone/keyboard/layouts/qwerty.lua
-- QWERTY layout: maps user-facing key names from `expected_keystrokes`
-- (lowercase chars, special-key vocabulary, modifier keywords) to
-- W3C `KeyboardEvent.code` values that geometry tables key on.
-- Pure data. No dependencies.

---@class StoneKeyboardLayoutEntry
---@field code string W3C `KeyboardEvent.code` value (matches a key in geometry)
---@field shift boolean? True when the input character requires Shift to type on QWERTY

---@class StoneKeyboardLayout
---@field name string
---@field keys table<string, StoneKeyboardLayoutEntry>

---@type StoneKeyboardLayout
local M = {
  name = "qwerty",
  keys = {
    -- Lowercase letters
    a = { code = "KeyA" }, b = { code = "KeyB" }, c = { code = "KeyC" },
    d = { code = "KeyD" }, e = { code = "KeyE" }, f = { code = "KeyF" },
    g = { code = "KeyG" }, h = { code = "KeyH" }, i = { code = "KeyI" },
    j = { code = "KeyJ" }, k = { code = "KeyK" }, l = { code = "KeyL" },
    m = { code = "KeyM" }, n = { code = "KeyN" }, o = { code = "KeyO" },
    p = { code = "KeyP" }, q = { code = "KeyQ" }, r = { code = "KeyR" },
    s = { code = "KeyS" }, t = { code = "KeyT" }, u = { code = "KeyU" },
    v = { code = "KeyV" }, w = { code = "KeyW" }, x = { code = "KeyX" },
    y = { code = "KeyY" }, z = { code = "KeyZ" },

    -- Digits
    ["0"] = { code = "Digit0" }, ["1"] = { code = "Digit1" },
    ["2"] = { code = "Digit2" }, ["3"] = { code = "Digit3" },
    ["4"] = { code = "Digit4" }, ["5"] = { code = "Digit5" },
    ["6"] = { code = "Digit6" }, ["7"] = { code = "Digit7" },
    ["8"] = { code = "Digit8" }, ["9"] = { code = "Digit9" },

    -- Unshifted punctuation
    ["`"]  = { code = "Backquote" },
    ["-"]  = { code = "Minus" },
    ["="]  = { code = "Equal" },
    ["["]  = { code = "BracketLeft" },
    ["]"]  = { code = "BracketRight" },
    ["\\"] = { code = "Backslash" },
    [";"]  = { code = "Semicolon" },
    ["'"]  = { code = "Quote" },
    [","]  = { code = "Comma" },
    ["."]  = { code = "Period" },
    ["/"]  = { code = "Slash" },

    -- Special-key vocabulary (lowercase strings per Phase 8 spec)
    escape    = { code = "Escape" },
    enter     = { code = "Enter" },
    tab       = { code = "Tab" },
    space     = { code = "Space" },
    backspace = { code = "Backspace" },
    delete    = { code = "Delete" },
    capslock  = { code = "CapsLock" },
    up        = { code = "ArrowUp" },
    down      = { code = "ArrowDown" },
    left      = { code = "ArrowLeft" },
    right     = { code = "ArrowRight" },
    home      = { code = "Home" },
    ["end"]   = { code = "End" },
    pageup    = { code = "PageUp" },
    pagedown  = { code = "PageDown" },
    f1  = { code = "F1" },  f2  = { code = "F2" },  f3  = { code = "F3" },
    f4  = { code = "F4" },  f5  = { code = "F5" },  f6  = { code = "F6" },
    f7  = { code = "F7" },  f8  = { code = "F8" },  f9  = { code = "F9" },
    f10 = { code = "F10" }, f11 = { code = "F11" }, f12 = { code = "F12" },

    -- Modifier keywords (default to Left variant)
    shift = { code = "ShiftLeft" },
    ctrl  = { code = "ControlLeft" },
    alt   = { code = "AltLeft" },
    meta  = { code = "MetaLeft" },

    -- Tolerance: uppercase letters resolve with shift = true
    A = { code = "KeyA", shift = true }, B = { code = "KeyB", shift = true },
    C = { code = "KeyC", shift = true }, D = { code = "KeyD", shift = true },
    E = { code = "KeyE", shift = true }, F = { code = "KeyF", shift = true },
    G = { code = "KeyG", shift = true }, H = { code = "KeyH", shift = true },
    I = { code = "KeyI", shift = true }, J = { code = "KeyJ", shift = true },
    K = { code = "KeyK", shift = true }, L = { code = "KeyL", shift = true },
    M = { code = "KeyM", shift = true }, N = { code = "KeyN", shift = true },
    O = { code = "KeyO", shift = true }, P = { code = "KeyP", shift = true },
    Q = { code = "KeyQ", shift = true }, R = { code = "KeyR", shift = true },
    S = { code = "KeyS", shift = true }, T = { code = "KeyT", shift = true },
    U = { code = "KeyU", shift = true }, V = { code = "KeyV", shift = true },
    W = { code = "KeyW", shift = true }, X = { code = "KeyX", shift = true },
    Y = { code = "KeyY", shift = true }, Z = { code = "KeyZ", shift = true },

    -- Tolerance: shifted symbols
    ["~"] = { code = "Backquote",    shift = true },
    ["!"] = { code = "Digit1",       shift = true },
    ["@"] = { code = "Digit2",       shift = true },
    ["#"] = { code = "Digit3",       shift = true },
    ["$"] = { code = "Digit4",       shift = true },
    ["%"] = { code = "Digit5",       shift = true },
    ["^"] = { code = "Digit6",       shift = true },
    ["&"] = { code = "Digit7",       shift = true },
    ["*"] = { code = "Digit8",       shift = true },
    ["("] = { code = "Digit9",       shift = true },
    [")"] = { code = "Digit0",       shift = true },
    ["_"] = { code = "Minus",        shift = true },
    ["+"] = { code = "Equal",        shift = true },
    ["{"] = { code = "BracketLeft",  shift = true },
    ["}"] = { code = "BracketRight", shift = true },
    ["|"] = { code = "Backslash",    shift = true },
    [":"] = { code = "Semicolon",    shift = true },
    ['"'] = { code = "Quote",        shift = true },
    ["<"] = { code = "Comma",        shift = true },
    [">"] = { code = "Period",       shift = true },
    ["?"] = { code = "Slash",        shift = true },
  },
}

return M
