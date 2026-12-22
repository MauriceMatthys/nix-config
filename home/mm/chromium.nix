# Chromium desktop entry with the Wayland backend forced. Same id as the one
# the package installs (chromium-browser.desktop), so this copy in
# ~/.local/share/applications takes its place in app launchers.
#
# Why: started from Serpantinum's launcher, Chromium got `--ozone-platform=x11`
# and ran on XWayland, which is blurry with fractional scaling (e.g. 1.25).
# From a terminal it runs on Wayland already. Delete this file once the
# launcher no longer adds that flag.
let
  exec = "chromium --ozone-platform=wayland";
in
{
  xdg.desktopEntries."chromium-browser" = {
    name = "Chromium";
    genericName = "Web Browser";
    comment = "Access the Internet";
    exec = "${exec} %U";
    icon = "chromium";
    terminal = false;
    startupNotify = true;
    categories = [
      "Network"
      "WebBrowser"
    ];
    mimeType = [
      "text/html"
      "text/xml"
      "application/xhtml+xml"
      "application/pdf"
      "x-scheme-handler/http"
      "x-scheme-handler/https"
    ];
    actions = {
      "new-window" = {
        name = "New Window";
        exec = exec;
      };
      "new-private-window" = {
        name = "New Incognito Window";
        exec = "${exec} --incognito";
      };
    };
  };
}
