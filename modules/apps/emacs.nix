# Emacs daemon plus the external tools and language toolchains Doom Emacs uses.
# Doom Emacs, user side. Emacs itself, the daemon and Doom's external tools
# are in above. Doom is cloned by hand into
# ~/.config/emacs, and the private config lives in ~/.config/doom.
{ config, ... }:

{
  flake.modules.nixos.emacs.imports = [
    (
      { username, ... }:
      {
        home-manager.users.${username}.imports = [ config.flake.modules.homeManager.emacs ];
      }
    )
    (
      { pkgs, ... }:

      {
        services.emacs = {
          enable = true;
          package = pkgs.emacs-pgtk;
        };

        environment = {
          systemPackages = with pkgs; [
            ripgrep # built with PCRE2 by default
            coreutils
            fd
            zstd
            clang
            cmake
            gnumake
            libtool
            dockerfmt # Dockerfile formatter for Doom's :tools docker (successor of dockfmt)
            # grip # deprecated
            pandoc
            editorconfig-core-c
            graphviz
            texliveFull

            # shell
            shfmt
            shellcheck
            bash-language-server
            gdb
            powershell
            powershell-editor-services

            # python
            (python3.withPackages (
              ps: with ps; [
                debugpy
                pytest
              ]
            ))
            ty # lsp
            pipenv
            ruff
            uv

            # rust
            rustc
            rust-analyzer
            cargo
            rustfmt
            clippy
            lldb

            # web
            nodejs
            stylelint
            prettier
            biome
            emmet-ls
            vscode-langservers-extracted
            typescript-language-server

            # nix
            nixfmt
            nixd
            statix
            deadnix

            # config
            yaml-language-server
            dockerfile-language-server
            marksman
            taplo
            lua-language-server
            lua
            stylua
          ];
        };
      }
    )
  ];

  flake.modules.homeManager.emacs =
    { config, ... }:

    {
      # `doom sync`, `doom doctor`, ... without the full path. Picked up by new
      # login shells (log out and back in once).
      home.sessionPath = [ "${config.xdg.configHome}/emacs/bin" ];
    };
}
