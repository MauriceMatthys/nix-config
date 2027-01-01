# Phone integration (the Serpantinum Phone Connect plugin uses it).
{
  flake.modules.nixos.kdeconnect =
    {
      programs.kdeconnect = {
        enable = true;
        openFirewall = true;
      };
    };
}
