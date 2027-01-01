{ config, ... }:

{
  flake.modules.nixos.swayimg.imports = [
    (
      { username, ... }:
      {
        home-manager.users.${username}.imports = [ config.flake.modules.homeManager.swayimg ];
      }
    )
    (
      { pkgs, lib, ... }:
      {
        environment.systemPackages = [ pkgs.swayimg ];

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
    )
  ];

  flake.modules.homeManager.swayimg =
    {
      xdg.configFile."swayimg/init.lua".text = ''
        -- Load the other images in the same folder
        swayimg.imagelist.adjacent = true

        local function prev() swayimg.viewer.open("prev") end
        local function next_image() swayimg.viewer.open("next") end

        swayimg.viewer.on_key("left", prev)
        swayimg.viewer.on_key("k", prev)
        swayimg.viewer.on_key("right", next_image)
        swayimg.viewer.on_key("j", next_image)

        -- Quote a path safely for the shell
        local function quote(s)
          return "'" .. s:gsub("'", "'\\'''") .. "'"
        end

        -- e: edit in Satty (crop, draw, text, blur), saved as a new file
        swayimg.viewer.on_key("e", function()
          local path = swayimg.viewer.get_image().path
          local out = path:gsub("%.[^./]*$", "") .. "-edited.png"
          os.execute("satty --filename " .. quote(path)
            .. " --output-filename " .. quote(out) .. " &")
        end)

        -- y: copy the image to the clipboard
        swayimg.viewer.on_key("y", function()
          os.execute("wl-copy < " .. quote(swayimg.viewer.get_image().path))
        end)

        -- Shift+Delete: move the file to the trash
        swayimg.viewer.on_key("Shift+Delete", function()
          local path = swayimg.viewer.get_image().path
          if os.execute("gio trash " .. quote(path)) then
            swayimg.imagelist.remove(path)
          end
        end)

        -- ?: show the cheat sheet
        swayimg.text.status_timeout = 10

        local shortcuts = {
          { "j / Right", "next image" },
          { "k / Left", "previous image" },
          { "[ / ]", "rotate" },
          { "m / Shift+m", "flip vertical / horizontal" },
          { "= / -", "zoom in / out" },
          { "Backspace", "reset view" },
          { "f", "fullscreen" },
          { "s", "slideshow" },
          { "e", "edit in Satty" },
          { "y", "copy image" },
          { "Delete", "remove from list" },
          { "Shift+Del", "move to trash" },
          { "Escape", "quit" },
          { "q / Escape", "quit" },
        }

        swayimg.viewer.on_key("Shift+question", function()
          local lines = {}
          for _, s in ipairs(shortcuts) do
            -- equal line lengths keep the columns aligned when centred
            table.insert(lines, string.format("%-14s %-28s", s[1], s[2]))
          end
          swayimg.text.status = table.concat(lines, "\n")
        end)

        swayimg.viewer.on_key("q", function()
          swayimg.exit()
        end)
      '';
    };
}
