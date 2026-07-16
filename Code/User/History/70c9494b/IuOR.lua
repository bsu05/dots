debug.disable_logs = false
debug.gl_debugging = true

--------------
---programs---
--------------
local terminal = "kitty"
local fileManager = "dolphin"
local menu = "rofi -show drun"
local browser = "zen-browser"

-- autostart
hl.on("hyprland.start", function ()
	hl.exec_cmd(terminal)
	hl.exec_cmd("waybar -c ~/.config/waybar/config.jsonc")
	hl.exec_cmd("hyprpaper")
	end)

-----------
---input---
-----------
hl.config({
	input = {
		kb_layout = "us",
		kb_variant = "",
		kb_model = "",
		kb_options = "",
		kb_rules = "",

		follow_mouse = 1,

		sensitivity = 0,

		touchpad = {
			natural_scroll = false,
		},
	},
})

hl.gesture({
	fingers = 3, 
	direction = "horizontal",
	action = "workspace"
})


--------------
---Monitors---
--------------
hl.monitor({
	output = "eDP-1",
	mode = "1920x1200",
	position = "0x0",
	scale = 1.5,
})

hl.monitor({
	output = "DP-2",
	mode = "1920x1080",
	position = "0x-1200",
	scale = 1,
})

hl.monitor({
	output = "DP-3",
	mode = "1920x1080",
	position = "0x-1200",
	scale = 1,
})

hl.monitor({
	output = "HDMI-A-1",
	mode = "1920x1080",
	position = "0x-1200",
	scale = 1,
})

hl.gesture({
	fingers = 3,
	direction = "horizontal",
	action = "workspace"

})


--------------
---Keybinds---
--------------

local mainMod = "SUPER"

hl.bind(mainMod .. " + return", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))
hl.bind(mainMod .. " + SPACE", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + Z", hl.dsp.exec_cmd(browser))
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd("code"))

--Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }))

--Switch workspaces with mainMod + {0,9}
--Move active window to a workspace with mainMod + SHIFT + {0,9}
for i = 1, 10 do
	local key = i % 10
	hl.bind(mainMod .. " + " .. key, 	hl.dsp.focus({ workspace = i }))
	hl.bind(mainMod .. " + SHIFT + " .. key,hl.dsp.window.move({ workspace = i }))
end
