local status, dap = pcall(require, "dap")

if not status then
	vim.notify("not found dap")
	return
end

dap.adapters["rust-gdb"] = {
	type = "executable",
	command = "rust-gdb",
	args = { "--interpreter=dap" },
}

dap.adapters["gdb"] = {
	type = "executable",
	command = "gdb",
	args = {
		"--quiet",
		"--interpreter=dap",
	},
}

dap.configurations.rust = {
	{
		name = "Launch",
		type = "rust-gdb",
		request = "launch",
		program = function()
			local cwd = vim.fn.getcwd()
			local project_name = vim.fn.fnamemodify(cwd, ":t")
			return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/target/debug/" .. project_name, "file")
		end,
		args = {},
		cwd = "${workspaceFolder}",
		stopAtBeginningOfMainSubprogram = false,
	},
}
