-- Vesktop: Always open on workspace 1
hl.window_rule({
    name = "vesktop-workspace",
    match = {
        class = "^(vesktop)$",
    },
    workspace = "1 silent",
})
