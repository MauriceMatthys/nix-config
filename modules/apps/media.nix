# Audio, video and graphics.
{ config, ... }:

{
  flake.modules.nixos.media.imports = [
    config.flake.modules.nixos.flatpak

    {
      services.flatpak.packages = [
        # mpv-based; direct-plays AC3/DTS that browsers can't
        "org.jellyfin.JellyfinDesktop"
      ];
    }

    (
      { pkgs, ... }:
      {
        environment.systemPackages = with pkgs; [
          obs-studio
          audacity
          krita
          parabolic
        ];
      }
    )

    (
      { pkgs, username, ... }:
      {
        home-manager.users.${username}.programs.mpv = {
          enable = true;
          scripts = with pkgs.mpvScripts; [
            mpris
            mpv-cheatsheet-ng
            mpv-webm
            thumbfast
            cutter
            quack
            modernz
            # uosc use either modernz or uosc
          ];
          config = {
            keep-open = "yes"; # pause on the last frame
            save-position-on-quit = true;
            hwdec = "auto-safe"; # decode on the GPU when it's safe to
            osc = "no"; # uosc replaces the built-in controls
            #osd-bar = "no"; comment out when using modernz
          };
        };
      }
    )
  ];
}
