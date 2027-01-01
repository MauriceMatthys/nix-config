# Serpantinum desktop shell: bar, launcher, notifications, lock screen,
# wallpaper, night light, clipboard history and the audio equalizer.
# https://serpantinum.dev
#
# - The shell itself is installed by the Home Manager part below
# - Runs as the systemd user service `serpantinum`
# - Keybinds: ../hyprland/hypr/config/keybinds.lua
# Serpantinum, user side: installs the shell and links its settings folder.
# System prerequisites are in above.
{ config, ... }:

{
  flake.modules.nixos.serpantinum.imports = [
    (
      { username, ... }:
      {
        home-manager.users.${username}.imports = [ config.flake.modules.homeManager.serpantinum ];
      }
    )
    (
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
    )
  ];

  flake.modules.homeManager.serpantinum =
    {
      config,
      inputs,
      osConfig,
      ...
    }:

    {
      imports = [ inputs.serpantinum.homeManagerModules.default ];

      programs.serpantinum = {
        enable = true; # installs the package (serpantinum, serpantinumd, ...)

        # No `settings` here on purpose: the module only writes settings.json when
        # the file doesn't exist yet, so later changes in Nix would be ignored.
        # Change settings in the settings window (Super+H) instead.

        # Runs the shell as the systemd user service `serpantinum` (the module's
        # default). Hyprland starts graphical-session.target, which starts it; it
        # restarts after a crash and logs to `journalctl --user -u serpantinum`.
        systemd.enable = true;
      };

      # ~/.config/serpantinum links to ./config in the repo checkout, so
      # changes made in the settings window end up in git. The whole folder is
      # linked, not settings.json: the shell saves by writing a new file and
      # renaming it over the old one, which would replace a link to the file.
      # On the first switch the module puts its default settings.json here.
      xdg.configFile."serpantinum".source =
        config.lib.file.mkOutOfStoreSymlink "${osConfig.programs.nh.flake}/modules/desktop/serpantinum/config";
    };
}
