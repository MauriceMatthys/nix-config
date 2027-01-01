# Every host.
{ config, ... }:

{
  flake.modules.nixos.base.imports = with config.flake.modules.nixos; [
    nix
    home-manager
    users
    locale
    networking
    security
    ssh
    openssh-server
    shell
    git
    cli-base
  ];
}
