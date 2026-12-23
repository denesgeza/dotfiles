-- Change the default Omarchy look'n'feel.

-- Opt another application in to Omarchy's standard transparency.
-- Find its class with: hyprctl clients
-- o.transparent_window("my-app")
-- o.transparent_window("my-app", "0.9 0.85") -- Custom active/inactive opacity.
o.transparent_window("chromium", "0.9 0.9")
o.transparent_window("zen", "0.9 0.9")

-- https://wiki.hypr.land/Configuring/Basics/Variables/#general
hl.config({
	general = {
		-- No gaps between windows or borders.
		gaps_in = 2, -- inner
		gaps_out = 2, -- outer
		border_size = 2,

		-- Change to niri-like side-scrolling layout.
		layout = "scrolling", ---@type "scrolling" | "dwindle" | "monocle" | "master" | "floating" | "custom"
	},
})

-- https://wiki.hypr.land/Configuring/Basics/Variables/#decoration
hl.config({
	decoration = {
		-- Use round window corners.
		rounding = 0,

		-- Dim unfocused windows (0.0 = no dim, 1.0 = fully dimmed).
		dim_inactive = true,
		dim_strength = 0.15,
	},
})

-- https://wiki.hypr.land/Configuring/Basics/Variables/#animations
-- hl.config({
--   animations = {
--     -- Disable all animations.
--     enabled = false,
--   },
-- })

-- https://wiki.hypr.land/Configuring/Basics/Variables/#layout
-- hl.config({
--   layout = {
--     -- Avoid overly wide single-window layouts on wide screens.
--     single_window_aspect_ratio = { 1, 1 },
--   },
-- })

-- https://wiki.hypr.land/Configuring/Layouts/Scrolling-Layout/
hl.config({
	dwindle = {
		force_split = 0, ---@type 0 | 1 | 2 -- 0 = follows moouse, 1 = always split left, 2 = always split right ot bottom
	},
	scrolling = {
		-- See only one column per screen instead of two.
		column_width = 0.97, ---@type number -- 0.0 to 1.0, where 1.0 is the full screen width
		fullscreen_on_one_column = true, ---@type boolean
		follow_focus = 1, ---@type 1 | 2
		direction = "right", ---@type "right" | "left" | "up" | "down"
	},
})
