if vim.g.vscode then
    return
end
local status, lspui = pcall(require, "LspUI")
if not status then
    vim.notify("not found LspUI")
    return
end
--lspui.setup({})

