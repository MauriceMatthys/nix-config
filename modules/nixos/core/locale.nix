{
  time.timeZone = "Europe/Brussels";

  i18n.defaultLocale = "nl_BE.UTF-8";

  # Keymap in X11
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };
}
