{ inputs, ... }:

{
  # Declares flake.modules.<class>.<name>, where feature modules will live.
  imports = [ inputs.flake-parts.flakeModules.modules ];

  systems = [ "x86_64-linux" ];

  perSystem =
    { pkgs, ... }:
    {
      # `nix fmt` formats the whole repo (RFC 166 style).
      formatter = pkgs.nixfmt-tree;
    };
}
