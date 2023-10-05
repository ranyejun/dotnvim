local status, lspconfig = pcall(require, "mason-lspconfig")
if not status then
    vim.notify("not found mason-lspconfig")
    return
end
local status1, servers = pcall(require, "plugins.mason.lsp.servers")
if not status1 then
    vim.notify("not found lsp servers")
    return
end



lspconfig.setup({
    ensure_installed = servers
})


require("plugins.mason.lsp.handler")
