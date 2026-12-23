{
  description = "Main Nix Flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    nixpkgs-stable.url = "github:nixos/nixpkgs/nixos-26.11";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Pinned to a release tag on purpose: bump it by hand after reading the
    # release notes (https://github.com/nix-community/lanzaboote/releases).
    lanzaboote = {
      url = "github:nix-community/lanzaboote/v1.2.0";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=latest";

    # Desktop shell (bar, launcher, notifications, lock screen).
    # Update with `nix flake update serpantinum`, then rebuild.
    serpantinum = {
      url = "github:ilyamiro/serpantinum";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    { nixpkgs, nixpkgs-stable, ... }@inputs:
    let
      system = "x86_64-linux";
      username = "mm";

      # Packages from the stable channel, available to modules as `pkgs-stable`.
      pkgs-stable = import nixpkgs-stable {
        inherit system;
        config.allowUnfree = true;
      };
    in
    {
      # The name must match networking.hostName so `nh os switch` and
      # `nixos-rebuild switch --flake .` pick it up automatically.
      nixosConfigurations.mm-nixos = nixpkgs.lib.nixosSystem {
        specialArgs = { inherit inputs username pkgs-stable; };
        modules = [ ./hosts/mm-nixos ];
      };

      # `nix fmt` formats the whole repo (RFC 166 style).
      formatter.${system} = nixpkgs.legacyPackages.${system}."nixfmt-tree";
    };
}
