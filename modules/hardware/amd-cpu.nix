# Ryzen 7 2700X. Microcode and kvm-amd are set in the host's _hardware-configuration.nix.
{
  flake.modules.nixos.amd-cpu =
    {
      programs.ryzen-monitor-ng.enable = true;
    };
}
