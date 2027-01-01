# Audio, video and graphics.
{
  flake.modules.nixos.media =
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
    };
}
