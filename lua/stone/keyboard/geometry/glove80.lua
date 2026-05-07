-- stone/keyboard/geometry/glove80.lua
-- MoErgo Glove80 split contoured keyboard geometry: 80 keys.
-- 6 cols × 6 rows per half + 6-key thumb cluster (2 rows × 3 keys) per half
-- in the gap between halves. Flat (non-contoured) rendering.
-- Pure data, keyed by W3C UI Events `KeyboardEvent.code` values, plus
-- two custom codes ("Magic", "Lower") for keys with no W3C equivalent.
-- Default base layer per moergo-sc/glove80-zmk-config.
-- No dependencies. Schema matches stone/keyboard/geometry/ansi_101.lua.

---@type StoneKeyboardGeometry
local M = {
  meta = {
    name = "glove80",
    rows = 7,
    units_wide = 18,
    units_tall = 7,
  },
  keys = {
    -- Row 0 — Function row (innermost col empty; 5 keys per side)
    F1  = { x = 0,  y = 0, w = 1, label = "F1",  finger = 1, hand = "left",  row = 0 },
    F2  = { x = 1,  y = 0, w = 1, label = "F2",  finger = 1, hand = "left",  row = 0 },
    F3  = { x = 2,  y = 0, w = 1, label = "F3",  finger = 2, hand = "left",  row = 0 },
    F4  = { x = 3,  y = 0, w = 1, label = "F4",  finger = 3, hand = "left",  row = 0 },
    F5  = { x = 4,  y = 0, w = 1, label = "F5",  finger = 4, hand = "left",  row = 0 },
    F6  = { x = 13, y = 0, w = 1, label = "F6",  finger = 4, hand = "right", row = 0 },
    F7  = { x = 14, y = 0, w = 1, label = "F7",  finger = 3, hand = "right", row = 0 },
    F8  = { x = 15, y = 0, w = 1, label = "F8",  finger = 2, hand = "right", row = 0 },
    F9  = { x = 16, y = 0, w = 1, label = "F9",  finger = 1, hand = "right", row = 0 },
    F10 = { x = 17, y = 0, w = 1, label = "F10", finger = 1, hand = "right", row = 0 },

    -- Row 1 — Number row (6 keys per side)
    Equal  = { x = 0,  y = 1, w = 1, label = "=", finger = 1, hand = "left",  row = 1 },
    Digit1 = { x = 1,  y = 1, w = 1, label = "1", finger = 1, hand = "left",  row = 1 },
    Digit2 = { x = 2,  y = 1, w = 1, label = "2", finger = 2, hand = "left",  row = 1 },
    Digit3 = { x = 3,  y = 1, w = 1, label = "3", finger = 3, hand = "left",  row = 1 },
    Digit4 = { x = 4,  y = 1, w = 1, label = "4", finger = 4, hand = "left",  row = 1 },
    Digit5 = { x = 5,  y = 1, w = 1, label = "5", finger = 4, hand = "left",  row = 1 },
    Digit6 = { x = 12, y = 1, w = 1, label = "6", finger = 4, hand = "right", row = 1 },
    Digit7 = { x = 13, y = 1, w = 1, label = "7", finger = 4, hand = "right", row = 1 },
    Digit8 = { x = 14, y = 1, w = 1, label = "8", finger = 3, hand = "right", row = 1 },
    Digit9 = { x = 15, y = 1, w = 1, label = "9", finger = 2, hand = "right", row = 1 },
    Digit0 = { x = 16, y = 1, w = 1, label = "0", finger = 1, hand = "right", row = 1 },
    Minus  = { x = 17, y = 1, w = 1, label = "-", finger = 1, hand = "right", row = 1 },

    -- Row 2 — Top alpha row (Tab Q W E R T | Y U I O P \)
    Tab       = { x = 0,  y = 2, w = 1, label = "Tab", finger = 1, hand = "left",  row = 2 },
    KeyQ      = { x = 1,  y = 2, w = 1, label = "Q",   finger = 1, hand = "left",  row = 2 },
    KeyW      = { x = 2,  y = 2, w = 1, label = "W",   finger = 2, hand = "left",  row = 2 },
    KeyE      = { x = 3,  y = 2, w = 1, label = "E",   finger = 3, hand = "left",  row = 2 },
    KeyR      = { x = 4,  y = 2, w = 1, label = "R",   finger = 4, hand = "left",  row = 2 },
    KeyT      = { x = 5,  y = 2, w = 1, label = "T",   finger = 4, hand = "left",  row = 2 },
    KeyY      = { x = 12, y = 2, w = 1, label = "Y",   finger = 4, hand = "right", row = 2 },
    KeyU      = { x = 13, y = 2, w = 1, label = "U",   finger = 4, hand = "right", row = 2 },
    KeyI      = { x = 14, y = 2, w = 1, label = "I",   finger = 3, hand = "right", row = 2 },
    KeyO      = { x = 15, y = 2, w = 1, label = "O",   finger = 2, hand = "right", row = 2 },
    KeyP      = { x = 16, y = 2, w = 1, label = "P",   finger = 1, hand = "right", row = 2 },
    Backslash = { x = 17, y = 2, w = 1, label = "\\",  finger = 1, hand = "right", row = 2 },

    -- Row 3 — Home row (Esc A S D F G | H J K L ; ')
    Escape    = { x = 0,  y = 3, w = 1, label = "Esc", finger = 1, hand = "left",  row = 3 },
    KeyA      = { x = 1,  y = 3, w = 1, label = "A",   finger = 1, hand = "left",  row = 3 },
    KeyS      = { x = 2,  y = 3, w = 1, label = "S",   finger = 2, hand = "left",  row = 3 },
    KeyD      = { x = 3,  y = 3, w = 1, label = "D",   finger = 3, hand = "left",  row = 3 },
    KeyF      = { x = 4,  y = 3, w = 1, label = "F",   finger = 4, hand = "left",  row = 3, homing = true },
    KeyG      = { x = 5,  y = 3, w = 1, label = "G",   finger = 4, hand = "left",  row = 3 },
    KeyH      = { x = 12, y = 3, w = 1, label = "H",   finger = 4, hand = "right", row = 3 },
    KeyJ      = { x = 13, y = 3, w = 1, label = "J",   finger = 4, hand = "right", row = 3, homing = true },
    KeyK      = { x = 14, y = 3, w = 1, label = "K",   finger = 3, hand = "right", row = 3 },
    KeyL      = { x = 15, y = 3, w = 1, label = "L",   finger = 2, hand = "right", row = 3 },
    Semicolon = { x = 16, y = 3, w = 1, label = ";",   finger = 1, hand = "right", row = 3 },
    Quote     = { x = 17, y = 3, w = 1, label = "'",   finger = 1, hand = "right", row = 3 },

    -- Row 4 — Bottom alpha row (thumbs moved to rows 5/6)
    -- Outer left: ` Z X C V B
    Backquote = { x = 0, y = 4, w = 1, label = "`", finger = 1, hand = "left",  row = 4 },
    KeyZ      = { x = 1, y = 4, w = 1, label = "Z", finger = 1, hand = "left",  row = 4 },
    KeyX      = { x = 2, y = 4, w = 1, label = "X", finger = 2, hand = "left",  row = 4 },
    KeyC      = { x = 3, y = 4, w = 1, label = "C", finger = 3, hand = "left",  row = 4 },
    KeyV      = { x = 4, y = 4, w = 1, label = "V", finger = 4, hand = "left",  row = 4 },
    KeyB      = { x = 5, y = 4, w = 1, label = "B", finger = 4, hand = "left",  row = 4 },
    -- Outer right: N M , . / PgUp
    KeyN   = { x = 12, y = 4, w = 1, label = "N",    finger = 4, hand = "right", row = 4 },
    KeyM   = { x = 13, y = 4, w = 1, label = "M",    finger = 4, hand = "right", row = 4 },
    Comma  = { x = 14, y = 4, w = 1, label = ",",    finger = 3, hand = "right", row = 4 },
    Period = { x = 15, y = 4, w = 1, label = ".",    finger = 2, hand = "right", row = 4 },
    Slash  = { x = 16, y = 4, w = 1, label = "/",    finger = 1, hand = "right", row = 4 },
    PageUp = { x = 17, y = 4, w = 1, label = "PgUp", finger = 1, hand = "right", row = 4 },

    -- Row 5 — Bottom edge row + upper thumb cluster (dropped from row 4).
    -- Right thumb keys are shifted +1 col so x=9 forms a visual gap between halves.
    -- Outer left (innermost col empty): MAGIC HOME END LEFT RIGHT
    Magic      = { x = 0, y = 5, w = 1, label = "Mag",   finger = 1, hand = "left", row = 5 },
    Home       = { x = 1, y = 5, w = 1, label = "Home",  finger = 1, hand = "left", row = 5 },
    End        = { x = 2, y = 5, w = 1, label = "End",   finger = 2, hand = "left", row = 5 },
    ArrowLeft  = { x = 3, y = 5, w = 1, label = "Left",  finger = 3, hand = "left", row = 5 },
    ArrowRight = { x = 4, y = 5, w = 1, label = "Right", finger = 4, hand = "left", row = 5 },
    -- Left thumb (upper): LSHFT LCTRL LOWER
    ShiftLeft    = { x = 6,  y = 5, w = 1, label = "Shft", finger = 5, hand = "left",  row = 5 },
    ControlLeft  = { x = 7,  y = 5, w = 1, label = "Ctrl", finger = 5, hand = "left",  row = 5 },
    Lower        = { x = 8,  y = 5, w = 1, label = "Lwr",  finger = 5, hand = "left",  row = 5 },
    -- Right thumb (upper): LGUI RCTRL RSHFT (LGUI = MetaLeft scancode)
    MetaLeft     = { x = 10, y = 5, w = 1, label = "Win",  finger = 5, hand = "right", row = 5 },
    ControlRight = { x = 11, y = 5, w = 1, label = "Ctrl", finger = 5, hand = "right", row = 5 },
    ShiftRight   = { x = 12, y = 5, w = 1, label = "Shft", finger = 5, hand = "right", row = 5 },
    -- Outer right (innermost col empty): UP DOWN [ ] PGDN
    ArrowUp      = { x = 13, y = 5, w = 1, label = "Up",   finger = 4, hand = "right", row = 5 },
    ArrowDown    = { x = 14, y = 5, w = 1, label = "Down", finger = 3, hand = "right", row = 5 },
    BracketLeft  = { x = 15, y = 5, w = 1, label = "[",    finger = 2, hand = "right", row = 5 },
    BracketRight = { x = 16, y = 5, w = 1, label = "]",    finger = 1, hand = "right", row = 5 },
    PageDown     = { x = 17, y = 5, w = 1, label = "PgDn", finger = 1, hand = "right", row = 5 },

    -- Row 6 — Lower thumb cluster (alone on its row, visually below the alphas).
    -- Left thumb (lower): BSPC DEL LALT
    Backspace = { x = 6, y = 6, w = 1, label = "Bksp", finger = 5, hand = "left", row = 6 },
    Delete    = { x = 7, y = 6, w = 1, label = "Del",  finger = 5, hand = "left", row = 6 },
    AltLeft   = { x = 8, y = 6, w = 1, label = "Alt",  finger = 5, hand = "left", row = 6 },
    -- Right thumb (lower): RALT RET SPACE (col gap at x=9)
    AltRight = { x = 10, y = 6, w = 1, label = "Alt",   finger = 5, hand = "right", row = 6 },
    Enter    = { x = 11, y = 6, w = 1, label = "Enter", finger = 5, hand = "right", row = 6 },
    Space    = { x = 12, y = 6, w = 1, label = "Space", finger = 5, hand = "right", row = 6 },
  },
}

return M
