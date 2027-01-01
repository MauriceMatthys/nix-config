# Login screen: the shared option. See sddm.nix and greetd.nix.
{
  flake.modules.nixos.greeter =
    { lib, ... }:

    {
      # Which login screen is used. Both start Hyprland and unlock GNOME Keyring.
      # - "sddm": graphical, with Serpantinum's Material You theme (./sddm.nix)
      # - "tuigreet": text login on greetd (./greetd.nix)
      options.custom.greeter = lib.mkOption {
        type = lib.types.enum [
          "sddm"
          "tuigreet"
        ];
        default = "sddm";
        description = "Login screen to use.";
      };
    };
}
