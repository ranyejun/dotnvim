if vim.g.vscode then
    return
end
local status, trouble = pcall(require, "trouble")
if not status then
    vim.notify("not found trouble")
    return
end

local opts = {noremap = true, silent = true}
local mapkey = vim.api.nvim_buf_set_keymap
trouble.setup({
    on_attach = function(bufnr)
        keymap(bufnr, "n", "q", ":q!<cr>", opts)
    end
})
