{ pkgs, lib, ... }:

{
  services.udisks2.enable = true; # automounting
  services.devmon.enable = true;
  services.gvfs.enable = true;
  services.tumbler.enable = true; # thumbnails

  environment.systemPackages = with pkgs; [
    nemo-with-extensions
    ffmpegthumbnailer # thumbnailer for nemo
    ranger
    yazi
    kdePackages.filelight
  ];

  xdg.mime.defaultApplications = lib.genAttrs [
    "image/png"
    "image/jpeg"
    "image/gif"
    "image/webp"
    "image/bmp"
    "image/tiff"
    "image/avif"
    "image/heif"
    "image/jxl"
    "image/svg+xml"
  ] (_: "swayimg.desktop");
}
