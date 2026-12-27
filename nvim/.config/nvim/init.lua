vim.o.autocomplete = true
vim.o.completeopt = "menuone,noselect,popup"
vim.o.expandtab = true
vim.o.list = true
vim.o.listchars = "tab:··,space:·"
vim.o.number = true
vim.o.relativenumber = true
vim.o.shiftwidth = 4
vim.o.signcolumn = "yes"
vim.o.tabstop = 4

vim.cmd.colorscheme("retrobox")

vim.diagnostic.config({
	update_in_insert = true,
	virtual_text = true,
})

vim.lsp.config("slang", {
	cmd = { "slang-server" },
	filetypes = { "systemverilog" },
	root_markers = { ".git" },
	on_attach = function(client, bufnr)
		vim.lsp.completion.enable(true, client.id, bufnr, {
			autotrigger = true,
		})
	end,
})

vim.lsp.config("ruff", {
	cmd = { "ruff", "server" },
	filetypes = { "python" },
	root_markers = { ".git" },
})

vim.lsp.config("ty", {
	cmd = { "ty", "server" },
	filetypes = { "python" },
	root_markers = { ".git" },
	on_attach = function(client, bufnr)
		vim.lsp.completion.enable(true, client.id, bufnr, {
			autotrigger = true,
		})
	end,
})

vim.lsp.config("verible", {
	cmd = { "verible-verilog-ls" },
	filetypes = { "systemverilog" },
	root_markers = { ".git" },
})

vim.lsp.enable({ "slang", "ty", "ruff", "verible" })
