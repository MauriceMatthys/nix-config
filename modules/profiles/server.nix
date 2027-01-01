# Headless machines: add together with base.
{ config, ... }:

{
  flake.modules.nixos.server.imports = with config.flake.modules.nixos; [
    openssh-server
  ];
}
