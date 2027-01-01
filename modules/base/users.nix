{
  flake.modules.nixos.users =
    { pkgs, username, ... }:

    {
      # Don't forget to set a password with ‘passwd’.
      users.users.${username} = {
        isNormalUser = true;
        description = "MM";
        shell = pkgs.zsh;
        extraGroups = [
          "networkmanager"
          "wheel"
        ];
      };

      # Login shell must be enabled system-wide; the user config is in home-manager.
      programs.zsh.enable = true;
      # Completions for system packages in home-manager's zsh.
      environment.pathsToLink = [ "/share/zsh" ];
    };
}
