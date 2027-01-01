{
  flake.modules.nixos.gaming =
    { pkgs, ... }:

    {
      programs.steam = {
        enable = true;
        gamescopeSession.enable = true;
        remotePlay.openFirewall = true;
        localNetworkGameTransfers.openFirewall = true;
        extraCompatPackages = with pkgs; [
          proton-ge-bin
          proton-cachyos-bin
          proton-wineland-v3-bin
          proton-wineland-wow64-bin
        ];
        protontricks.enable = true;
      };

      programs.gamemode.enable = true;

      environment.systemPackages = with pkgs; [
        mangohud
        lutris
        heroic
        bottles
        prismlauncher
      ];
    };
}
