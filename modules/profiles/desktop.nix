# A graphical session.
{ config, ... }:

{
  flake.modules.nixos.desktop.imports = with config.flake.modules.nixos; [
    hyprland
    serpantinum
    greeter
    audio
    printing
    fonts
    theming
    file-manager
    flatpak
    kanata
  ];
}
