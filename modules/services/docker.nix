{
  flake.modules.nixos.docker =
    { pkgs, ... }:

    {
      virtualisation.docker = {
        enable = true;
        enableOnBoot = true;
        # Container Device Interface, used by nvidia-container-toolkit
        daemon.settings.features.cdi = true;
      };

      # `docker` itself comes with the module.
      environment.systemPackages = [ pkgs.docker-compose ];
    };
}
