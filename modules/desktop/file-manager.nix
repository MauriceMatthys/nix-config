{
  flake.modules.nixos.file-manager =
    { pkgs, ... }:

    {
      services.udisks2.enable = true; # automounting
      services.devmon.enable = true;
      services.gvfs.enable = true;
      services.tumbler.enable = true; # thumbnails

      environment.systemPackages = with pkgs; [
        yazi
        kdePackages.filelight
      ];
    };
}
