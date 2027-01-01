# Developer conveniences that a server doesn't need: commit signing, delta, direnv.
{ config, ... }:

{
  flake.modules.nixos.dev =
    { username, ... }:
    {
      home-manager.users.${username}.imports = [ config.flake.modules.homeManager.dev ];
    };

  flake.modules.homeManager.dev =
    {
      # Sign commits and tags with the SSH key (see modules/base/ssh.nix). GitHub shows them
      # as "Verified" once the same public key is added there as a Signing key
      # and the email above is verified on that account.
      programs.git.signing = {
        format = "ssh";
        key = "~/.ssh/id_ed25519.pub";
        signByDefault = true;
      };

      programs.delta = {
        enable = true;
        # Sets core.pager and interactive.diffFilter.
        enableGitIntegration = true;
        options = {
          navigate = true; # n / N jump between files in the diff
          dark = true;
        };
      };

      # when you cd into a dir with a .envrc file you can specify in that file what gets loaded exactly
      # e.g.:
      # cd my-project
      # echo "use nix" > .envrc    # for shell.nix or default.nix
      # or: echo "use flake" > .envrc    # for a flake.nix dev shell
      # direnv allow
      #
      programs.direnv = {
        enable = true;
        nix-direnv.enable = true;
        enableZshIntegration = true;
      };
    };
}
