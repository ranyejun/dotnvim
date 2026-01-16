local opts = { noremap = true, silent = true }

-- local term_opts = { silent = true }

-- Shorten function name
local keymap = vim.api.nvim_set_keymap

-- release keymap
keymap("", "<C-E>", "<Nop>", opts)
--Remap space as leader key
keymap("", "<Space>", "<Nop>", opts)
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Modes
--   normal_mode = "n",
--   insert_mode = "i",
--   visual_mode = "v",
--   visual_block_mode = "x",
--   term_mode = "t",
--   command_mode = "c",

-- Normal --
-- Window
keymap("n", "<leader>q", ":q<CR>", opts)
keymap("n", "<leader><S-Q>", ":q!<CR>", opts)

if not vim.g.vscode then
	-- Better window navigation
	keymap("n", "<C-h>", "<C-w>h", opts)
	keymap("n", "<C-j>", "<C-w>j", opts)
	keymap("n", "<C-k>", "<C-w>k", opts)
	keymap("n", "<C-l>", "<C-w>l", opts)
end

-- Resize with arrows
keymap("n", "<C-Up>", ":resize -2<CR>", opts)
keymap("n", "<C-Down>", ":resize +2<CR>", opts)
keymap("n", "<C-Left>", ":vertical resize -2<CR>", opts)
keymap("n", "<C-Right>", ":vertical resize +2<CR>", opts)

-- Navigate buffers
keymap("n", "<S-l>", ":bnext<CR>", opts)
keymap("n", "<S-h>", ":bprevious<CR>", opts)

-- vista
--keymap("n", "<F2>", ":Vista!!<CR>", opts)

-- Move text up and down
-- keymap("n", "<A-j>", "<Esc>:m .+1<CR>==gi", opts)
-- keymap("n", "<A-k>", "<Esc>:m .-2<CR>==gi", opts)

-- Insert --
-- Visual --
-- Stay in indent mode
keymap("v", "<", "<gv", opts)
keymap("v", ">", ">gv", opts)

-- Move text up and down
-- keymap("v", "<A-j>", ":m .+1<CR>==", opts)
-- keymap("v", "<A-k>", ":m .-2<CR>==", opts)
keymap("v", "p", '"_dP', opts)

-- Visual Block --
-- Move text up and down
keymap("x", "J", ":move '>+1<CR>gv-gv", opts)
keymap("x", "K", ":move '<-2<CR>gv-gv", opts)
-- keymap("x", "<A-j>", ":move '>+1<CR>gv-gv", opts)
-- keymap("x", "<A-k>", ":move '<-2<CR>gv-gv", opts)

-- Debug
keymap("n", "<F7>", "<cmd>lua require('dap').step_into()<cr>", opts)
keymap("n", "<F8>", "<cmd>lua require('dap').step_over()<cr>", opts)
keymap("n", "<S-F8>", "<cmd>lua require('dap').step_out()<cr>", opts)
keymap("n", "<F9>", "<cmd>lua require('dap').continue()<cr>", opts)
keymap("n", "<leader><F8>", "<cmd>lua require('dap').toggle_breakpoint()<cr>", opts)

-- nvim-tree
keymap("n", "<leader>e", ":NvimTreeToggle<CR>", opts)

-- bufferline
keymap("n", "<Tab>", ":BufferLineCycleNext<cr>", opts)
-- keymap("n", "bn", ":BufferLineCycleNext<cr>", opts)
keymap("n", "<S-Tab>", ":BufferLineCyclePrev<cr>", opts)
--- keymap("n", "bp", ":BufferLineCyclePrev<cr>", opts)
keymap("n", "<leader>bc", ":Bdelete<cr>", opts)
keymap("n", "<leader>bl", ":BufferLineCloseRight<cr>", opts)
keymap("n", "<leader>bh", ":BufferLineCloseLeft<cr>", opts)
keymap("n", "<leader>bn", ":BufferLineMoveNext<cr>", opts)
keymap("n", "<leader>bp", ":BufferLineMovePrev<cr>", opts)

-- telescope
-- find buffers
keymap("n", "<leader><Space>", ":Telescope buffers<CR>", opts)
--find files
keymap("n", "<leader>ff", ":Telescope find_files<CR>", opts)
-- Global search
keymap("n", "<leader>f", ":Telescope live_grep<CR>", opts)
-- workspace_diagnostics
keymap("n", "<leader>fe", ":Telescope diagnostics<CR>", opts)
-- undo
keymap("n", "<leader>fu", ":Telescope undo<cr>", opts)
-- find projects
keymap("n", "<leader>fp", ":Telescope projects<CR>", opts)
-- open registers
keymap("n", "<leader>fr", ":Telescope registers<CR>", opts)

-- buffer
-- save
keymap("n", "<C-s>", ":w<CR>", opts)
keymap("i", "<C-s>", "<ESC>:w<CR>", opts)
-- Copy Paste
keymap("v", "<C-c>", '"+y', opts)
keymap("v", "<C-x>", '"+d', opts)
keymap("i", "<C-v>", '<ESC>"+pa', opts)

-- trouble
keymap("n", "<leader>x", ":TroubleToggle<CR>", opts)
keymap("n", "<leader>xw", ":TroubleToggle workspace_diagnostics<CR>", opts)
keymap("n", "<leader>xd", ":TroubleToggle document_diagnostics<CR>", opts)
keymap("n", "<leader>xq", ":TroubleToggle quickfix<CR>", opts)
keymap("n", "<leader>xl", ":TroubleToggle loclist<CR>", opts)
keymap("n", "<leader>xr", ":TroubleToggle lsp_references<CR>", opts)

-- aerial
keymap("n", "<F3>", ":AerialToggle<CR>", opts)

-- format
keymap("n", "<C-x><C-l>", ":Guard fmt<CR>", opts)
keymap("n", "<C-x><C-k>", "<ESC>gg=G``<CR>", opts)

-- hlsearch
keymap("n", "<leader>0", ":set nohls<CR>", opts)

-- lsp
keymap("n", "<F2>", ":LspStart<CR>", opts)
keymap("n", "<leader>ls", ":LspRestart<CR>", opts)
keymap("n", "<leader>la", "<cmd>lua vim.lsp.buf.code_action()<CR>", opts)
keymap("n", "<leader>lr", "<cmd>lua vim.lsp.buf.rename()<CR>", opts)
keymap("n", "gd", "<cmd>lua vim.lsp.buf.definition()<CR>", opts)
keymap("n", "gh", "<cmd>lua vim.lsp.buf.hover()<CR>", opts)
keymap("n", "gD", "<cmd>lua vim.lsp.buf.declaration()<CR>", opts)
keymap("n", "gi", "<cmd>lua vim.lsp.buf.implementation()<CR>", opts)
keymap("n", "gr", "<cmd>lua vim.lsp.buf.references()<CR>", opts)
keymap("n", "gp", "<cmd>lua vim.diagnostic.open_float()<CR>", opts)
keymap("n", "gk", "<cmd>lua vim.diagnostic.goto_prev()<CR>", opts)
keymap("n", "gj", "<cmd>lua vim.diagnostic.goto_next()<CR>", opts)

-- gitsigns
keymap("n", "<leader>gp", ":Gitsigns preview_hunk<cr>", opts)
keymap("n", "<leader>gj", ":Gitsigns next_hunk<cr>", opts)
keymap("n", "<leader>gk", ":Gitsigns prev_hunk<cr>", opts)
keymap("n", "<leader>gd", ":Gitsigns diffthis<cr>", opts)
keymap("n", "<leader>gs", ":Gitsigns stage_hunk<cr>", opts)
keymap("n", "<leader>gu", ":Gitsigns undo_stage_hunk<cr>", opts)

-- dapui
keymap("n", "<F4>", "<cmd>lua require('dapui').toggle()<cr>", opts)
keymap("n", "<F5>", ":DapContinue<cr>", opts)
keymap("n", "<F7>", ":DapStepInto<cr>", opts)
keymap("n", "<F8>", ":DapStepOver<cr>", opts)
keymap("n", "<F9>", ":DapStepOut<cr>", opts)
keymap("n", "<leader>db", ":DapToggleBreakpoint<cr>", opts)
keymap("n", "<leader>do", "<cmd>lua require('dap').repl.open()<cr>", opts)
keymap("n", "<leader>dl", "<cmd>lua require('dap').run_last()<cr>", opts)
keymap("n", "<leader>dh", "<cmd>lua require('dap.ui.widgets').hover()<cr>", opts)
keymap("n", "<leader>dp", "<cmd>lua require('dap.ui.widgets').preview()<cr>", opts)
vim.keymap.set("n", "<Leader>df", function()
	local widgets = require("dap.ui.widgets")
	widgets.centered_float(widgets.frames)
end)
vim.keymap.set("n", "<Leader>ds", function()
	local widgets = require("dap.ui.widgets")
	widgets.centered_float(widgets.scopes)
end)

-- Terminal --
-- Better terminal navigation
-- keymap("t", "<C-h>", "<C-\\><C-N><C-w>h", term_opts)
-- keymap("t", "<C-j>", "<C-\\><C-N><C-w>j", term_opts)
-- keymap("t", "<C-k>", "<C-\\><C-N><C-w>k", term_opts)
-- keymap("t", "<C-l>", "<C-\\><C-N><C-w>l", term_opts)
