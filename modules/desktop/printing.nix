{
  flake.modules.nixos.printing =
    { pkgs, ... }:

    {
      services.printing = {
        enable = true;
        drivers = [ pkgs.epson-escpr ];
      };

      # Network printer discovery
      services.avahi = {
        enable = true;
        nssmdns4 = true;
        openFirewall = true;
      };
    };
}
