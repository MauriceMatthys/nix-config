# Serpantinum, user side: installs the shell and links its settings folder.
# System prerequisites are in modules/nixos/desktop/serpantinum.nix.
{
  config,
  inputs,
  osConfig,
  username,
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

  # ~/.config/serpantinum links to ./serpantinum in the repo checkout, so
  # changes made in the settings window end up in git. The whole folder is
  # linked, not settings.json: the shell saves by writing a new file and
  # renaming it over the old one, which would replace a link to the file.
  # On the first switch the module puts its default settings.json here.
  xdg.configFile."serpantinum".source =
    config.lib.file.mkOutOfStoreSymlink "${osConfig.programs.nh.flake}/home/${username}/serpantinum";
}
