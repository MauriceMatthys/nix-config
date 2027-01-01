{
  flake.modules.nixos.security =
    {
      security = {
        polkit = {
          enable = true;
          # Let regular users reboot / power off without a password.
          extraConfig = ''
            polkit.addRule(function(action, subject) {
              if (
                subject.isInGroup("users")
                  && (
                    action.id == "org.freedesktop.login1.reboot" ||
                    action.id == "org.freedesktop.login1.reboot-multiple-sessions" ||
                    action.id == "org.freedesktop.login1.power-off" ||
                    action.id == "org.freedesktop.login1.power-off-multiple-sessions"
                  )
                )
              {
                return polkit.Result.YES;
              }
            })
          '';
        };

        sudo.extraConfig = ''
          Defaults pwfeedback
        '';
      };

      services.gnome.gnome-keyring.enable = true;
      programs.seahorse.enable = true;
    };
}
