# RTX 2080 (Turing).
{ config, ... }:

{
  services.xserver.videoDrivers = [ "nvidia" ];

  hardware = {
    graphics = {
      enable = true;
      enable32Bit = true;
    };

    # Nvidia GPUs inside docker containers (`--device nvidia.com/gpu=all`)
    nvidia-container-toolkit.enable = true;

    nvidia = {
      # Required by Wayland compositors. Also sets nvidia-drm modeset=1 and
      # fbdev=1, so no kernel parameters are needed.
      modesetting.enable = true;

      # Experimental; can break suspend. Enable if you see corruption after
      # waking from sleep (saves all VRAM to /tmp/).
      powerManagement.enable = false;
      powerManagement.finegrained = false;

      # Nvidia's open kernel module; recommended for Turing and newer.
      open = true;

      nvidiaSettings = true;

      # Other options: .production, .beta, .latest
      package = config.boot.kernelPackages.nvidiaPackages.stable;
    };
  };
}
