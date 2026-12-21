{ inputs, ... }:

{
  imports = [ inputs.nix-flatpak.nixosModules.nix-flatpak ];

  services.flatpak = {
    enable = true;

    # Installed from Flathub (nix-flatpak adds the Flathub remote by default).
    packages = [
      "app.zen_browser.zen" # Zen Browser
    ];

    # Update installed flatpaks weekly in the background.
    update.auto = {
      enable = true;
      onCalendar = "weekly";
    };
  };
}
