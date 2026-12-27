# General desktop applications.
{ pkgs, ... }:

{
  # openFirewall opens LocalSend's port (53317 TCP/UDP) for discovery and transfers.
  programs = {
    localsend = {
      enable = true;
      openFirewall = true;
    };

    openlogi.enable = true;

    kdeconnect = {
      enable = true;
      openFirewall = true;
    };
  };

  environment = {
    systemPackages = with pkgs; [
      # communication
      discord
      vesktop
      telegram-desktop
      simplex-chat-desktop
      thunderbird
      protonmail-desktop

      # media
      (mpv.override {
        scripts = with mpvScripts; [
          mpris
          mpv-cheatsheet-ng
          mpv-webm
          thumbfast
          cutter
          quack
        ];
      })
      swayimg
      obs-studio
      audacity
      krita
      parabolic

      # office / documents (settings: home/mm/libreoffice.nix)
      libreoffice # GTK3 build, native Wayland; follows the "still" branch
      hunspell # spellcheck for LibreOffice
      hunspellDicts.en_US
      hunspellDicts.nl_NL
      zathura
      galculator
      proton-drive-cli

      # vpn
      proton-vpn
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
