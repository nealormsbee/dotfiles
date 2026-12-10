-- Enable diagnostics & define signs
vim.diagnostic.config({
	virtual_text = true, -- Show diagnostics as virtual text
	underline = true, -- underline the bad code
	update_in_insert = false, -- don't update status while writing
	severity_sort = true, -- list worst errors first
	signs = {
		text = {
			[vim.diagnostic.severity.ERROR] = "x",
			[vim.diagnostic.severity.WARN] = "!",
			[vim.diagnostic.severity.HINT] = "^",
			[vim.diagnostic.severity.INFO] = "?",
		},
		numhl = {
			[vim.diagnostic.severity.ERROR] = "DiagnosticSignError",
			[vim.diagnostic.severity.WARN] = "DiagnosticSignWarn",
			[vim.diagnostic.severity.HINT] = "DiagnosticSignHint",
			[vim.diagnostic.severity.INFO] = "DiagnosticSignInfo",
		},
	},
})

-- Configure tsserver for Typescript 7
vim.lsp.config("tsc", {
	cmd = { "npx", "tsc", "--lsp", "--stdio" },
})

-- Enable linters
vim.lsp.enable("lua_ls")
vim.lsp.enable("rust_analyzer")
vim.lsp.enable("tsc")
