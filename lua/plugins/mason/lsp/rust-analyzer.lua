vim.lsp.config("rust_analyzer", {
	settings = {
		cmd = { "rust-analyzer" },
		filetypes = { "rust" },
		root_markers = { "Cargo.toml" },
		["rust-analyzer"] = {
			diagnostic = {
				enable = false,
			},
		},
	},
})

vim.lsp.enable("rust_analyzer")
