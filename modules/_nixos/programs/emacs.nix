# Emacs daemon plus the external tools and language toolchains Doom Emacs uses.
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
