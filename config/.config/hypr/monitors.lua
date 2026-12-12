-- Scale, resolution and arrangement are set from the monitor panel in the top
-- bar, as are refresh rate and rotation, and saved for each monitor in
-- ~/.local/state/omarchy/monitors/settings. This file is for what the panel
-- doesn't cover, and it loads after Omarchy's defaults. A choice made in the
-- panel still wins for that monitor, unless the panel's choices are switched
-- off below.
--
-- See https://wiki.hypr.land/Configuring/Basics/Monitors/
-- List current monitors and supported resolutions with: hyprctl monitors all

-- Ignore the monitor panel's saved choices, so this file alone sets every
-- monitor, such as to keep the same setup in your dotfiles across machines.
-- The panel's changes then last only until Hyprland reloads. With the panel
-- off, match a monitor by its description rather than the port it's in:
-- hl.monitor({ output = "desc:Dell Inc. DELL U2723QE", mode = "preferred", position = "auto", scale = 1.5 })
-- omarchy_monitor_panel_settings = false

-- Scale every monitor without a choice of its own (Omarchy picks "auto").
-- hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1.6 })

-- GTK and XWayland scale, a whole number (Omarchy sets 2 until a scale is
-- chosen in the panel, then follows the lowest monitor scale).
-- hl.env("GDK_SCALE", "1")

-- Keep a monitor off, such as the phantom output an Apple 6K XDR can show.
-- hl.monitor({ output = "DP-3", disabled = true })

-- Run a mode the panel doesn't offer: a resolution below 1080p or of another
-- shape, a fast rate at a resolution other than the current one, or a scale
-- outside its presets.
-- hl.monitor({ output = "DP-2", mode = "2560x1440@144", position = "auto", scale = 1.5 })

-- 10-bit color.
-- hl.monitor({ output = "DP-2", mode = "preferred", position = "auto", scale = 1, bitdepth = 10 })

-- Variable refresh rate (0 = off, 1 = always, 2 = fullscreen only, 3 = fullscreen games/video).
-- hl.config({ misc = { vrr = 2 } })

-- Kept from your earlier monitors.lua, which is saved as monitors.lua.bak.1797048491.
local omarchy_monitor_scale = 1

-- ponytail: GDK_SCALE dropped; per-monitor scale handles GTK sizing.
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = omarchy_monitor_scale })

-- Pinned positions. "auto" assigns by connection order, so monitors swapped sides
-- depending on which came up first -- worst with the two identical LG ULTRAFINEs.
-- Matched by desc: (serial) instead of DP-N port names, which are not stable.
--
-- Physical layout, left to right:
--   Acer 2560 | LG 2560 | Sceptre 3440 | LG 2560   = 11120 wide (logical)
-- The LGs run 3840x2160 at scale 1.5, so each occupies 2560 logical px.
-- Acer runs 2560x1080@60: its HDMI link has no bandwidth for 3440x1440 above 29.97Hz.
hl.monitor({ output = "desc:Acer Technologies Acer XR341CK T3MAA0014200", mode = "2560x1080@60", position = "0x0", scale = omarchy_monitor_scale })
hl.monitor({ output = "desc:LG Electronics LG ULTRAFINE 508RMMDCD643", mode = "preferred", position = "8560x0", scale = 1.5 })
hl.monitor({ output = "desc:Sceptre Tech Inc Sceptre O34", mode = "3440x1440@180", position = "5120x0", scale = omarchy_monitor_scale })
hl.monitor({ output = "desc:LG Electronics LG ULTRAFINE 508RMGCCD663", mode = "preferred", position = "2560x0", scale = 1.5 })

