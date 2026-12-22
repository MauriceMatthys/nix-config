# LibreOffice settings, kept in the repo but owned by LibreOffice. The package
# itself is installed system-wide in modules/nixos/programs/applications.nix.
#
# ~/.config/libreoffice/4/user links to ./libreoffice/user in the repo checkout
# (like ~/.config/serpantinum), so Tools > Options changes are saved straight
# into the repo and come back on a new install after cloning and switching.
# The whole folder is linked, not registrymodifications.xcu: LibreOffice saves
# by writing a temporary file and renaming it over the old one, which would
# replace a link to the file with a plain file.
#
# Only registrymodifications.xcu (all settings) is committed; caches, backups,
# lock files and extensions are ignored by ./libreoffice/user/.gitignore.
{
  config,
  osConfig,
  username,
  ...
}:

{
  xdg.configFile."libreoffice/4/user".source =
    config.lib.file.mkOutOfStoreSymlink "${osConfig.programs.nh.flake}/home/${username}/libreoffice/user";
}
