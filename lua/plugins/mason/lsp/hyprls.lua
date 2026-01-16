vim.lsp.config("hyprls", {
	settings = {
		hyprls = {
			preferIgnoreFile = false,
			ignore = { "hyprlock.conf", "hypridle.conf" },
		},
	},
})
