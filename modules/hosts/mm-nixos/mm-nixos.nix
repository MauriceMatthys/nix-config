# Host: desktop PC (Ryzen 7 2700X, RTX 2080).
# Only machine-specific settings live here.
{ config, inputs, ... }:

let
  system = "x86_64-linux";
  username = "mm";

  # Packages from the stable channel, available to modules as `pkgs-stable`.
  pkgs-stable = import inputs.nixpkgs-stable {
    inherit system;
    config.allowUnfree = true;
  };
in
{
  # The name must match networking.hostName so `nh os switch` and
  # `nixos-rebuild switch --flake .` pick it up automatically.
  flake.nixosConfigurations.mm-nixos = inputs.nixpkgs.lib.nixosSystem {
    specialArgs = { inherit inputs username pkgs-stable; };
    modules = [ config.flake.modules.nixos.mm-nixos ];
  };

  flake.modules.nixos.mm-nixos = {
    imports = [
      ./_hardware-configuration.nix
    ]
    ++ (with config.flake.modules.nixos; [
      base
      desktop
      apps
      boot-secureboot
      tpm-unlock
      amd-cpu
      nvidia
      openrgb
      gaming
      docker
      syncthing
      hex-smb
    ]);

    # Same machine as MM-Desktop (other OS on another partition).
    # Keep in sync with the nixosConfigurations name above.
    networking.hostName = "mm-nixos";

    # Off for the first install. After the first boot:
    #   sudo sbctl create-keys, set this to true, rebuild, then enroll the keys
    #   (see README.md, "Secure Boot").
    custom.secureBoot.enable = true;

    # Off for the first install. Turn on after Secure Boot works and the TPM key
    # is enrolled (see README.md, "Automatic disk unlock"). luksDevice is the name
    # in boot.initrd.luks.devices in _hardware-configuration.nix.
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

    # Corsair K70 RGB MK.2, remapped by modules/desktop/kanata.nix.
    # Check the path with `ls /dev/input/by-id/` if Kanata doesn't start.
    services.kanata.keyboards.internalKeyboard.devices = [
      "/dev/input/by-id/usb-Corsair_CORSAIR_K70_RGB_MK.2_Mechanical_Gaming_Keyboard_0A02A00EAF1AA00159B55357F5001BC2-event-kbd"
    ];

    # Audio outputs of this machine's devices.
    services.pipewire.wireplumber.extraConfig."51-audio-outputs" = {
      "monitor.alsa.rules" = [
        # Hide the microphone's headphone output (not the mic itself)
        {
          matches = [
            {
              "node.description" = "fifine Microphone Analog Stereo";
              "media.class" = "Audio/Sink";
            }
          ];
          actions.update-props."node.disabled" = true;
        }
        # Prefer the DAC over the onboard and HDMI outputs
        {
          matches = [
            {
              "node.description" = "Fosi Audio K5 Pro Analog Stereo";
              "media.class" = "Audio/Sink";
            }
          ];
          actions.update-props."priority.session" = 2000;
        }
      ];
    };

    home-manager.users.${username} = {
      # Home Manager release of the first install. Leave it as is after
      # installing; don't bump it without reading the release notes.
      home.stateVersion = "26.11";
    };

    # NixOS release of the first install. Leave it as is after installing;
    # read `man configuration.nix` before ever changing it.
    system.stateVersion = "26.11";
  };
}
