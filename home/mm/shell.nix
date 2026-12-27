{
  config,
  lib,
  pkgs,
  ...
}:

let
  # Starting point for ~/.config/starship.toml, see home.activation.starshipConfig.
  starshipTemplate = (pkgs.formats.toml { }).generate "starship-template.toml" {
    add_newline = false;
    aws.disabled = true;
    gcloud.disabled = true;
    line_break.disabled = true;
  };
  starshipConfig = "${config.xdg.configHome}/starship.toml";
in

{
  home.shellAliases = {
    ll = "ls -la";
    cat = "bat";
    man = "batman";
    bgrep = "batgrep";
    bdiff = "batdiff";
    update = "nh os switch";
  };

  programs = {
    zsh = {
      enable = true;
      autosuggestion.enable = true;
      enableCompletion = true;
      autocd = true;
      defaultKeymap = "viins";
      dotDir = "${config.xdg.configHome}/zsh";
      history = {
        ignoreAllDups = true;
        extended = true;
        expireDuplicatesFirst = true;
      };

      syntaxHighlighting = {
        enable = true;
        # main: commands/args (default). brackets: matching/unmatched brackets.
        # pattern: the `patterns` below. root: highlights the line in root shells.
        highlighters = [
          "main"
          "brackets"
          "pattern"
          "root"
        ];
        patterns."rm -rf *" = "fg=white,bold,bg=red";
      };

      initContent = ''
        # Case-insensitive completion, both lowercase and uppercase input
        zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'
      '';
    };

    # Ctrl-R: fuzzy history search. Ctrl-T: insert a file path. Alt-C: cd into
    # a subdirectory. Also enables `**<Tab>` fuzzy completion.
    fzf = {
      enable = true;
      enableZshIntegration = true;
      enableBashIntegration = true;
    };

    # zsh is the login shell (modules/nixos/core/users.nix); bash stays
    # configured for scripts and the odd manual `bash`.
    bash = {
      enable = true;
      enableCompletion = true;
    };

    # No `settings` on purpose: with settings, Home Manager makes
    # starship.toml a read-only link and Serpantinum can't add its palette
    # (Settings > Theme > App theming > Starship). The file is created from
    # starshipTemplate below instead.
    starship.enable = true;

    zoxide = {
      enable = true;
      enableBashIntegration = true;
      enableZshIntegration = true;
      options = [ "--cmd cd" ];
    };

    bat = {
      enable = true;
      extraPackages = with pkgs.bat-extras; [
        batdiff
        batman
        batgrep
        batwatch
      ];
    };
  };

  # ~/.config/starship.toml is a normal, writable file outside the repo.
  # It is copied from the template only when it doesn't exist, on this machine
  # or a fresh install, and never overwritten afterwards. So:
  # - prompt changes: edit ~/.config/starship.toml directly
  # - start over from the template: delete the file and switch again
  # The old read-only link from Home Manager is removed first. Runs after
  # linkGeneration, which is where Home Manager cleans up links it no longer
  # manages.
  home.activation.starshipConfig = lib.hm.dag.entryAfter [ "linkGeneration" ] ''
    if [ -L ${lib.escapeShellArg starshipConfig} ]; then
      run rm -f ${lib.escapeShellArg starshipConfig}
    fi
    if [ ! -e ${lib.escapeShellArg starshipConfig} ]; then
      run mkdir -p ${lib.escapeShellArg config.xdg.configHome}
      run install -m 0644 ${starshipTemplate} ${lib.escapeShellArg starshipConfig}
    fi
  '';
}
