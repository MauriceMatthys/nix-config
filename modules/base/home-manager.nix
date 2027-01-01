{ config, ... }:

{
  flake.modules.nixos.home-manager.imports = [
    (
      { username, ... }:
      {
        home-manager.users.${username}.imports = [ config.flake.modules.homeManager.home-manager ];
      }
    )
    (
      {
        inputs,
        username,
        pkgs-stable,
        ...
      }:

      {
        imports = [ inputs.home-manager.nixosModules.home-manager ];

        home-manager = {
          useGlobalPkgs = true;
          useUserPackages = true;
          extraSpecialArgs = { inherit inputs username pkgs-stable; };
        };
      }
    )
  ];

  flake.modules.homeManager.home-manager =
    { username, ... }:

    {
      home.username = username;
      home.homeDirectory = "/home/${username}";

      # Let home-manager install and manage itself.
      programs.home-manager.enable = true;
    };
}
