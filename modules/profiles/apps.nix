# Applications and developer tools for a machine someone sits at.
{ config, ... }:

{
  flake.modules.nixos.apps.imports = with config.flake.modules.nixos; [
    browsers
    emacs
    kitty
    swayimg
    libreoffice
    communication
    media
    office
    utilities
    kdeconnect
    cli-workstation
    dev
  ];
}
