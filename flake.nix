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

    # Flake outputs are built from the modules in ./modules: flake-parts provides
    # the module system, import-tree imports every .nix file there except paths
    # containing "/_".
    flake-parts = {
      url = "github:hercules-ci/flake-parts";
      inputs.nixpkgs-lib.follows = "nixpkgs";
    };
    import-tree.url = "github:denful/import-tree";

    nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=latest";

    # Desktop shell (bar, launcher, notifications, lock screen).
    # Update with `nix flake update serpantinum`, then rebuild.
    serpantinum = {
      url = "github:ilyamiro/serpantinum";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs: inputs.flake-parts.lib.mkFlake { inherit inputs; } (inputs.import-tree ./modules);
}
