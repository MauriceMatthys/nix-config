# Other desktop applications.
{
  flake.modules.nixos.utilities =
    { pkgs, pkgs-stable, ... }:
    {
      # openFirewall opens LocalSend's port (53317 TCP/UDP) for discovery and transfers.
      programs.localsend = {
        enable = true;
        openFirewall = true;
      };
      programs.openlogi.enable = true;

      environment.systemPackages = with pkgs; [
        # vpn
        pkgs-stable.proton-vpn
        proton-vpn-cli

        # downloads
        varia # download manager
        qbittorrent

        # system tools
        gparted
        veracrypt
        resources
        mission-center
        parsec-bin

        # editors
        vscodium
      ];
    };
}
