# Command-line tools available system-wide.
{ pkgs, ... }:

{
  environment.variables.EDITOR = "vim";

  environment = {
    systemPackages = with pkgs; [
      # essentials
      git
      delta
      vim
      neovim
      wget
      curl
      file
      fzf
      tldr
      fastfetch
      powershell

      # archives
      gnutar
      unzip
      unar
      p7zip
      zstd

      # GNU utils rust replacements
      eza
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
      sendme # p2p file sharing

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
