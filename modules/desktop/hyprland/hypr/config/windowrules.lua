-- Vesktop: Always open on workspace 1
hl.window_rule({
	name = "vesktop-workspace",
	match = {
		class = "^(vesktop)$",
	},
	workspace = "1 silent",
})

-- Picture-in-Picture: Workspace 1, floating, 854x480
hl.window_rule({
	name = "picture-in-picture",
	match = {
		title = "^(Picture-in-Picture)$",
	},
	workspace = "1 silent",
	float = true,
	size = "854 480",
})

-- Satty: Fullscreen
hl.window_rule({
	match = { class = "com.gabm.satty" },
	maximize = true,
})
