{
  flake.modules.nixos.nix =
    { pkgs, username, ... }:

    {
      nixpkgs.config.allowUnfree = true;

      nix.settings = {
        experimental-features = [
          "nix-command"
          "flakes"
        ];
      };

      # Also sets NH_FLAKE, so `nh os switch` needs no path.
      programs.nh = {
        enable = true;
        clean.enable = true;
        clean.extraArgs = "--keep-since 14d --keep 3";
        flake = "/home/${username}/.dotfiles/nix-config";
      };

      environment = {
        systemPackages = with pkgs; [
          nix-output-monitor
          nvd
        ];
      };
    };
}
