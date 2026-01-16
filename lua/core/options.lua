local opt = vim.opt
opt.encoding = "utf-8"
opt.fileencoding = "utf-8"
opt.fileencodings = "ucs-bom,utf-8,cp936,gb18030,big5,euc-jp,euc-kr"

opt.scrolloff = 5
opt.sidescroll = 5

opt.autochdir = false

opt.number = true
opt.relativenumber = false

-- highlight current row
opt.cursorline = true

opt.signcolumn = "yes"

if not vim.g.vscode then
	opt.colorcolumn = "80"
end

opt.tabstop = 4
opt.softtabstop = 4
opt.shiftround = true

opt.shiftwidth = 4

opt.expandtab = true

opt.autoindent = true
opt.smartindent = true

opt.ignorecase = true
opt.smartcase = true

opt.hlsearch = true
opt.incsearch = true

opt.cmdheight = 1

opt.autoread = true

opt.wrap = false
opt.whichwrap = "b,s,<,>,[,]"

opt.hidden = true

opt.mouse = "a"

opt.backup = false
opt.writebackup = false
opt.swapfile = false

opt.updatetime = 300
opt.timeoutlen = 600

opt.splitbelow = true
opt.splitright = true

opt.completeopt = "menu,menuone,noselect,noinsert"

--opt.background = "dark"

opt.termguicolors = true

vim.o.list = false
vim.o.listchars = "space:·,tab:··,eol:↴"

opt.wildmenu = true

opt.pumheight = 10

opt.showtabline = 1

opt.showmode = false

opt.foldcolumn = "1"
opt.foldlevel = 99
opt.foldlevelstart = 99
opt.foldenable = true
opt.fillchars = [[eob: ,fold: ,foldopen:,foldsep: ,foldclose:]]

vim.g.zig_fmt_autosave = false

-- diasble netrw
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- replace default diagnostic signs
-- more:https://neovim.io/doc/user/diagnostic.html#diagnostic-signs
local signs = { Error = "󰅚", Warn = "", Hint = "", Info = "" }
-- for type, icon in pairs(signs) do
-- 	local hl = "DiagnosticSign" .. type
-- 	vim.fn.sign_define(hl, { text = icon, texthl = hl, numhl = hl })
-- end
vim.diagnostic.config({
	signs = {
		text = {
			[vim.diagnostic.severity.ERROR] = signs.Error,
			[vim.diagnostic.severity.WARN] = signs.Warn,
			[vim.diagnostic.severity.INFO] = signs.Info,
			[vim.diagnostic.severity.HINT] = signs.Hint,
		},
		linehl = {
			[vim.diagnostic.severity.ERROR] = signs.Error,
			[vim.diagnostic.severity.WARN] = signs.Warn,
			[vim.diagnostic.severity.INFO] = signs.Info,
			[vim.diagnostic.severity.HINT] = signs.Hint,
		},
		numhl = {
			[vim.diagnostic.severity.ERROR] = signs.Error,
			[vim.diagnostic.severity.WARN] = signs.Warn,
			[vim.diagnostic.severity.INFO] = signs.Info,
			[vim.diagnostic.severity.HINT] = signs.Hint,
		},
	},
})

-- vim.api.nvim_create_autocmd("FileType", {
-- 	pattern = {
-- 		-- "javascript",
-- 		-- "json",
-- 		-- "css",
-- 		-- "html",
-- 		-- "xml",
-- 		-- "yaml",
-- 		-- "http",
-- 		-- "markdown",
-- 		-- "lisp",
-- 		-- "sh",
-- 	},
-- 	callback = function()
-- 		vim.opt_local.shiftwidth = 2
-- 		vim.opt_local.tabstop = 2
-- 	end,
-- })
