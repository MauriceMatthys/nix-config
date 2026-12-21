# Emacs daemon plus the external tools and language toolchains Doom Emacs uses.
{ pkgs, ... }:

{
  services.emacs = {
    enable = true;
    package = pkgs.emacs-pgtk;
  };

  environment.systemPackages = with pkgs; [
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

    # shell
    shfmt
    shellcheck

    # python
    (python3.withPackages (
      ps: with ps; [
        black # python formatter
        debugpy
        pyflakes
        isort
        pytest
      ]
    ))
    pipenv

    # rust
    rustc
    rust-analyzer
    cargo
    rustfmt

    # web
    nodejs
    html-tidy
    stylelint
    js-beautify
  ];
}
