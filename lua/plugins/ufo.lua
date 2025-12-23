if vim.g.vscode then
    return
end
local status, ufo = pcall(require, "ufo")
if not status then
    vim.notify("not found ufo")
    return
end

ufo.setup({
    provider_selector = function(bufnr, filetype, buftype)
        return {"treesitter", "indent"}
    end,
})
