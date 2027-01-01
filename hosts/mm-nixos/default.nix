# Host: desktop PC (Ryzen 7 2700X, RTX 2080).
# Only machine-specific settings live here; everything reusable is in ../../modules/_nixos.
{
  inputs,
  username,
  pkgs-stable,
  ...
}:

{
  imports = [
    ./hardware-configuration.nix
    ../../modules/_nixos
    inputs.home-manager.nixosModules.home-manager
  ];

  # Same machine as MM-Desktop (other OS on another partition).
  # Keep in sync with the nixosConfigurations name in modules/hosts/mm-nixos.nix.
  networking.hostName = "mm-nixos";

  # Off for the first install. After the first boot:
  #   sudo sbctl create-keys, set this to true, rebuild, then enroll the keys
  #   (see README.md, "Secure Boot").
  custom.secureBoot.enable = true;

  # Off for the first install. Turn on after Secure Boot works and the TPM key
  # is enrolled (see README.md, "Automatic disk unlock"). luksDevice is the name
  # in boot.initrd.luks.devices in hardware-configuration.nix.
  custom.tpmUnlock = {
    enable = false;
    luksDevice = "luks-REPLACE-WITH-UUID";
  };

  # Login screen: "sddm" (graphical, Serpantinum theme) or "tuigreet" (text).
  custom.greeter = "sddm";

  # Kept out of hardware-configuration.nix so that file can be regenerated as is.
  swapDevices = [
    {
      device = "/var/lib/swapfile";
      size = 16 * 1024;
    }
  ];

  # Corsair K70 RGB MK.2, remapped by modules/_nixos/services/kanata.nix.
  # Check the path with `ls /dev/input/by-id/` if Kanata doesn't start.
  services.kanata.keyboards.internalKeyboard.devices = [
    "/dev/input/by-id/usb-Corsair_CORSAIR_K70_RGB_MK.2_Mechanical_Gaming_Keyboard_0A02A00EAF1AA00159B55357F5001BC2-event-kbd"
  ];

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    extraSpecialArgs = { inherit inputs username pkgs-stable; };
    users.${username} = import ../../home/${username};
  };

  # NixOS release of the first install. Leave it as is after installing;
  # read `man configuration.nix` before ever changing it.
  system.stateVersion = "26.11";
}
