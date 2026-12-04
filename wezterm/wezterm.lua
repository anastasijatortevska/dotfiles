local wezterm = require 'wezterm'
local config = wezterm.config_builder()
 
config.background = {
	{
	    source = { Color = "#172c38", },
	    -- width = "100%",
	    -- height = "100%",
	    },
    -- {
    -- source = { File = "/home/tasija/Code/berries.jpeg", },
	-- opacity = 0.5,

	-- vertical_align = "Bottom",
	-- horizontal_align = "Left",
	-- width = 1230,
	-- height = 1660,
	-- repeat_x = "Mirror",
	-- repeat_y = "NoRepeat",
	-- attachment = "Fixed",
    }
-- }

-- meadow — palette pulled from dotfiles/bgs/wizard.jpg
config.color_schemes = {
    ["meadow"] = {
        foreground    = "#f7fcfb",
        background    = "#172c38",
        cursor_bg     = "#b4f27a",
        cursor_fg     = "#172c38",
        cursor_border = "#b4f27a",
        selection_bg  = "#294a58",
        selection_fg  = "#f7fcfb",
        split         = "#294a58",
        ansi    = { "#1e3946", "#ff6b6b", "#7fc35a", "#f4ecbf", "#6fb6ff", "#ffb3c1", "#4fd6d6", "#d4e6e4" },
        brights = { "#8fb0bd", "#ff8f8f", "#b4f27a", "#fbf4d0", "#9fd0ff", "#ffc0cc", "#8af0ee", "#ffffff" },
    },
}
config.color_scheme = "meadow"
config.xcursor_theme = "oreo-meadow-cursors"
config.xcursor_size = 32
 
config.window_background_opacity = 0.80
config.window_padding = { left = "20px", right = "20px", top = "20px", bottom = "20px" }
 
config.font = wezterm.font ('Hack', {stretch = 'Expanded', weight = "Regular"})
config.font_size = 11.5
 
config.enable_tab_bar =  false
 
config.max_fps = 120
 
config.keys = {
    { key = "c", mods = "SUPER", action = wezterm.action.DisableDefaultAssignment, },
    { key = "v", mods = "SUPER", action = wezterm.action.DisableDefaultAssignment, },
}
 
return config

