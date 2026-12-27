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

    # Sign commits and tags with the SSH key (see ./ssh.nix). GitHub shows them
    # as "Verified" once the same public key is added there as a Signing key
    # and the email above is verified on that account.
    signing = {
      format = "ssh";
      key = "~/.ssh/id_ed25519.pub";
      signByDefault = true;
    };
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
}
