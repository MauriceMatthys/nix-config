-- Hyprland config (Lua, Hyprland 0.55+).
-- Based on Serpantinum's sample config (compositors/hyprland in
-- https://github.com/ilyamiro/serpantinum).
-- ~/.config/hypr links to this folder (home/mm/hyprland.nix), so edits apply
-- without a rebuild. Run `hyprctl reload` if a change doesn't show up.

require("config/env")
require("config/autostart")
require("config/monitors")
require("config/settings")
require("config/keybinds")
require("config/windowrules")
