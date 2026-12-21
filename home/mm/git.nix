{
  programs.git = {
    enable = true;
    settings.user = {
      name = "Maurice Matthys";
      email = "rggit.unfocused007@simplelogin.com";
    };

    # Sign commits and tags with the SSH key (see ./ssh.nix). GitHub shows them
    # as "Verified" once the same public key is added there as a Signing key
    # and the email above is verified on that account.
    signing = {
      format = "ssh";
      key = "~/.ssh/id_ed25519.pub";
      signByDefault = true;
    };
  };
}
