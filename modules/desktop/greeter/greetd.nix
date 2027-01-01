# Text login screen (used when custom.greeter = "tuigreet"). No auto-login:
# the disk unlocks with the TPM, so the user password is what protects the
# session.
{
  flake.modules.nixos.greeter =
    {
      config,
      lib,
      pkgs,
      ...
    }:

    {
      config = lib.mkIf (config.custom.greeter == "tuigreet") {
        services.greetd = {
          enable = true;
          useTextGreeter = true;
          settings.default_session.command =
            "${pkgs.tuigreet}/bin/tuigreet --time --remember --asterisks --cmd start-hyprland";
        };

        # Unlock the GNOME keyring with the login password.
        security.pam.services.greetd.enableGnomeKeyring = true;
      };
    };
}
