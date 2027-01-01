{
  flake.modules.nixos.hex-smb =
    { lib, pkgs, ... }:
    {
      environment.systemPackages = [ pkgs.cifs-utils ];

      fileSystems =
        lib.genAttrs'
          [
            "Anime"
            "Applications"
            "Downloads"
            "Drop"
            "Maurice"
            "Media"
            "Movies"
            "Music"
            "Photos"
            "Shows"
            "Videos"
          ]
          (
            share:
            lib.nameValuePair "/mnt/hex/${share}" {
              device = "//hex.local/${share}";
              fsType = "cifs";
              options = [
                "credentials=/etc/nixos/smb-credentials"
                "uid=1000"
                "gid=100"
                "x-systemd.automount"
                "noauto"
                "x-systemd.idle-timeout=600"
                "x-systemd.mount-timeout=10"
                "_netdev"
              ];
            }
          );
    };
}
