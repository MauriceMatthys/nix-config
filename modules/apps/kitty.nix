# Kitty with Serpantinum's default settings (config/kitty/kitty.conf in
# https://github.com/ilyamiro/serpantinum), written as Nix options.
{ config, ... }:

{
  flake.modules.nixos.kitty =
    { username, ... }:
    {
      home-manager.users.${username}.imports = [ config.flake.modules.homeManager.kitty ];
    };

  flake.modules.homeManager.kitty =
    { pkgs, ... }:

    {
      programs.kitty = {
        enable = true;

        font = {
          name = "JetBrains Mono";
          size = 16;
          package = pkgs.jetbrains-mono;
        };

        settings = {
          cursor_trail = 1;
          background_opacity = "1.0";
          confirm_os_window_close = 0;
          scrollback_lines = 2000;
          wheel_scroll_min_lines = 1;
          enable_audio_bell = false;
          hide_window_decorations = true;
          window_padding_width = 4;
        };

        # Colors from Serpantinum (Settings > Theme > App theming > Kitty).
        # kitty.conf is a read-only Nix file, so Serpantinum can't add this line
        # itself. It writes ~/.config/kitty/themes/serpantinum.conf (a normal,
        # writable file) and reloads kitty when the colors change; this include
        # picks that up. The markers are the ones Serpantinum uses itself, so it
        # can recognise the line as already present.
        extraConfig = ''
          # >>> serpantinum theme >>>
          include themes/serpantinum.conf
          # <<< serpantinum theme <<<
        '';
      };
    };
}
