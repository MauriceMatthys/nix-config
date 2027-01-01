# SSH server, for machines that are logged into remotely (the server profile).
# Password logins are off, so the host must allow a key, e.g.
#   users.users.mm.openssh.authorizedKeys.keys = [ "ssh-ed25519 AAAA... desktop" ];
# The client side is in modules/base/ssh.nix.
{
  flake.modules.nixos.openssh-server = {
    services.openssh = {
      enable = true;
      openFirewall = true;
      settings = {
        PermitRootLogin = "no";
        PasswordAuthentication = false;
        KbdInteractiveAuthentication = false;
      };
    };
  };
}
