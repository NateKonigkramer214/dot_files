--  Pull in the wezterm API
local wezterm = require("wezterm")
local act = wezterm.action

-- This will hold the configuration.
local config = {}

if wezterm.config_builder then
	config = wezterm.config_builder()
end

--====================================================================
-- Fedora & X11 (X.Org) Specifics
--====================================================================
config.color_scheme = "Catppuccin Mocha"

--====================================================================
-- Font Configuration
--====================================================================

-- !!! IMPORTANT !!!
-- Replace 'JetBrainsMono NF' with the exact name you
-- found using `fc-list | grep "JetBrains"`
config.font = wezterm.font("JetBrainsMono NF")

-- If you are still having trouble, comment out the line above
-- and uncomment this safe one to test again:
-- config.font = wezterm.font 'monospace'

config.font_size = 14.0
config.font_rules = {
	{
		italic = true,
		font = wezterm.font({
			-- Make sure this family name also matches
			family = "JetBrainsMono NF",
			style = "Italic",
		}),
	},
}

--====================================================================
-- Appearance & Feel
--====================================================================
config.window_padding = {
	left = 10,
	right = 10,
	top = 10,
	bottom = 5,
}
config.window_background_opacity = 0.95
config.text_background_opacity = 0.95
config.hide_tab_bar_if_only_one_tab = true
config.use_fancy_tab_bar = false
config.default_cursor_style = "BlinkingBar"

--====================================================================
-- Key Bindings
--====================================================================
-- Make sure you have xclip: `sudo dnf install xclip`

config.keys = {
	{ key = "c", mods = "CTRL", action = act.CopyTo("Clipboard") },
	{ key = " ", mods = "SHIFT", action = act.PasteFrom("Clipboard") }, -- SHIFT + SPACE

	-- Panes
	{ key = "-", mods = "ALT", action = act.SplitHorizontal({ domain = "CurrentPaneDomain" }) },
	{ key = "\\", mods = "ALT|SHIFT", action = act.SplitVertical({ domain = "CurrentPaneDomain" }) },
	{ key = "LeftArrow", mods = "ALT", action = act.ActivatePaneDirection("Left") },
	{ key = "RightArrow", mods = "ALT", action = act.ActivatePaneDirection("Right") },
	{ key = "UpArrow", mods = "ALT", action = act.ActivatePaneDirection("Up") },
	{ key = "DownArrow", mods = "ALT", action = act.ActivatePaneDirection("Down") },
	{ key = "LeftArrow", mods = "CTRL|ALT", action = act.AdjustPaneSize({ "Left", 1 }) },
	{ key = "RightArrow", mods = "CTRL|ALT", action = act.AdjustPaneSize({ "Right", 1 }) },
	{ key = "UpArrow", mods = "CTRL|ALT", action = act.AdjustPaneSize({ "Up", 1 }) },
	{ key = "DownArrow", mods = "CTRL|ALT", action = act.AdjustPaneSize({ "Down", 1 }) },

	-- Tabs
	{ key = "t", mods = "ALT", action = act.SpawnTab("CurrentPaneDomain") },
	{ key = "1", mods = "ALT", action = act.ActivateTab(0) },
	{ key = "2", mods = "ALT", action = act.ActivateTab(1) },
	{ key = "3", mods = "ALT", action = act.ActivateTab(2) },
	{ key = "4", mods = "ALT", action = act.ActivateTab(3) },
	{ key = "5", mods = "ALT", action = act.ActivateTab(4) },
}

--====================================================================
-- Fedora Toolbox / Distrobox Integration
--====================================================================
local toolbox_name = "my-toolbox-name"

wezterm.on("gui-startup", function(cmd)
	local tab, pane, window = wezterm.mux.spawn_window(cmd or {})
	window:gui_window():maximize()
end)

config.launch_menu = {
	{ label = "Fedora (Host)", args = { "zsh" } },
	{ label = "Toolbox: " .. toolbox_name, args = { "toolbox", "enter", toolbox_name } },
	{ label = "Distrobox", args = { "distrobox", "enter", "distrobox" } },
}

return config
