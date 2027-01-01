# SSH server: off, this PC isn't reached over SSH. Outgoing SSH (git, servers)
# doesn't need it; that's configured in ./ssh.nix.
# To turn it back on: set enable = true and allow a key, e.g.
#   users.users.mm.openssh.authorizedKeys.keys = [ "ssh-ed25519 AAAA... laptop" ];
# (password logins are off, so without a key nobody can log in).
{
  flake.modules.nixos.openssh-server =
    {
      services.openssh = {
        enable = false;
        openFirewall = true; # only opens port 22 while enable = true
        settings = {
          PermitRootLogin = "no";
          PasswordAuthentication = false;
          KbdInteractiveAuthentication = false;
        };
      };
    };
}
