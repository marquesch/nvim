-- GDScript (Godot 4) support.
--
-- The language server is built into the Godot editor (TCP 127.0.0.1:6005), so the
-- editor must be open on the project for LSP to attach. nvim-lspconfig already ships
-- the `gdscript` server definition; we only enable it and add blink.cmp capabilities.
-- gdformat / gdlint come from the Mason `gdtoolkit` package (see lsp-config.lua).

vim.api.nvim_create_autocmd("FileType", {
	group = vim.api.nvim_create_augroup("gdscript-setup", { clear = true }),
	pattern = "gdscript",
	once = true,
	callback = function()
		vim.lsp.config("gdscript", {
			capabilities = require("blink.cmp").get_lsp_capabilities(),
		})
		vim.lsp.enable("gdscript")

		-- Lint with gdlint (loading nvim-lint here also runs its config).
		local lint = require("lint")
		lint.linters_by_ft.gdscript = { "gdlint" }
		lint.try_lint()
	end,
})

-- GDScript is indented with tabs by convention (and gdformat enforces it).
vim.api.nvim_create_autocmd("FileType", {
	group = vim.api.nvim_create_augroup("gdscript-indent", { clear = true }),
	pattern = "gdscript",
	callback = function()
		vim.bo.expandtab = false
		vim.bo.tabstop = 4
		vim.bo.shiftwidth = 4
	end,
})

return {
	-- Merged into the existing conform.nvim spec (<leader>f formats the buffer).
	{
		"stevearc/conform.nvim",
		opts = {
			formatters_by_ft = {
				gdscript = { "gdformat" },
			},
		},
	},
}
