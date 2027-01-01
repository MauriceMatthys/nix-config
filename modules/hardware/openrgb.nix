{
  flake.modules.nixos.openrgb =
    { pkgs, ... }:

    {
      services.hardware.openrgb = {
        enable = true;
        motherboard = "amd";
      };

      environment.systemPackages = [ pkgs.openrgb-with-all-plugins ];
    };
}
