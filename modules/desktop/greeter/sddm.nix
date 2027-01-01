# Graphical login screen (used when custom.greeter = "sddm", the default) with
# Serpantinum's "material-you" SDDM theme. Serpantinum's NixOS module does not
# set this up; on other distros its installer does.
#
# The theme is taken straight from the Serpantinum flake source, so it follows
# `nix flake update serpantinum`. It is static: it shows the theme's own
# background, not the current wallpaper (the store is read-only).
#
# No auto-login: the disk unlocks with the TPM, so the user password is what
# protects the session.
#
# Weston (the greeter's compositor) puts the login screen on whichever output
# it finds first. List the other outputs in `custom.sddm.disabledOutputs` to
# switch them off on the login screen only, so it lands on the monitor you want.
{
  flake.modules.nixos.greeter =
    {
      config,
      lib,
      pkgs,
      inputs,
      ...
    }:

    let
      cfg = config.custom.sddm;
      xkb = config.services.xserver.xkb;
      themeName = "material-you";

      # Same weston.ini that nixpkgs generates (input and keyboard settings), plus
      # one [output] section per disabled output. Written by hand because an
      # INI generator cannot repeat the [output] section.
      westonIni = pkgs.writeText "sddm-weston.ini" (
        ''
          [libinput]
          enable-tap=${lib.boolToString config.services.libinput.mouse.tapping}
          left-handed=${lib.boolToString config.services.libinput.mouse.leftHanded}

          [keyboard]
          keymap_model=${xkb.model}
          keymap_layout=${xkb.layout}
          keymap_variant=${xkb.variant}
          keymap_options=${xkb.options}
        ''
        + lib.concatMapStrings (name: ''

          [output]
          name=${name}
          mode=off
        '') cfg.disabledOutputs
      );

      # Put the theme where SDDM looks for themes on NixOS
      # (/run/current-system/sw/share/sddm/themes/<name>).
      sddmTheme = pkgs.runCommand "serpantinum-sddm-theme" { } ''
        mkdir -p $out/share/sddm/themes
        cp -r ${inputs.serpantinum}/config/sddm/themes/${themeName} \
          $out/share/sddm/themes/${themeName}
      '';
    in
    {
      options.custom.sddm.disabledOutputs = lib.mkOption {
        type = lib.types.listOf lib.types.str;
        default = [ "HDMI-A-1" ];
        example = [ "HDMI-A-1" ];
        description = ''
          Outputs (connector names as shown by `hyprctl monitors`) to switch off
          on the SDDM login screen, so it shows on the remaining monitor.
        '';
      };

      config = lib.mkIf (config.custom.greeter == "sddm") {
        services.displayManager = {
          sddm = {
            enable = true;
            # The theme is Qt 6 QML (QtQuick.Effects), so use the Qt 6 SDDM.
            package = pkgs.kdePackages.sddm;
            # The greeter runs on Weston, so no X server is needed. If the login
            # screen stays black on the Nvidia card, set this to false and add
            # `services.xserver.enable = true;`.
            wayland = {
              enable = true;
              compositorCommand = lib.mkIf (cfg.disabledOutputs != [ ]) (
                "${lib.getExe pkgs.weston} --shell=kiosk -c ${westonIni}"
              );
            };
            theme = themeName;
            # QML modules the theme needs on top of what SDDM ships
            # (SddmComponents, QtQuick and QtQuick.Effects are already included).
            extraPackages = [ pkgs.kdePackages.qtsvg ];
          };

          # Preselect Hyprland in the session menu.
          defaultSession = "hyprland";
        };

        environment.systemPackages = [ sddmTheme ];

        # Unlock the GNOME keyring with the login password.
        security.pam.services.sddm.enableGnomeKeyring = true;
      };
    };
}
