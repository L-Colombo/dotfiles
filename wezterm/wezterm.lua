local wezterm = require("wezterm")
local config = {}

-- Fonts
config.font = wezterm.font("CaskaydiaCove Nerd Font Propo")
config.font_size = 16

-- Colors
-- config.color_scheme = "Gruvbox dark, hard (base16)"
-- config.color_scheme = "Kasugano (terminal.sexy)"
config.color_scheme = "Kanagawa (Gogh)"
config.colors = {
    cursor_border = "#fc0fc0",
    cursor_bg = "#fc0fc0",
    cursor_fg = "black"
}

-- Tab bar
config.hide_tab_bar_if_only_one_tab = true
config.tab_bar_at_bottom = true

-- Panes
config.inactive_pane_hsb = {
    saturation = 0.9,
    brightness = 0.8,
}

-- Window
config.window_background_opacity = 0.95

return config
