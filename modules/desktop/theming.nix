# Qt theming through qt6ct, so Serpantinum can recolor Qt apps with its
# palette (Settings > Theme > App theming > Qt). Serpantinum writes the colors
# to ~/.config/qt6ct/colors/serpantinum.conf and points qt6ct.conf at them;
# those files aren't managed by Nix, so it can edit them.
# Serpantinum needs qt6ct and QT_QPA_PLATFORMTHEME=qt6ct
# (https://serpantinum.dev/configure/app-theming).
{
  flake.modules.nixos.theming =
    { lib, ... }:

    {
      qt = {
        enable = true; # also makes Qt plugins from installed packages loadable
        # Installs qt5ct and qt6ct. NixOS has no "qt6ct" value here; this one
        # sets QT_QPA_PLATFORMTHEME=qt5ct, which is overridden below.
        platformTheme = "qt5ct";
      };

      # qt6ct only loads when this is "qt6ct". Set both ways so shells
      # (environment.variables) and systemd user services (sessionVariables,
      # via PAM) see the same value. Trade-off: Qt 5 apps don't load qt5ct with
      # this value and use the default Qt look; most current apps are Qt 6.
      environment.variables.QT_QPA_PLATFORMTHEME = lib.mkForce "qt6ct";
      environment.sessionVariables.QT_QPA_PLATFORMTHEME = lib.mkForce "qt6ct";
    };
}
