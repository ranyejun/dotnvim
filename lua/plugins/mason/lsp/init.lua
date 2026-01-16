local servers = require("plugins.mason.lsp.servers")
require("mason-lspconfig").setup({
	ensure_installed = servers,
})

require("plugins.mason.lsp.lua-ls")
require("plugins.mason.lsp.pylsp")
require("plugins.mason.lsp.rust-analyzer")
require("plugins.mason.lsp.shell")
require("plugins.mason.lsp.hyprls")
require("plugins.mason.lsp.jsonls")
