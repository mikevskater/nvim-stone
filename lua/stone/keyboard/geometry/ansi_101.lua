-- stone/keyboard/geometry/ansi_101.lua
-- ANSI 101 keyboard geometry: physical key positions in unit coordinates.
-- Pure data, keyed by W3C UI Events `KeyboardEvent.code` values.
-- No dependencies.

---@class StoneKeyboardKey
---@field x number Left edge in U units (1U = one standard key width)
---@field y number Top edge in U units (1U = one standard key height)
---@field w number Width in U units
---@field label string Display string for the key face
---@field finger 1|2|3|4|5 1=pinky, 2=ring, 3=middle, 4=index, 5=thumb
---@field hand "left"|"right"
---@field row 0|1|2|3|4|5 0=function, 1=number, 2=top, 3=home, 4=bottom, 5=mod
---@field homing boolean? True for keys with a touch-typing nub (KeyF, KeyJ)

---@class StoneKeyboardGeometryMeta
---@field name string
---@field rows integer
---@field units_wide number
---@field units_tall number

---@class StoneKeyboardGeometry
---@field meta StoneKeyboardGeometryMeta
---@field keys table<string, StoneKeyboardKey>

---@type StoneKeyboardGeometry
local M = {
  meta = {
    name = "ansi_101",
    rows = 6,
    units_wide = 18.25,
    units_tall = 6.5,
  },
  keys = {
    -- Row 0 — Function row
    Escape       = { x = 0,     y = 0,   w = 1,    label = "Esc", finger = 1, hand = "left",  row = 0 },
    F1           = { x = 2,     y = 0,   w = 1,    label = "F1",  finger = 1, hand = "left",  row = 0 },
    F2           = { x = 3,     y = 0,   w = 1,    label = "F2",  finger = 2, hand = "left",  row = 0 },
    F3           = { x = 4,     y = 0,   w = 1,    label = "F3",  finger = 3, hand = "left",  row = 0 },
    F4           = { x = 5,     y = 0,   w = 1,    label = "F4",  finger = 4, hand = "left",  row = 0 },
    F5           = { x = 6.5,   y = 0,   w = 1,    label = "F5",  finger = 4, hand = "left",  row = 0 },
    F6           = { x = 7.5,   y = 0,   w = 1,    label = "F6",  finger = 4, hand = "right", row = 0 },
    F7           = { x = 8.5,   y = 0,   w = 1,    label = "F7",  finger = 4, hand = "right", row = 0 },
    F8           = { x = 9.5,   y = 0,   w = 1,    label = "F8",  finger = 3, hand = "right", row = 0 },
    F9           = { x = 11,    y = 0,   w = 1,    label = "F9",  finger = 2, hand = "right", row = 0 },
    F10          = { x = 12,    y = 0,   w = 1,    label = "F10", finger = 1, hand = "right", row = 0 },
    F11          = { x = 13,    y = 0,   w = 1,    label = "F11", finger = 1, hand = "right", row = 0 },
    F12          = { x = 14,    y = 0,   w = 1,    label = "F12", finger = 1, hand = "right", row = 0 },
    PrintScreen  = { x = 15.25, y = 0,   w = 1,    label = "PrSc",finger = 1, hand = "right", row = 0 },
    ScrollLock   = { x = 16.25, y = 0,   w = 1,    label = "ScLk",finger = 1, hand = "right", row = 0 },
    Pause        = { x = 17.25, y = 0,   w = 1,    label = "Pause",finger = 1, hand = "right", row = 0 },

    -- Row 1 — Number row
    Backquote    = { x = 0,     y = 1.5, w = 1,    label = "`",   finger = 1, hand = "left",  row = 1 },
    Digit1       = { x = 1,     y = 1.5, w = 1,    label = "1",   finger = 1, hand = "left",  row = 1 },
    Digit2       = { x = 2,     y = 1.5, w = 1,    label = "2",   finger = 2, hand = "left",  row = 1 },
    Digit3       = { x = 3,     y = 1.5, w = 1,    label = "3",   finger = 3, hand = "left",  row = 1 },
    Digit4       = { x = 4,     y = 1.5, w = 1,    label = "4",   finger = 4, hand = "left",  row = 1 },
    Digit5       = { x = 5,     y = 1.5, w = 1,    label = "5",   finger = 4, hand = "left",  row = 1 },
    Digit6       = { x = 6,     y = 1.5, w = 1,    label = "6",   finger = 4, hand = "right", row = 1 },
    Digit7       = { x = 7,     y = 1.5, w = 1,    label = "7",   finger = 4, hand = "right", row = 1 },
    Digit8       = { x = 8,     y = 1.5, w = 1,    label = "8",   finger = 3, hand = "right", row = 1 },
    Digit9       = { x = 9,     y = 1.5, w = 1,    label = "9",   finger = 2, hand = "right", row = 1 },
    Digit0       = { x = 10,    y = 1.5, w = 1,    label = "0",   finger = 1, hand = "right", row = 1 },
    Minus        = { x = 11,    y = 1.5, w = 1,    label = "-",   finger = 1, hand = "right", row = 1 },
    Equal        = { x = 12,    y = 1.5, w = 1,    label = "=",   finger = 1, hand = "right", row = 1 },
    Backspace    = { x = 13,    y = 1.5, w = 2,    label = "Bksp",finger = 1, hand = "right", row = 1 },
    Insert       = { x = 15.25, y = 1.5, w = 1,    label = "Ins", finger = 1, hand = "right", row = 1 },
    Home         = { x = 16.25, y = 1.5, w = 1,    label = "Home",finger = 1, hand = "right", row = 1 },
    PageUp       = { x = 17.25, y = 1.5, w = 1,    label = "PgUp",finger = 1, hand = "right", row = 1 },

    -- Row 2 — Top row
    Tab          = { x = 0,     y = 2.5, w = 1.5,  label = "Tab", finger = 1, hand = "left",  row = 2 },
    KeyQ         = { x = 1.5,   y = 2.5, w = 1,    label = "Q",   finger = 1, hand = "left",  row = 2 },
    KeyW         = { x = 2.5,   y = 2.5, w = 1,    label = "W",   finger = 2, hand = "left",  row = 2 },
    KeyE         = { x = 3.5,   y = 2.5, w = 1,    label = "E",   finger = 3, hand = "left",  row = 2 },
    KeyR         = { x = 4.5,   y = 2.5, w = 1,    label = "R",   finger = 4, hand = "left",  row = 2 },
    KeyT         = { x = 5.5,   y = 2.5, w = 1,    label = "T",   finger = 4, hand = "left",  row = 2 },
    KeyY         = { x = 6.5,   y = 2.5, w = 1,    label = "Y",   finger = 4, hand = "right", row = 2 },
    KeyU         = { x = 7.5,   y = 2.5, w = 1,    label = "U",   finger = 4, hand = "right", row = 2 },
    KeyI         = { x = 8.5,   y = 2.5, w = 1,    label = "I",   finger = 3, hand = "right", row = 2 },
    KeyO         = { x = 9.5,   y = 2.5, w = 1,    label = "O",   finger = 2, hand = "right", row = 2 },
    KeyP         = { x = 10.5,  y = 2.5, w = 1,    label = "P",   finger = 1, hand = "right", row = 2 },
    BracketLeft  = { x = 11.5,  y = 2.5, w = 1,    label = "[",   finger = 1, hand = "right", row = 2 },
    BracketRight = { x = 12.5,  y = 2.5, w = 1,    label = "]",   finger = 1, hand = "right", row = 2 },
    Backslash    = { x = 13.5,  y = 2.5, w = 1.5,  label = "\\",  finger = 1, hand = "right", row = 2 },
    Delete       = { x = 15.25, y = 2.5, w = 1,    label = "Del", finger = 1, hand = "right", row = 2 },
    End          = { x = 16.25, y = 2.5, w = 1,    label = "End", finger = 1, hand = "right", row = 2 },
    PageDown     = { x = 17.25, y = 2.5, w = 1,    label = "PgDn",finger = 1, hand = "right", row = 2 },

    -- Row 3 — Home row
    CapsLock     = { x = 0,     y = 3.5, w = 1.75, label = "Caps",finger = 1, hand = "left",  row = 3 },
    KeyA         = { x = 1.75,  y = 3.5, w = 1,    label = "A",   finger = 1, hand = "left",  row = 3 },
    KeyS         = { x = 2.75,  y = 3.5, w = 1,    label = "S",   finger = 2, hand = "left",  row = 3 },
    KeyD         = { x = 3.75,  y = 3.5, w = 1,    label = "D",   finger = 3, hand = "left",  row = 3 },
    KeyF         = { x = 4.75,  y = 3.5, w = 1,    label = "F",   finger = 4, hand = "left",  row = 3, homing = true },
    KeyG         = { x = 5.75,  y = 3.5, w = 1,    label = "G",   finger = 4, hand = "left",  row = 3 },
    KeyH         = { x = 6.75,  y = 3.5, w = 1,    label = "H",   finger = 4, hand = "right", row = 3 },
    KeyJ         = { x = 7.75,  y = 3.5, w = 1,    label = "J",   finger = 4, hand = "right", row = 3, homing = true },
    KeyK         = { x = 8.75,  y = 3.5, w = 1,    label = "K",   finger = 3, hand = "right", row = 3 },
    KeyL         = { x = 9.75,  y = 3.5, w = 1,    label = "L",   finger = 2, hand = "right", row = 3 },
    Semicolon    = { x = 10.75, y = 3.5, w = 1,    label = ";",   finger = 1, hand = "right", row = 3 },
    Quote        = { x = 11.75, y = 3.5, w = 1,    label = "'",   finger = 1, hand = "right", row = 3 },
    Enter        = { x = 12.75, y = 3.5, w = 2.25, label = "Enter",finger = 1,hand = "right", row = 3 },

    -- Row 4 — Bottom row
    ShiftLeft    = { x = 0,     y = 4.5, w = 2.25, label = "Shift",finger = 1,hand = "left",  row = 4 },
    KeyZ         = { x = 2.25,  y = 4.5, w = 1,    label = "Z",   finger = 1, hand = "left",  row = 4 },
    KeyX         = { x = 3.25,  y = 4.5, w = 1,    label = "X",   finger = 2, hand = "left",  row = 4 },
    KeyC         = { x = 4.25,  y = 4.5, w = 1,    label = "C",   finger = 3, hand = "left",  row = 4 },
    KeyV         = { x = 5.25,  y = 4.5, w = 1,    label = "V",   finger = 4, hand = "left",  row = 4 },
    KeyB         = { x = 6.25,  y = 4.5, w = 1,    label = "B",   finger = 4, hand = "left",  row = 4 },
    KeyN         = { x = 7.25,  y = 4.5, w = 1,    label = "N",   finger = 4, hand = "right", row = 4 },
    KeyM         = { x = 8.25,  y = 4.5, w = 1,    label = "M",   finger = 4, hand = "right", row = 4 },
    Comma        = { x = 9.25,  y = 4.5, w = 1,    label = ",",   finger = 3, hand = "right", row = 4 },
    Period       = { x = 10.25, y = 4.5, w = 1,    label = ".",   finger = 2, hand = "right", row = 4 },
    Slash        = { x = 11.25, y = 4.5, w = 1,    label = "/",   finger = 1, hand = "right", row = 4 },
    ShiftRight   = { x = 12.25, y = 4.5, w = 2.75, label = "Shift",finger = 1,hand = "right", row = 4 },
    ArrowUp      = { x = 16.25, y = 4.5, w = 1,    label = "Up",  finger = 1, hand = "right", row = 4 },

    -- Row 5 — Modifier / space row
    ControlLeft  = { x = 0,     y = 5.5, w = 1.25, label = "Ctrl",finger = 1, hand = "left",  row = 5 },
    MetaLeft     = { x = 1.25,  y = 5.5, w = 1.25, label = "Win", finger = 1, hand = "left",  row = 5 },
    AltLeft      = { x = 2.5,   y = 5.5, w = 1.25, label = "Alt", finger = 5, hand = "left",  row = 5 },
    Space        = { x = 3.75,  y = 5.5, w = 6.25, label = "Space",finger = 5,hand = "right", row = 5 },
    AltRight     = { x = 10,    y = 5.5, w = 1.25, label = "Alt", finger = 5, hand = "right", row = 5 },
    MetaRight    = { x = 11.25, y = 5.5, w = 1.25, label = "Win", finger = 1, hand = "right", row = 5 },
    ContextMenu  = { x = 12.5,  y = 5.5, w = 1.25, label = "Menu",finger = 1, hand = "right", row = 5 },
    ControlRight = { x = 13.75, y = 5.5, w = 1.25, label = "Ctrl",finger = 1, hand = "right", row = 5 },
    ArrowLeft    = { x = 15.25, y = 5.5, w = 1,    label = "Left",finger = 1, hand = "right", row = 5 },
    ArrowDown    = { x = 16.25, y = 5.5, w = 1,    label = "Down",finger = 1, hand = "right", row = 5 },
    ArrowRight   = { x = 17.25, y = 5.5, w = 1,    label = "Right",finger = 1,hand = "right", row = 5 },
  },
}

return M
