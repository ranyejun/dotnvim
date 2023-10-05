local status, color = pcall(vim.cmd.colorscheme, "darkplus")
if not status then
    vim.notify("not found theme")
end
