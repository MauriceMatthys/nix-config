{
  flake.modules.nixos.flatpak =
    { inputs, ... }:

    {
      imports = [ inputs.nix-flatpak.nixosModules.nix-flatpak ];

      services.flatpak = {
        enable = true;

        # Apps are listed by the feature they belong to, e.g.
        # modules/apps/browsers.nix. nix-flatpak adds the Flathub remote.

        update.auto = {
          enable = true;
          onCalendar = "daily";
        };
      };
    };
}
