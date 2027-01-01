{
  flake.modules.nixos.fonts =
    { pkgs, ... }:

    {
      fonts.packages = with pkgs; [
        nerd-fonts.fira-code
        nerd-fonts.mononoki
        nerd-fonts.caskaydia-cove # Cascadia Code
        nerd-fonts.symbols-only # "Symbols Nerd Font Mono": icons in Doom Emacs
        symbola # Emacs' fallback for characters no other font has (unfree)

        # Same metrics as Microsoft's fonts, so Office documents keep their layout
        liberation_ttf # Arial, Times New Roman, Courier New
        carlito # Calibri
        caladea # Cambria
      ];
    };
}
