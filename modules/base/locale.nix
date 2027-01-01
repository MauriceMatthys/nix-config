{
  flake.modules.nixos.locale =
    {
      time.timeZone = "Europe/Brussels";

      i18n = {
        defaultLocale = "en_US.UTF-8";
        extraLocaleSettings = {
          LC_TIME = "en_GB.UTF-8";
          LC_MONETARY = "nl_BE.UTF-8";
          LC_MEASUREMENT = "nl_BE.UTF-8";
          LC_PAPER = "nl_BE.UTF-8";
        };
      };

      # Keymap in X11
      services.xserver.xkb = {
        layout = "us";
        variant = "";
      };
    };
}
