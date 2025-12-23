if vim.g.vscode then
    return
end
local status, fidget = pcall(require, "fidget")
if not status then
    vim.notify("not found fidget")
    return
end

fidget.setup({})
