# Documents (LibreOffice has its own feature in ./libreoffice).
{
  flake.modules.nixos.office =
    { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
        zathura
        galculator
        proton-drive-cli
        photocraft
        pdfcraft
        wordcraft
        deckcraft
        gridcraft
      ];
    };
}
