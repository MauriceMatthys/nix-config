# Serpantinum desktop shell: bar, launcher, notifications, lock screen,
# wallpaper, night light, clipboard history and the audio equalizer.
# https://serpantinum.dev
#
# - The shell itself is installed by home/mm/serpantinum.nix
# - Runs as the systemd user service `serpantinum`
# - Keybinds: home/mm/hypr/config/keybinds.lua
{ inputs, pkgs, ... }:

{
  imports = [ inputs.serpantinum.nixosModules.default ];

  # System prerequisites only (NetworkManager, i2c, ALSA, the Ski file
  # manager). The services it turns on are defaults (mkDefault), so a setting
  # elsewhere wins.
  programs.serpantinum.enable = true;

  # App theming (GTK) sets dark/light mode with `gsettings set
  # org.gnome.desktop.interface color-scheme ...`. The portal passes that to
  # Zen, Chromium and other apps. If `gsettings` isn't on PATH, Serpantinum
  # silently skips this step and browsers stay light.
  # - glib: provides the `gsettings` command
  # - gsettings-desktop-schemas: defines org.gnome.desktop.interface. On
  #   NixOS it is not in a standard location, so it is added to XDG_DATA_DIRS
  #   (set via PAM, so the serpantinum user service gets it too)
  # - dconf: the storage backend gsettings writes to
  # - adw-gtk3: GTK3 apps only take Serpantinum's colors with this theme.
  #   Serpantinum switches to it itself when it finds it in a themes folder
  #   under XDG_DATA_DIRS (which includes the system profile).
  programs.dconf.enable = true;
  environment.systemPackages = [
    pkgs.glib
    pkgs.adw-gtk3
  ];
  environment.sessionVariables.XDG_DATA_DIRS = [
    "${pkgs.gsettings-desktop-schemas}/share/gsettings-schemas/${pkgs.gsettings-desktop-schemas.name}"
  ];
}
