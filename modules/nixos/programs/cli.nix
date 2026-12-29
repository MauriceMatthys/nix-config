# Command-line tools available system-wide.
{ pkgs, ... }:

{
  environment.variables.EDITOR = "vim";

  environment = {
    systemPackages = with pkgs; [
      # essentials
      git
      vim
      neovim
      wget
      curl
      file
      fzf
      tldr
      fastfetch
      fetch

      # archives
      gnutar
      unzip
      unar
      p7zip
      zstd
      ouch-rar

      # GNU utils rust replacements
      fd
      procs
      bottom

      # system resource monitoring
      htop
      btop

      # networking
      dnsutils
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
