# Command-line tools for machines someone sits at.
{
  flake.modules.nixos.cli-workstation =
    { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
        neovim
        tldr
        fastfetch
        fetch

        # GNU utils rust replacements
        procs
        bottom
        btop

        # networking
        nmap
        speedtest-cli
        croc # p2p file sharing

        # media
        yt-dlp
        ffmpeg
        imagemagick

        # android: adb/fastboot. systemd grants device access, no udev rules or
        # group needed.
        android-tools

        # security
        gnupg

        # backup / cloud storage
        restic
        rclone
      ];
    };
}
