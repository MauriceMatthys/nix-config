# Doom Emacs, user side. Emacs itself, the daemon and Doom's external tools
# are in modules/nixos/programs/emacs.nix. Doom is cloned by hand into
# ~/.config/emacs, and the private config lives in ~/.config/doom.
{ config, ... }:

{
  # `doom sync`, `doom doctor`, ... without the full path. Picked up by new
  # login shells (log out and back in once).
  home.sessionPath = [ "${config.xdg.configHome}/emacs/bin" ];
}
