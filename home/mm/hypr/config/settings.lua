-- Look and input (Serpantinum's sample values).
hl.config({
    general = {
        border_size = 0,
        gaps_in = 4,
        gaps_out = 6,
        float_gaps = 6,
        resize_on_border = true,
        extend_border_grab_area = 30,
    },
    decoration = {
        rounding = 12,
        active_opacity = 1.0,
        inactive_opacity = 1.0,
        blur = {
            enabled = true,
            size = 8,
            passes = 2,
            new_optimizations = true,
        },
        shadow = {
            enabled = false,
        },
    },
    input = {
        kb_layout = "us",
        accel_profile = "flat", -- no mouse acceleration
    },
    misc = {
        focus_on_activate = false,
        disable_hyprland_logo = true,
        disable_splash_rendering = true,
    },
    -- NVIDIA: uncomment if the cursor disappears or flickers.
    -- cursor = { no_hardware_cursors = true },
})

hl.curve("myBezier", { type = "bezier", points = { { 0.05, 0.9 }, { 0.1, 1.05 } } })

hl.animation({ leaf = "windows", enabled = true, speed = 5, bezier = "myBezier", style = "popin 80%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 5, bezier = "myBezier", style = "popin 80%" })
hl.animation({ leaf = "layers", enabled = true, speed = 5, bezier = "myBezier", style = "fade" })
hl.animation({ leaf = "layersIn", enabled = true, speed = 5, bezier = "myBezier", style = "fade" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 5, bezier = "myBezier", style = "fade" })
hl.animation({ leaf = "fade", enabled = true, speed = 5, bezier = "myBezier" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 5, bezier = "myBezier", style = "slide" })
hl.animation({ leaf = "specialWorkspaceIn", enabled = true, speed = 5, bezier = "myBezier", style = "fade" })
hl.animation({ leaf = "specialWorkspaceOut", enabled = true, speed = 5, bezier = "myBezier", style = "fade" })
