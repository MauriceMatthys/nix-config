{
  flake.modules.nixos.syncthing =
    { username, ... }:

    {
      services.syncthing = {
        enable = true;
        user = "${username}";
        group = "users";
        dataDir = "/home/${username}";
        openDefaultPorts = true; # 22000 TCP/UDP, 21027 UDP

        # both default to true, so disable them explicitly
        overrideDevices = false;
        overrideFolders = false;
      };
    };
}
