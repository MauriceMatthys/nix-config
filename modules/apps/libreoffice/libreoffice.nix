# LibreOffice settings, kept in the repo but owned by LibreOffice. The package
# itself is installed by the same feature.
#
# ~/.config/libreoffice/4/user links to ./user in the repo checkout
# (like ~/.config/serpantinum), so Tools > Options changes are saved straight
# into the repo and come back on a new install after cloning and switching.
# The whole folder is linked, not registrymodifications.xcu: LibreOffice saves
# by writing a temporary file and renaming it over the old one, which would
# replace a link to the file with a plain file.
#
# Only registrymodifications.xcu (all settings) is committed; caches, backups,
# lock files and extensions are ignored by ./user/.gitignore.
{ config, ... }:

{
  flake.modules.nixos.libreoffice.imports = [
    (
      { username, ... }:
      {
        home-manager.users.${username}.imports = [ config.flake.modules.homeManager.libreoffice ];
      }
    )
    (
      { pkgs, ... }:
      {
        environment.systemPackages = with pkgs; [
          libreoffice # GTK3 build, native Wayland; follows the "still" branch
          hunspell # spellcheck for LibreOffice
          hunspellDicts.en_US
          hunspellDicts.nl_NL
        ];
      }
    )
  ];

  flake.modules.homeManager.libreoffice =
    {
      config,
      osConfig,
      ...
    }:

    {
      xdg.configFile."libreoffice/4/user".source =
        config.lib.file.mkOutOfStoreSymlink "${osConfig.programs.nh.flake}/modules/apps/libreoffice/user";
    };
}
