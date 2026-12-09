-- Keep only your personal keybinding overrides here. Add new bindings with
-- o.bind or replace defaults with o.rebind.

-- See current bindings and descriptions:
--   omarchy menu keybindings --print

-- To disable every Omarchy default binding, set this in
-- ~/.config/hypr/hyprland.lua before require("default.hypr.omarchy"), then add
-- only the bindings you want below:
--   omarchy_default_bindings = false

-- To disable only the preinstalled app/webapp bindings, set this in the same
-- place in ~/.config/hypr/hyprland.lua:
--   omarchy_preinstalled_bindings = false

-- Add a new binding. xdg-terminal-exec opens the default terminal.
-- o.bind("SUPER + SHIFT + R", "SSH", "xdg-terminal-exec -e ssh your-server")

-- Change an existing binding. o.rebind takes the same arguments as o.bind.
-- This example replaces the default file manager with Flea.
-- o.rebind("SUPER + SHIFT + F", "File manager", { launch = "flea" })
o.rebind("SUPER + SHIFT + CTRL + ALT + h", "Focus on left window", hl.dsp.focus({ direction = "l" }))
o.rebind("SUPER + SHIFT + CTRL + ALT + l", "Focus on right window", hl.dsp.focus({ direction = "r" }))
o.rebind("SUPER + SHIFT + CTRL + ALT + k", "Focus on above window", hl.dsp.focus({ direction = "u" }))
o.rebind("SUPER + SHIFT + CTRL + ALT + j", "Focus on below window", hl.dsp.focus({ direction = "d" }))

o.rebind("SUPER + SHIFT + CTRL + ALT + F", "Full screen", hl.dsp.window.fullscreen({ mode = "fullscreen" }))
o.rebind("SUPER + SHIFT + CTRL + ALT + M", "Maximize", hl.dsp.window.fullscreen({ mode = "maximized" }))

-- Each monitor has workspaces 1-10 of its own; see default/hypr/monitor-workspaces.lua.
for workspace = 1, 10 do
	local key = "code:" .. tostring(workspace + 9)
	o.bind("SUPER + " .. key, "Switch to workspace " .. workspace, o.workspaces.focus(workspace))
	o.bind(
		"CTRL + SHIFT + ALT + " .. key,
		"Move window to workspace " .. workspace,
		o.workspaces.move_window(workspace)
	)
	o.bind(
		"SUPER + SHIFT + ALT + " .. key,
		"Move window silently to workspace " .. workspace,
		o.workspaces.move_window(workspace, false)
	)
end

-- Disable a default binding without replacing it.
hl.unbind("SUPER + F")
hl.unbind("SUPER + ALT + F")
hl.unbind("SUPER + CTRL + F")
hl.unbind("SUPER + CTRL + ALT + F")

-- Logitech MX Keys examples:
-- o.bind("SUPER + H", nil, "voxtype record toggle")
-- o.bind("SUPER + PERIOD", nil, { panel = "omarchy.emojis" })
