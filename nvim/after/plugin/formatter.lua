local fmt = require("formatter")
local util = require("formatter.util")

local function prettier()
	return {
		exe = "npx prettier",
		args = {
			"--stdin-filepath",
			util.escape_path(util.get_current_buffer_file_path()),
		},
		stdin = true,
	}
end

local function stylua()
	return {
		exe = "stylua",
		args = { "-" },
		stdin = true,
	}
end

local function gofmt()
	return {
		exe = "gofmt",
		stdin = true,
	}
end

fmt.setup({
	filetype = {
		css = { prettier },
		go = { gofmt },
		javascript = { prettier },
		javascriptreact = { prettier },
		json = { prettier },
		lua = { stylua },
		typescript = { prettier },
		typescriptreact = { prettier },
	},
})

local formatGrp = vim.api.nvim_create_augroup("FormatAutogroup", { clear = true })
vim.api.nvim_create_autocmd("BufWritePost", { command = "FormatWrite", group = formatGrp })

-- Rust goes through rust-analyzer, which reads the edition from Cargo.toml. Piping to rustfmt would need it hardcoded.
vim.api.nvim_create_autocmd("BufWritePre", {
	pattern = "*.rs",
	group = formatGrp,
	callback = function(ev)
		vim.lsp.buf.format({ bufnr = ev.buf, name = "rust_analyzer" })
	end,
})
