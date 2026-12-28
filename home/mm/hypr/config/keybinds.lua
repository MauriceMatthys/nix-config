-- Keybinds, following Serpantinum's defaults (https://serpantinum.dev/faq).
-- Shell panels open with `serpantinum msg toggle <panel>`.

local mainMod = "SUPER"
local terminal = "kitty"
local browser = "flatpak run app.zen_browser.zen" -- Zen Browser (Flatpak)
local fileManager = "ski" -- Ski, Serpantinum's file manager

local function run(cmd)
	return hl.dsp.exec_cmd(cmd)
end

-- Apps
hl.bind(mainMod .. " + RETURN", run(terminal))
hl.bind(mainMod .. " + F", run(browser))
hl.bind(mainMod .. " + E", run(fileManager))

-- Shell panels
local panels = {
	D = "launcher",
	H = "guide", -- settings and keybind cheat sheet
	W = "wallpaper",
	B = "system", -- system / power menu
	N = "network", -- Wi-Fi and Bluetooth
	V = "volume",
	M = "music", -- music and equalizer
	S = "calendar",
	C = "clipboard",
	A = "autohide", -- toggle bar auto-hide
}
for key, panel in pairs(panels) do
	hl.bind(mainMod .. " + " .. key, run("serpantinum msg toggle " .. panel))
end

hl.bind(mainMod .. " + L", run("serpantinum lock"), { locked = true })
hl.bind(mainMod .. " + R", run("serpantinum reload"))

-- Windows
hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + ALT + F", hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" }))
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Focus (Super + arrows)
hl.bind(mainMod .. " + Left", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + Right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + Up", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + Down", hl.dsp.focus({ direction = "down" }))

-- Move (Super + Ctrl + arrows)
hl.bind(mainMod .. " + CTRL + Left", hl.dsp.window.move({ direction = "l" }))
hl.bind(mainMod .. " + CTRL + Right", hl.dsp.window.move({ direction = "r" }))
hl.bind(mainMod .. " + CTRL + Up", hl.dsp.window.move({ direction = "u" }))
hl.bind(mainMod .. " + CTRL + Down", hl.dsp.window.move({ direction = "d" }))

-- Resize (Super + Shift + arrows)
hl.bind(mainMod .. " + SHIFT + Left", hl.dsp.window.resize({ x = -50, y = 0, relative = true }), { repeating = true })
hl.bind(mainMod .. " + SHIFT + Right", hl.dsp.window.resize({ x = 50, y = 0, relative = true }), { repeating = true })
hl.bind(mainMod .. " + SHIFT + Up", hl.dsp.window.resize({ x = 0, y = -50, relative = true }), { repeating = true })
hl.bind(mainMod .. " + SHIFT + Down", hl.dsp.window.resize({ x = 0, y = 50, relative = true }), { repeating = true })

-- Workspaces 1-10 (key 0 is workspace 10). Routed through the shell so the
-- bar's workspace indicator stays in sync.
for i = 1, 10 do
	local key = tostring(i % 10)
	local ws = tostring(i)
	hl.bind(mainMod .. " + " .. key, run("serpantinum msg workspace " .. ws))
	hl.bind(mainMod .. " + SHIFT + " .. key, run("serpantinum msg workspace " .. ws .. " move"))
end

-- Cycle workspaces
hl.bind(mainMod .. " + TAB", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + SHIFT + TAB", hl.dsp.focus({ workspace = "e-1" }))

-- Screenshots
hl.bind("Print", run("serpantinum screenshot")) -- region
hl.bind("SHIFT + Print", run("serpantinum screenshot --edit")) -- region, then edit in Satty
hl.bind(mainMod .. " + Print", run("serpantinum screenshot --full"))
hl.bind(mainMod .. " + SHIFT + Print", run("serpantinum screenshot --full --edit"))

-- Media keys
hl.bind("XF86AudioRaiseVolume", run("serpantinum volume raise"), { repeating = true, locked = true })
hl.bind("XF86AudioLowerVolume", run("serpantinum volume lower"), { repeating = true, locked = true })
hl.bind("XF86AudioMute", run("serpantinum volume mute-toggle"), { locked = true })
hl.bind("XF86AudioMicMute", run("serpantinum volume mic-toggle"), { locked = true })
hl.bind("XF86AudioPlay", run("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPause", run("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioNext", run("playerctl next"), { locked = true })
hl.bind("XF86AudioPrev", run("playerctl previous"), { locked = true })

-- Vesktop voice controls
hl.bind("Pause", run("vesktop --run-shortcut toggleDeafen"), { locked = true })
hl.bind("Scroll_Lock", run("vesktop --run-shortcut toggleMute"), { locked = true })
-- blueberry.keybinds {"name": "serpantinum plugin ipc blueberry.keybinds toggleEditor", "group": 1}
hl.bind("SUPER + K", hl.dsp.exec_cmd("serpantinum plugin ipc blueberry.keybinds toggleEditor"))
