# nix-config

NixOS flake for a desktop PC (Ryzen 7 2700X, RTX 2080) with Hyprland and Home Manager.

```
flake.nix
modules/flake/      flake-parts setup and formatter
modules/hosts/      one folder per machine: its settings and hardware file
modules/profiles/   base, desktop and apps: bundles of features
modules/base/       features every host gets
modules/desktop/    graphical session (with the Hyprland and Serpantinum config folders)
modules/apps/       applications
modules/hardware/   hardware and boot features
modules/services/   background services
```

## Fresh install

1. Boot the NixOS 26.11 installer and install with the graphical installer:
   - user name **mm** (the password you set there is kept),
   - **encrypt the system** (LUKS),
   - **no swap** (a 16 GB swap file is declared in `modules/hosts/mm-nixos/mm-nixos.nix`),
   - EFI partition of at least 1 GB if you partition manually.
2. Reboot into the new system and get the config:

   ```sh
   nix-shell -p git
   git clone <your repo> ~/.dotfiles/nix-config   # path used by `nh`
   cd ~/.dotfiles/nix-config
   ```

3. Use the hardware config the installer generated:

   ```sh
   cp /etc/nixos/hardware-configuration.nix modules/hosts/mm-nixos/_hardware-configuration.nix
   grep -n luks /etc/nixos/configuration.nix   # copy any lines this finds into modules/hosts/mm-nixos/mm-nixos.nix
   git add -A                                  # flakes only see files tracked by git
   ```

4. Build and switch (flakes are not enabled on the fresh system yet):

   ```sh
   export NIX_CONFIG="experimental-features = nix-command flakes"
   nix flake update                 # creates flake.lock; commit it
   sudo -E nixos-rebuild boot --flake .#mm-nixos
   reboot
   ```

   The explicit `.#mm-nixos` is needed this once because the installer named the
   machine `nixos`. After this reboot the hostname matches, so `nh os switch`
   (alias `update`) finds the config on its own.

## Desktop: Hyprland + Serpantinum

[Serpantinum](https://serpantinum.dev) is the desktop shell: bar, launcher,
notifications, lock screen, wallpaper, night light, clipboard history and the
audio equalizer. SDDM, with Serpantinum's Material You theme, logs you in and starts
Hyprland (set `custom.greeter = "tuigreet";` in `modules/hosts/mm-nixos/mm-nixos.nix` for the
text login instead). Hyprland starts
`graphical-session.target`, which starts the shell and the polkit agent as
systemd user services (`systemctl --user status serpantinum`).

Two folders are linked from the repo checkout instead of the Nix store, so they
stay writable and changes apply without a rebuild. Commit them like any other file:

- `modules/desktop/hyprland/hypr/`: Hyprland's Lua config. Keybinds are in `config/keybinds.lua`,
  monitors in `config/monitors.lua`.
- `modules/desktop/serpantinum/config/`: what the settings window (Super+H) saves.

The links point into `~/.dotfiles/nix-config` (the `nh` path), so keep the repo there.

First switch to this setup (and after a reinstall): Hyprland creates a default
`~/.config/hypr` when it has no config, and Home Manager won't replace an
existing folder with a link. Move it aside first:

```sh
mv ~/.config/hypr ~/.config/hypr.bak          # if it exists
mv ~/.config/serpantinum ~/.config/serpantinum.bak 2>/dev/null
git add -A
nh os switch                                  # also adds serpantinum to flake.lock
```

Then log out and back in. Main keys: Super+Enter terminal, Super+D launcher,
Super+H settings, Super+F Zen, Super+E Ski, Super+L lock, Super+B power menu.
The full list is in `modules/desktop/hyprland/hypr/config/keybinds.lua`.

Update the shell with `nix flake update serpantinum`, then `nh os switch`. Its
"update available" notice can't update a Nix install itself.

## Misc

### Create passwd file for hex shares

If `modules/services/hex-smb` is enabled.
``` sh
sudo install -m 600 /dev/null /etc/nixos/smb-credentials
sudoedit /etc/nixos/smb-credentials
```

## Secure Boot (after the first boot)

Lanzaboote is off until keys exist; systemd-boot is used until then.

1. `sudo sbctl create-keys` (keys go to `/var/lib/sbctl`).
2. Set `custom.secureBoot.enable = true;` in `modules/hosts/mm-nixos/mm-nixos.nix`, then `nh os switch`.
3. `sudo sbctl verify`: the `.efi` files under `/boot/EFI/Linux` and `/boot/EFI/BOOT` must be signed.
   Unsigned `bzImage` files are expected.
4. Reboot into the BIOS and put Secure Boot in **setup mode**. On MSI:
   **Settings → Advanced → Windows OS Configuration → Secure Boot**.
   - **Secure Boot** stays **Disabled** for now, but **Secure Boot Mode** must be
     **Custom** (on other boards: "Setup Mode"). Custom mode alone does not delete any keys.
   - Turn **off automatic provisioning** of the factory keys (if the option exists).
     Otherwise the firmware loads the factory keys again on the next restart.
   - Open **Key Management** and **delete the Secure Boot variables** (Delete All
     Secure Boot Variables), or at least the **Platform Key (PK)**. Setup mode only
     starts once the PK is gone.
   - **Save and exit** (F10). The board may ask "Exit without saving?" or "Reset without
     saving?" after deleting keys; answer **No**, otherwise the deletion is lost.
   - Boot NixOS and check: `sudo sbctl status` must show `Setup Mode: ✗ Enabled` and
     no `builtin-PK` under Vendor Keys.
5. `sudo sbctl enroll-keys --microsoft`. Keep `--microsoft`: the RTX 2080's firmware
   (option ROM) is signed with Microsoft's key; without it the GPU may not initialise at boot.
6. Reboot into the BIOS, turn **Secure Boot** on and set **Secure Boot Mode** back to
   **Standard**. If it asks to install/restore the factory (default) keys, answer **No**;
   that would replace the keys you just enrolled. Save and exit, then check with
   `bootctl status`.

If anything goes wrong, turn Secure Boot off in the BIOS; the system still boots.

## Automatic disk unlock (after Secure Boot works)

The TPM (AMD fTPM) releases the disk key on its own, so there is no passphrase at boot;
you log in with your user password instead. The key is only released when Secure Boot
is on with your keys (PCR 7) and no other LUKS volume was unlocked first (PCR 15 is zero).

Before you start:
- BIOS: enable **fTPM**, set a **BIOS/setup password** (otherwise anyone can change the
  Secure Boot settings), and make sure the BIOS has AGESA 1.2.0.7 or newer (fixes the
  Ryzen fTPM stutter bug).
- `bootctl status` must show `Secure Boot: enabled (user)`.

1. Find the LUKS partition and the volume name:

   ```sh
   lsblk -f                         # the crypto_LUKS partition, e.g. /dev/nvme0n1p2
   grep luks modules/hosts/mm-nixos/_hardware-configuration.nix
   ```

2. Add a recovery key and **store it off the machine** (password manager, paper). You need
   it if the fTPM is reset (BIOS update, CPU swap, "clear TPM" prompt) or Secure Boot keys change:

   ```sh
   sudo systemd-cryptenroll --recovery-key /dev/nvme0n1p2
   ```

3. In `modules/hosts/mm-nixos/mm-nixos.nix` set `custom.tpmUnlock.enable = true;` and
   `luksDevice` to the `luks-...` name from step 1. Then `nh os switch`.

4. Enroll the TPM, bound to PCR 7 and to PCR 15 being zero:

   ```sh
   sudo systemd-cryptenroll --wipe-slot=tpm2 --tpm2-device=auto \
     --tpm2-pcrs=7+15:sha256=0000000000000000000000000000000000000000000000000000000000000000 \
     /dev/nvme0n1p2
   ```

5. Reboot: the disk should unlock without a prompt. Then check that the PCR 15 protection
   is active; the value must **not** be all zeros:

   ```sh
   systemd-analyze pcrs 15
   ```

Your LUKS passphrase keeps working as a fallback. To re-enroll after a BIOS update or a
Secure Boot key change, unlock with the passphrase or recovery key and run step 4 again.
