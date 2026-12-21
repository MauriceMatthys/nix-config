# Hyprland, user side. The compositor itself is enabled in
# modules/nixos/desktop/hyprland.nix.
{
  config,
  osConfig,
  username,
  ...
}:

{
  # ~/.config/hypr links to ./hypr in the repo checkout (the path `nh` uses),
  # not to the Nix store, so Lua edits apply without a rebuild.
  xdg.configFile."hypr".source =
    config.lib.file.mkOutOfStoreSymlink "${osConfig.programs.nh.flake}/home/${username}/hypr";

  # Polkit agent: password prompts for GUI apps. A systemd user service,
  # started with graphical-session.target (Hyprland starts that target).
  services.hyprpolkitagent.enable = true;
}
