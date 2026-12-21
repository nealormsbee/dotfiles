-- Projects with their own prettier run it directly, because npx adds ~350ms to every save
local prettier = { "prettier", "npx_prettier", stop_after_first = true }

require("conform").setup({
	formatters = {
		npx_prettier = {
			command = "npx",
			args = { "--yes", "prettier", "--stdin-filepath", "$FILENAME" },
		},
	},
	formatters_by_ft = {
		css = prettier,
		go = { "gofmt" },
		javascript = prettier,
		javascriptreact = prettier,
		json = prettier,
		jsonc = prettier,
		lua = { "stylua" },
		python = { "ruff_organize_imports", "ruff_format" },
		typescript = prettier,
		typescriptreact = prettier,
	},
	format_on_save = {
		lsp_format = "fallback", -- filetypes not listed above (e.g. rust) are formatted by their language server
		timeout_ms = 3000,
	},
})
