{ config, ... }:

{
  flake.modules.nixos.shell =
    { username, ... }:
    {
      home-manager.users.${username}.imports = [ config.flake.modules.homeManager.shell ];
    };

  flake.modules.homeManager.shell =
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
        cat = "bat";
        man = "batman";
        bgrep = "batgrep";
        bdiff = "batdiff";
        update = "nh os switch";
        tt = "gio trash";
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
          # Order 600: after compinit, before autosuggestions and syntax highlighting
          initContent = lib.mkOrder 600 ''
            source ${pkgs.zsh-fzf-tab}/share/fzf-tab/fzf-tab.plugin.zsh

            # Disable zsh's own completion menu so fzf-tab takes over
            zstyle ':completion:*' menu no

            zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'
            zstyle ':completion:*' list-colors "''${(s.:.)LS_COLORS}"

            # Preview directories with eza and files with bat
            zstyle ':fzf-tab:complete:*:*' fzf-preview \
              'if [[ -d $realpath ]]; then
                 eza --tree --color=always $realpath | head -200
               elif [[ -f $realpath ]]; then
                 bat -n --color=always --line-range :500 $realpath
               fi'

            # Keep the fzf-tab window at least 20 lines tall
            zstyle ':fzf-tab:*' fzf-min-height 20

            # Press Esc twice to put sudo in front of the command
            source ${pkgs.oh-my-zsh}/share/oh-my-zsh/plugins/sudo/sudo.plugin.zsh
          '';
        };

        # Creates the ls, ll, la, lt and lla aliases
        eza = {
          enable = true;
          colors = "auto";
        };

        # Ctrl-R: fuzzy history search. Ctrl-T: insert a file path. Alt-C: cd into
        # a subdirectory. Also enables `**<Tab>` fuzzy completion.
        fzf = {
          enable = true;
          enableZshIntegration = true;
          enableBashIntegration = true;
        };

        # zsh is the login shell (./users.nix); bash stays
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
    };
}
