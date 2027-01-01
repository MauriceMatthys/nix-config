{
  flake.modules.nixos.boot-secureboot =
    {
      config,
      pkgs,
      lib,
      inputs,
      ...
    }:

    let
      cfg = config.custom.secureBoot;
    in
    {
      imports = [ inputs.lanzaboote.nixosModules.lanzaboote ];

      options.custom.secureBoot.enable = lib.mkEnableOption ''
        Secure Boot through lanzaboote. Keys must exist in
        `boot.lanzaboote.pkiBundle` before this is turned on (`sudo sbctl create-keys`).
        When off, plain systemd-boot is used'';

      config = {
        boot = {
          loader = {
            # Lanzaboote replaces systemd-boot, so systemd-boot is only on without it.
            systemd-boot.enable = !cfg.enable;
            # Boot menu entries to keep; also used by lanzaboote. Keeps the ESP from
            # filling up (signed images include the initrd and are large).
            systemd-boot.configurationLimit = 25;
            efi.canTouchEfiVariables = true;
          };

          lanzaboote = {
            inherit (cfg) enable;
            # Default key location of current sbctl.
            pkiBundle = "/var/lib/sbctl";
          };

          kernelPackages = pkgs.linuxPackages_latest;
          # NTFS read/write: the kernel's ntfs3 driver is always available, and this
          # adds ntfs-3g (FUSE driver plus ntfsfix and other tools). udisks2 in
          # modules/desktop/file-manager.nix mounts NTFS drives from the file manager.
          supportedFilesystems = [ "ntfs" ];

          # Num lock on before the LUKS passphrase prompt (systemd stage 1).
          initrd.systemd.services.numlock = {
            description = "Enable num lock on the virtual consoles";
            wantedBy = [ "initrd.target" ];
            before = [ "cryptsetup-pre.target" ];
            unitConfig.DefaultDependencies = false;
            serviceConfig.Type = "oneshot";
            script = ''
              for tty in /dev/tty[1-6]; do
                ${pkgs.kbd}/bin/setleds -D +num < "$tty"
              done
            '';
          };
          initrd.systemd.storePaths = [ "${pkgs.kbd}/bin/setleds" ];
        };

        environment.systemPackages = with pkgs; [
          sbctl # Create/enroll Secure Boot keys and check status.
          efitools # Inspect and modify EFI variables.
        ];
      };
    };
}
