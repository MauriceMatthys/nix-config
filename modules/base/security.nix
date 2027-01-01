{
  flake.modules.nixos.security = {
    security = {
      polkit.enable = true;

      sudo.extraConfig = ''
        Defaults pwfeedback
      '';
    };

    services.gnome.gnome-keyring.enable = true;
    programs.seahorse.enable = true;
  };
}
