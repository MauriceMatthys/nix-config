{
  flake.modules.nixos.flatpak =
    { inputs, ... }:

    {
      imports = [ inputs.nix-flatpak.nixosModules.nix-flatpak ];

      services.flatpak = {
        enable = true;

        # Installed from Flathub (nix-flatpak adds the Flathub remote by default).
        packages = [
          "app.zen_browser.zen" # Zen Browser
          "org.jellyfin.JellyfinDesktop" # Jellyfin Desktop (mpv-based; direct-plays AC3/DTS that browsers can't)
        ];

        update.auto = {
          enable = true;
          onCalendar = "daily";
        };
      };
    };
}
