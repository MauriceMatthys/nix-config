{ lib, ... }:

{
  xdg.mimeApps = {
    enable = true;
    defaultApplications = lib.genAttrs [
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
  };
}
