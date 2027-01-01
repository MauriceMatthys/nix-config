# Hyprland, user side. The compositor itself is enabled in
# above.
{ config, ... }:

{
  flake.modules.nixos.hyprland.imports = [
    (
      { username, ... }:
      {
        home-manager.users.${username}.imports = [ config.flake.modules.homeManager.hyprland ];
      }
    )
    (
      { pkgs, ... }:

      {
        programs.hyprland = {
          enable = true;
          xwayland.enable = true;
        };

        xdg.portal = {
          enable = true;
          # xdg.portal.wlr is not needed: hyprland provides its own portal.
          extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
        };

        # Hyprland's config is Lua, in ./hypr (linked to ~/.config/hypr).
        # Hardware cursors: if the cursor disappears, add
        # `cursor = { no_hardware_cursors = true }` to hl.config in
        # ./hypr/config/settings.lua (WLR_NO_HARDWARE_CURSORS is ignored).

        # Hint electron apps to use wayland and set session type
        environment.sessionVariables = {
          NIXOS_OZONE_WL = "1";
          XDG_SESSION_TYPE = "wayland";
        };

        # The bar, launcher, notifications, lock screen, wallpaper, night light,
        # clipboard history, power menu and idle locking come from Serpantinum (../serpantinum).
        # The polkit agent is in the Home Manager part below. Only the extras are here.
        environment.systemPackages = with pkgs; [
          hyprpicker # colour picker
          playerctl # media keys in ./hypr/config/keybinds.lua
          socat # for sending workspaces to other monitors
          wl-clipboard # wl-copy / wl-paste on the command line
          satty # screenshot editor (`serpantinum screenshot --edit`)
        ];
      }
    )
  ];

  flake.modules.homeManager.hyprland =
    {
      config,
      osConfig,
      ...
    }:

    {
      # ~/.config/hypr links to ./hypr in the repo checkout (the path `nh` uses),
      # not to the Nix store, so Lua edits apply without a rebuild.
      xdg.configFile."hypr".source =
        config.lib.file.mkOutOfStoreSymlink "${osConfig.programs.nh.flake}/modules/desktop/hyprland/hypr";

      # Polkit agent: password prompts for GUI apps. A systemd user service,
      # started with graphical-session.target (Hyprland starts that target).
      services.hyprpolkitagent.enable = true;
    };
}
