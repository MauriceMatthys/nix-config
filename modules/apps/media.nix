# Audio, video and graphics.
{ config, ... }:

{
  flake.modules.nixos.media.imports = [
    config.flake.modules.nixos.flatpak
    {
      services.flatpak.packages = [
        "org.jellyfin.JellyfinDesktop" # Jellyfin Desktop (mpv-based; direct-plays AC3/DTS that browsers can't)
      ];
    }
    (
      { pkgs, ... }:
      {
        environment.systemPackages = with pkgs; [
          (mpv.override {
            scripts = with mpvScripts; [
              mpris
              mpv-cheatsheet-ng
              mpv-webm
              thumbfast
              cutter
              quack
            ];
          })
          obs-studio
          audacity
          krita
          parabolic
        ];
      }
    )
  ];
}
