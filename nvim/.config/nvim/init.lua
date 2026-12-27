vim.o.autocomplete = true
vim.o.completeopt = "menuone,noselect,popup"
vim.o.expandtab = true
vim.o.list = true
vim.o.listchars = "tab:│ ,space:·"
vim.o.number = true
vim.o.pumborder = "rounded"
vim.o.relativenumber = true
vim.o.shiftwidth = 2
vim.o.signcolumn = "yes"
vim.o.tabstop = 2
vim.o.winborder = "rounded"
vim.o.wrap = false

vim.cmd.colorscheme("retrobox")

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

vim.lsp.config("slang", {
	cmd = { "slang-server" },
	filetypes = { "systemverilog" },
	root_markers = { ".git" },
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
})

vim.lsp.config("verible", {
	cmd = { "verible-verilog-ls" },
	filetypes = { "systemverilog" },
	root_markers = { ".git" },
})

vim.lsp.enable({ "slang", "ty", "ruff", "verible" })
