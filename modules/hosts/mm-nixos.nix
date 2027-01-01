{ inputs, ... }:

let
  system = "x86_64-linux";
  username = "mm";

  # Packages from the stable channel, available to modules as `pkgs-stable`.
  pkgs-stable = import inputs.nixpkgs-stable {
    inherit system;
    config.allowUnfree = true;
  };
in
{
  # The name must match networking.hostName so `nh os switch` and
  # `nixos-rebuild switch --flake .` pick it up automatically.
  flake.nixosConfigurations.mm-nixos = inputs.nixpkgs.lib.nixosSystem {
    specialArgs = { inherit inputs username pkgs-stable; };
    modules = [ ../../hosts/mm-nixos ];
  };
}
