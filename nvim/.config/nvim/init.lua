vim.o.autocomplete = true
vim.o.completeopt = "menuone,noselect,popup"
vim.o.cursorline = true
vim.o.expandtab = true
vim.o.guicursor = vim.o.guicursor .. ",a:Cursor"
vim.o.list = true
vim.o.listchars = "tab:│ ,space:·"
vim.o.number = true
vim.o.pumborder = "rounded"
vim.o.relativenumber = true
vim.o.shiftwidth = 2
vim.o.signcolumn = "yes"
vim.o.tabstop = 2
vim.o.termguicolors = true
vim.o.winborder = "rounded"
vim.o.wrap = false

vim.cmd.colorscheme("noraneko")

vim.api.nvim_create_autocmd("PackChanged", {
	callback = function(ev)
		local name, kind = ev.data.spec.name, ev.data.kind
		if name == "nvim-treesitter" and kind == "update" then
			if not ev.data.active then
				vim.cmd.packadd("nvim-treesitter")
			end
			vim.cmd("TSUpdate")
		end
	end,
})

vim.pack.add({
	{ src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" },
})

require("nvim-treesitter").install({ "python", "systemverilog" })

vim.api.nvim_create_autocmd("FileType", {
	pattern = { "python", "systemverilog" },
	callback = function()
		vim.treesitter.start()
	end,
})

vim.diagnostic.config({
	update_in_insert = true,
	virtual_text = true,
})

vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(args)
		local client = vim.lsp.get_client_by_id(args.data.client_id)
		if client and client:supports_method("textDocument/completion") then
			vim.lsp.completion.enable(true, client.id, args.buf, { autotrigger = true })
		end
	end,
})

vim.lsp.config("ty", {
	cmd = { "ty", "server" },
	filetypes = { "python" },
	root_markers = { ".git" },
})

vim.lsp.config("ruff", {
	cmd = { "ruff", "server" },
	filetypes = { "python" },
	root_markers = { ".git" },
})

vim.lsp.config("slang", {
	cmd = { "slang-server" },
	filetypes = { "systemverilog" },
	root_markers = { ".git" },
})

vim.lsp.config("verible", {
	cmd = { "verible-verilog-ls" },
	filetypes = { "systemverilog" },
	root_markers = { ".git" },
})

vim.lsp.enable({ "ty", "ruff", "slang", "verible" })
