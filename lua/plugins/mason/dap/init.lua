local status, dap = pcall(require, "mason-nvim-dap")
if not status then
	vim.notify("not found mason-nvim-dap")
	return
end

local status, servers = pcall(require, "plugins.mason.dap.servers")
if not status then
	vim.notify("not found dap servers")
	return
end

dap.setup({
	ensure_installed = servers,
})

-- require("plugins.mason.dap.handler")
require("plugins.mason.dap.gdb")
