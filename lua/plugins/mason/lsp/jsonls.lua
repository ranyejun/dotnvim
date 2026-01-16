vim.lsp.config("jsonls", {
	settings = {
		cmd = { "vscode-json-language-server" },
		filetypes = { "json", "jsonc" },
	},
})

vim.lsp.enable("jsonls")
