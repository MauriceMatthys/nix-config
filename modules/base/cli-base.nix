# Command-line tools every host gets.
{
  flake.modules.nixos.cli-base =
    { pkgs, ... }:
    {
      environment.variables.EDITOR = "vim";

      environment.systemPackages = with pkgs; [
        # essentials
        git
        vim
        wget
        curl
        file
        fzf
        fd

        # archives
        gnutar
        unzip
        unar
        p7zip
        zstd
        ouch-rar

        # system resource monitoring
        htop

        # networking
        dnsutils

        # cloud storage
        rclone
      ];
    };
}
