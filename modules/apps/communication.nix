# Chat and mail.
{
  flake.modules.nixos.communication =
    { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
        vesktop
        telegram-desktop
        simplex-chat-desktop
        protonmail-desktop
      ];

      networking.firewall.allowedTCPPorts = [
        36517 # SimpleX
      ];
    };
}
