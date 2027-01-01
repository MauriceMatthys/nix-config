# SSH client. The private key is created by hand on each machine and never
# goes into this repo or the Nix store:
#   ssh-keygen -t ed25519 -C "mm@mm-nixos"
# then add ~/.ssh/id_ed25519.pub on GitHub twice: as an Authentication key and
# as a Signing key (commit signing is in modules/dev/dev.nix), and on Gitea
# (git.matthys.me) under Settings > SSH / GPG Keys.
# The agent that remembers the passphrase for the session comes from GNOME
# Keyring (./security.nix), unlocked at login.
{ config, ... }:

{
  flake.modules.nixos.ssh =
    { username, ... }:
    {
      home-manager.users.${username}.imports = [ config.flake.modules.homeManager.ssh ];
    };

  flake.modules.homeManager.ssh =
    {
      programs.ssh = {
        enable = true;
        # Don't add Home Manager's old built-in defaults; everything is below.
        enableDefaultConfig = false;

        # Written to ~/.ssh/config. Attribute names are Host patterns, values use
        # the OpenSSH directive names from `man ssh_config`.
        settings = {
          "*" = {
            AddKeysToAgent = "yes"; # passphrase once per session
            ForwardAgent = false;
            ServerAliveInterval = 60;
            ServerAliveCountMax = 3;
            HashKnownHosts = false;
          };

          "github.com" = {
            User = "git";
            IdentityFile = "~/.ssh/id_ed25519";
            IdentitiesOnly = true; # offer only this key
          };

          # Self-hosted Gitea. If Gitea's SSH listens on another port than 22
          # (e.g. 2222 when it runs in Docker), add `Port = 2222;` here.
          "git.matthys.me" = {
            User = "git";
            IdentityFile = "~/.ssh/id_ed25519";
            IdentitiesOnly = true;
          };
        };
      };
    };
}
