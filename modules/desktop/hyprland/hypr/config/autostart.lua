-- Programs to start together with Hyprland.
-- The shell (Serpantinum) and the polkit agent aren't here: they are systemd
-- user services that start with graphical-session.target, which Hyprland
-- starts itself. Don't add `serpantinumd start` here, or it runs twice.
--
-- Add other programs like this:
-- hl.on("hyprland.start", function()
--     hl.exec_cmd("some-program")
-- end)

-- Claim the keyring daemon that SDDM started and unlocked at login, so the
-- session keeps using it. Without this the login daemon was gone later and
-- apps started a fresh, locked one ("login keyring did not get unlocked").
-- Same symptom as nixpkgs issue #504370.
hl.on("hyprland.start", function()
	hl.exec_cmd("gnome-keyring-daemon --start --components=secrets")
	hl.exec_cmd("systemctl --user set-environment XDG_SESSION_TYPE=wayland")
end)
