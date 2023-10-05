local status, cmp_lsp = pcall(require, "cmp_nvim_lsp")
if not status then
	vim.notify("not found cmp_nvim_lsp")
	return
end
local status, lspconfig = pcall(require, "lspconfig")
if not status then
	vim.notify("not found lspconfig")
	return
end
local status, servers = pcall(require, "plugins.mason.lsp.servers")
if not status then
	vim.notify("not found lsp servers")
	return
end

local on_attach = function(client, bufnr)
	local function buf_set_keymap(...)
		vim.api.nvim_buf_set_keymap(bufnr, ...)
	end

	local function buf_set_option(...)
		vim.api.nvim_buf_set_option(bufnr, ...)
	end

	buf_set_option("omnifunc", "v:lua.vim.lsp.omnifunc")

	-- local opts = { noremap = true, silent = true }
	-- buf_set_keymap("n", "gd", ":lua vim.lsp.buf.definition()<CR>", opts)
	-- buf_set_keymap("n", "gD", ":lua vim.lsp.buf.declaration()<CR>", opts)
	-- buf_set_keymap("n", "gl", ":lua vim.lsp.buf.hover()<CR>", opts)
	-- buf_set_keymap("n", "gI", ":lua vim.lsp.buf.implementation()<CR>", opts)
	-- buf_set_keymap("n", "gr", ":lua vim.lsp.buf.references()<CR>", opts)
	-- buf_set_keymap("n", "gv", ":lua vim.diagnostic.open_float()<CR>", opts)
	-- buf_set_keymap("n", "[d", ":lua vim.diagnostic.goto_prev()<CR>", opts)
	-- buf_set_keymap("n", "]d", ":lua vim.diagnostic.goto_next()<CR>", opts)
	-- buf_set_keymap("n", "gq", ":lua vim.diagnostic.setloclist()<CR>", opts)
	-- buf_set_keymap("n", "gk", ":lua vim.lsp.buf.signature_help()<cr>", opts)
end

local border = {
      { "╭", "FloatBorder" },
      { "─", "FloatBorder" },
      { "╮", "FloatBorder" },
      { "│", "FloatBorder" },
      { "╯", "FloatBorder" },
      { "─", "FloatBorder" },
      { "╰", "FloatBorder" },
      { "│", "FloatBorder" },
}

-- LSP settings (for overriding per client)
local handlers =  {
  ["textDocument/hover"] =  vim.lsp.with(vim.lsp.handlers.hover, {border = border}),
  ["textDocument/signatureHelp"] =  vim.lsp.with(vim.lsp.handlers.signature_help, {border = border }),
}
local capabilities = cmp_lsp.default_capabilities()
for _, server in pairs(servers) do
	lspconfig[server].setup({
        handlers = handlers,
        autostart = true,
        border = border,
		on_attach = on_attach,
		capabilities = capabilities,
	})
end
