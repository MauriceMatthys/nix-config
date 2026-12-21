# LibreOffice settings. The package itself is installed system-wide in
# modules/nixos/programs/applications.nix (next to the spellcheck dictionaries).
#
# Home Manager rewrites ~/.config/libreoffice/4/user/registrymodifications.xcu on
# every rebuild, so changes made in Tools > Options are reset; set them here.
# Option names: Tools > Options > LibreOffice > Advanced > Open Expert Configuration.
let
  factory = doc: "/org.openoffice.Setup/Office/Factories/org.openoffice.Setup:Factory['${doc}']";
in
{
  programs.libreoffice = {
    enable = true;
    package = null; # installed by the NixOS config
    settings = {
      # Save as Office formats by default instead of ODF
      ${factory "com.sun.star.text.TextDocument"}.ooSetupFactoryDefaultFilter = "MS Word 2007 XML";
      ${factory "com.sun.star.sheet.SpreadsheetDocument"}.ooSetupFactoryDefaultFilter =
        "Calc MS Excel 2007 XML";
      ${factory "com.sun.star.presentation.PresentationDocument"}.ooSetupFactoryDefaultFilter =
        "Impress MS PowerPoint 2007 XML";

      # Don't ask "Use Word format / Use ODF format?" on every save
      "/org.openoffice.Office.Common/Save/Document".WarnAlienFormat = false;
    };
  };
}
