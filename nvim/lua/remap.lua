-- Basic editor keymappings - not specific to any extensions

-- set leaders
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- general keymaps
vim.keymap.set("n", "<leader>pv", "<cmd>Ex<cr>") -- open NetRW

-- toggle comments with Ctrl-/, via the builtin gcc / gc mappings
-- terminals without the kitty keyboard protocol send Ctrl-/ as Ctrl-_, so map both
for _, key in ipairs({ "<C-/>", "<C-_>" }) do
	vim.keymap.set("n", key, "gcc", { remap = true, desc = "Toggle comment line" })
	vim.keymap.set("x", key, "gc", { remap = true, desc = "Toggle comment selection" })
end

-- lsp keymaps
vim.keymap.set("n", "gd", vim.lsp.buf.definition) -- gd => go to symbol definition
vim.keymap.set("n", "gi", vim.lsp.buf.implementation) -- gi => go to symbol implementation
vim.keymap.set("n", "gl", vim.diagnostic.open_float) -- gl => open floating diagnostic window
