-- stone/keyboard/geometry/matrix.lua
-- Split/ergo matrix keyboard geometry (Corne/Sweep style, 46 keys).
-- 5 columns × 4 rows per half + 3-key thumb cluster. Gap at x=5.5..7.5.
-- Pure data, keyed by W3C UI Events `KeyboardEvent.code` values.
-- No dependencies. Schema matches stone/keyboard/geometry/ansi_101.lua.

---@type StoneKeyboardGeometry
local M = {
  meta = {
    name = "matrix",
    rows = 5,
    units_wide = 13,
    units_tall = 5.5,
  },
  keys = {
    -- Row 0 — Number row (5 each, with x=5.5..7.5 gap)
    Digit1     = { x = 0.5,  y = 0,    w = 1, label = "1", finger = 1, hand = "left",  row = 1 },
    Digit2     = { x = 1.5,  y = 0,    w = 1, label = "2", finger = 2, hand = "left",  row = 1 },
    Digit3     = { x = 2.5,  y = 0,    w = 1, label = "3", finger = 3, hand = "left",  row = 1 },
    Digit4     = { x = 3.5,  y = 0,    w = 1, label = "4", finger = 4, hand = "left",  row = 1 },
    Digit5     = { x = 4.5,  y = 0,    w = 1, label = "5", finger = 4, hand = "left",  row = 1 },
    Digit6     = { x = 7.5,  y = 0,    w = 1, label = "6", finger = 4, hand = "right", row = 1 },
    Digit7     = { x = 8.5,  y = 0,    w = 1, label = "7", finger = 4, hand = "right", row = 1 },
    Digit8     = { x = 9.5,  y = 0,    w = 1, label = "8", finger = 3, hand = "right", row = 1 },
    Digit9     = { x = 10.5, y = 0,    w = 1, label = "9", finger = 2, hand = "right", row = 1 },
    Digit0     = { x = 11.5, y = 0,    w = 1, label = "0", finger = 1, hand = "right", row = 1 },

    -- Row 1 — Top alpha row (Q W E R T | Y U I O P)
    KeyQ       = { x = 0.5,  y = 1,    w = 1, label = "Q", finger = 1, hand = "left",  row = 2 },
    KeyW       = { x = 1.5,  y = 1,    w = 1, label = "W", finger = 2, hand = "left",  row = 2 },
    KeyE       = { x = 2.5,  y = 1,    w = 1, label = "E", finger = 3, hand = "left",  row = 2 },
    KeyR       = { x = 3.5,  y = 1,    w = 1, label = "R", finger = 4, hand = "left",  row = 2 },
    KeyT       = { x = 4.5,  y = 1,    w = 1, label = "T", finger = 4, hand = "left",  row = 2 },
    KeyY       = { x = 7.5,  y = 1,    w = 1, label = "Y", finger = 4, hand = "right", row = 2 },
    KeyU       = { x = 8.5,  y = 1,    w = 1, label = "U", finger = 4, hand = "right", row = 2 },
    KeyI       = { x = 9.5,  y = 1,    w = 1, label = "I", finger = 3, hand = "right", row = 2 },
    KeyO       = { x = 10.5, y = 1,    w = 1, label = "O", finger = 2, hand = "right", row = 2 },
    KeyP       = { x = 11.5, y = 1,    w = 1, label = "P", finger = 1, hand = "right", row = 2 },

    -- Row 2 — Home row (A S D F G | H J K L ;)
    KeyA       = { x = 0.5,  y = 2,    w = 1, label = "A", finger = 1, hand = "left",  row = 3 },
    KeyS       = { x = 1.5,  y = 2,    w = 1, label = "S", finger = 2, hand = "left",  row = 3 },
    KeyD       = { x = 2.5,  y = 2,    w = 1, label = "D", finger = 3, hand = "left",  row = 3 },
    KeyF       = { x = 3.5,  y = 2,    w = 1, label = "F", finger = 4, hand = "left",  row = 3, homing = true },
    KeyG       = { x = 4.5,  y = 2,    w = 1, label = "G", finger = 4, hand = "left",  row = 3 },
    KeyH       = { x = 7.5,  y = 2,    w = 1, label = "H", finger = 4, hand = "right", row = 3 },
    KeyJ       = { x = 8.5,  y = 2,    w = 1, label = "J", finger = 4, hand = "right", row = 3, homing = true },
    KeyK       = { x = 9.5,  y = 2,    w = 1, label = "K", finger = 3, hand = "right", row = 3 },
    KeyL       = { x = 10.5, y = 2,    w = 1, label = "L", finger = 2, hand = "right", row = 3 },
    Semicolon  = { x = 11.5, y = 2,    w = 1, label = ";", finger = 1, hand = "right", row = 3 },

    -- Row 3 — Bottom row (Z X C V B | N M , . /)
    KeyZ       = { x = 0.5,  y = 3,    w = 1, label = "Z", finger = 1, hand = "left",  row = 4 },
    KeyX       = { x = 1.5,  y = 3,    w = 1, label = "X", finger = 2, hand = "left",  row = 4 },
    KeyC       = { x = 2.5,  y = 3,    w = 1, label = "C", finger = 3, hand = "left",  row = 4 },
    KeyV       = { x = 3.5,  y = 3,    w = 1, label = "V", finger = 4, hand = "left",  row = 4 },
    KeyB       = { x = 4.5,  y = 3,    w = 1, label = "B", finger = 4, hand = "left",  row = 4 },
    KeyN       = { x = 7.5,  y = 3,    w = 1, label = "N", finger = 4, hand = "right", row = 4 },
    KeyM       = { x = 8.5,  y = 3,    w = 1, label = "M", finger = 4, hand = "right", row = 4 },
    Comma      = { x = 9.5,  y = 3,    w = 1, label = ",", finger = 3, hand = "right", row = 4 },
    Period     = { x = 10.5, y = 3,    w = 1, label = ".", finger = 2, hand = "right", row = 4 },
    Slash      = { x = 11.5, y = 3,    w = 1, label = "/", finger = 1, hand = "right", row = 4 },

    -- Row 4 — Thumb cluster (3 per side, in gap area)
    -- Left thumbs (outer → inner): Esc, Backspace, Space
    Escape     = { x = 2.5,  y = 4.25, w = 1, label = "Esc",  finger = 5, hand = "left",  row = 5 },
    Backspace  = { x = 3.5,  y = 4.25, w = 1, label = "Bksp", finger = 5, hand = "left",  row = 5 },
    Space      = { x = 4.5,  y = 4.25, w = 1, label = "Space",finger = 5, hand = "left",  row = 5 },
    -- Right thumbs (inner → outer): Enter, Tab, Delete
    Enter      = { x = 7.5,  y = 4.25, w = 1, label = "Enter",finger = 5, hand = "right", row = 5 },
    Tab        = { x = 8.5,  y = 4.25, w = 1, label = "Tab",  finger = 5, hand = "right", row = 5 },
    Delete     = { x = 9.5,  y = 4.25, w = 1, label = "Del",  finger = 5, hand = "right", row = 5 },
  },
}

return M
