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

  # Hyprland's config is Lua, in home/mm/hypr (linked to ~/.config/hypr).
  # Hardware cursors: if the cursor disappears, add
  # `cursor = { no_hardware_cursors = true }` to hl.config in
  # home/mm/hypr/config/settings.lua (WLR_NO_HARDWARE_CURSORS is ignored).

  # Hint electron apps to use wayland and set session type
  environment.sessionVariables = {
    NIXOS_OZONE_WL = "1";
    XDG_SESSION_TYPE = "wayland";
  };

  # The bar, launcher, notifications, lock screen, wallpaper, night light,
  # clipboard history, power menu and idle locking come from Serpantinum (./serpantinum.nix).
  # The polkit agent is in home/mm/hyprland.nix. Only the extras are here.
  environment.systemPackages = with pkgs; [
    hyprpicker # colour picker
    playerctl # media keys in home/mm/hypr/config/keybinds.lua
    socat # for sending workspaces to other monitors
    wl-clipboard # wl-copy / wl-paste on the command line
    satty # screenshot editor (`serpantinum screenshot --edit`)
  ];
}
