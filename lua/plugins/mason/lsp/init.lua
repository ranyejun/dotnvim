local servers = {
	"lua_ls",
	"rust_analyzer",
	"fish_lsp",
	"bashls",
	"pylsp",
	"vimls",
	"yamlls",
}
require("mason-lspconfig").setup({
	ensure_installed = servers,
})
require("plugins.mason.lsp.lua-ls")
require("plugins.mason.lsp.pylsp")
require("plugins.mason.lsp.rust-analyzer")
require("plugins.mason.lsp.shell")
