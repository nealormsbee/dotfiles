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

-- Enable language servers
vim.lsp.enable("gopls")
vim.lsp.enable("lua_ls")
vim.lsp.enable("rust_analyzer")
vim.lsp.enable("tsc")

-- Configure completion menu behavior
vim.opt.completeopt = { "menu", "menuone", "noselect", "popup" }

-- Enable native LSP completion when a server attaches
vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(ev)
		local client = vim.lsp.get_client_by_id(ev.data.client_id)
		if client and client:supports_method("textDocument/completion") then
			vim.lsp.completion.enable(true, client.id, ev.buf, {
				autotrigger = true,
			})
		end
	end,
})

-- Navigate popup menu with Tab / Shift-Tab
vim.keymap.set("i", "<Tab>", function()
	return vim.fn.pumvisible() == 1 and "<C-n>" or "<Tab>"
end, { expr = true, desc = "Next completion item" })

vim.keymap.set("i", "<S-Tab>", function()
	return vim.fn.pumvisible() == 1 and "<C-p>" or "<S-Tab>"
end, { expr = true, desc = "Previous completion item" })

-- Confirm selection with Enter (only when an item is actively selected)
vim.keymap.set("i", "<CR>", function()
	return vim.fn.pumvisible() == 1 and vim.fn.complete_info({ "selected" }).selected ~= -1 and "<C-y>" or "<CR>"
end, { expr = true, desc = "Confirm completion item" })
