# Unlock the LUKS root with the TPM (AMD fTPM) instead of a passphrase.
# The TPM only releases the key if Secure Boot is on with the same keys (PCR 7)
# and no other LUKS volume was unlocked first (PCR 15 == 0).
# Enrolment is a manual step: see README.md, "Automatic disk unlock".
{
  flake.modules.nixos.tpm-unlock =
    { config, lib, ... }:

    let
      cfg = config.custom.tpmUnlock;
    in
    {
      options.custom.tpmUnlock = {
        enable = lib.mkEnableOption "unlocking the LUKS root with the TPM2 chip";

        luksDevice = lib.mkOption {
          type = lib.types.str;
          example = "luks-379abd14-d7fa-4a4e-be9c-75b1abcda329";
          description = "Name of the root volume in boot.initrd.luks.devices (see hardware-configuration.nix).";
        };
      };

      config = lib.mkIf cfg.enable {
        # A wrong luksDevice name fails evaluation with
        # "boot.initrd.luks.devices.<name>.device ... has no value defined".
        assertions = [
          {
            assertion = config.custom.secureBoot.enable;
            message = "custom.tpmUnlock needs custom.secureBoot.enable: without Secure Boot, PCR 7 protects nothing.";
          }
        ];

        # tpm2-device=auto: try the enrolled TPM2 token first; the passphrase or
        #   recovery key is still asked for if the TPM refuses.
        # tpm2-measure-pcr=yes: after unlocking, extend PCR 15 with this volume's
        #   key. A fake root volume swapped in by an attacker changes PCR 15, so the
        #   TPM won't release the real key to the system booted from it.
        boot.initrd.luks.devices.${cfg.luksDevice}.crypttabExtraOpts = [
          "tpm2-device=auto"
          "tpm2-measure-pcr=yes"
        ];

        # No root shell in the initrd if boot fails (this is also the default).
        boot.initrd.systemd.emergencyAccess = false;

        # No editing of boot entries from the boot menu (lanzaboote uses this too).
        boot.loader.systemd-boot.editor = false;

        # Userspace TPM access (/dev/tpmrm0, tpm2-tools) for checks like
        # `systemd-analyze pcrs`.
        security.tpm2.enable = true;
      };
    };
}
