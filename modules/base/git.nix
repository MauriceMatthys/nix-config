{ config, ... }:

{
  flake.modules.nixos.git =
    { username, ... }:
    {
      home-manager.users.${username}.imports = [ config.flake.modules.homeManager.git ];
    };

  flake.modules.homeManager.git =
    {
      programs.git = {
        enable = true;
        settings = {
          user = {
            name = "Maurice Matthys";
            email = "git.unfocused007@simplelogin.com";
          };
          merge.conflictStyle = "zdiff3";
        };
      };
    };
}
