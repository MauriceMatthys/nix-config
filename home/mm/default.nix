{ pkgs, username, ... }:

{
  imports = [
    ./emacs.nix
    ./git.nix
    ./hyprland.nix
    ./kitty.nix
    # ./libreoffice.nix # disabled: build issues, revisit later
    ./serpantinum.nix
    ./shell.nix
    ./ssh.nix
  ];

  home.username = username;
  home.homeDirectory = "/home/${username}";

  home.packages = with pkgs; [ ani-cli ];

  # Let home-manager install and manage itself.
  programs.home-manager.enable = true;

  # Home Manager release of the first install. Leave it as is after
  # installing; don't bump it without reading the release notes.
  home.stateVersion = "26.11";
}
