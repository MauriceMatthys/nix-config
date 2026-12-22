-- Session environment (as in Serpantinum's sample config).
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_TYPE", "wayland")
hl.env("XDG_SESSION_DESKTOP", "Hyprland")

-- SSH agent from GNOME Keyring (gcr-ssh-agent). systemd already knows it, but
-- Hyprland is started by SDDM, so terminals wouldn't get it otherwise.
hl.env("SSH_AUTH_SOCK", (os.getenv("XDG_RUNTIME_DIR") or "/run/user/1000") .. "/gcr/ssh")
