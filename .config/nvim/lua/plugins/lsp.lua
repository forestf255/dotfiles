return {
	"neovim/nvim-lspconfig",
	config = function()
		-- All instances share ~/.config/systemd/user/rust_analyzer.slice, so their combined
		-- memory is capped and an OOM kills rust-analyzer rather than locking up the box.
		vim.lsp.config("rust_analyzer", {
			cmd = {
				"systemd-run",
				"--user",
				"--scope",
				"--quiet",
				"--slice=rust_analyzer.slice",
				vim.fn.stdpath("data") .. "/mason/bin/rust-analyzer",
			},
		})

		vim.api.nvim_create_autocmd("LspAttach", {
			group = vim.api.nvim_create_augroup("UserLspConfig", {}),
			callback = function(ev)
				local opts = { buffer = ev.buf }
				vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
				vim.keymap.set("n", "gD", vim.lsp.buf.declaration, opts)
				vim.keymap.set("n", "gi", vim.lsp.buf.implementation, opts)
				vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
				vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
				vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, { buffer = ev.buf, desc = "Rename symbol" })
				vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { buffer = ev.buf, desc = "Code action" })
				vim.keymap.set("n", "]d", vim.diagnostic.goto_next, { buffer = ev.buf, desc = "Next diagnostic" })
				vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, { buffer = ev.buf, desc = "Previous diagnostic" })
				vim.keymap.set("n", "<leader>i", function()
					vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ 0 }), { 0 })
				end, { buffer = ev.buf, desc = "Toggle LSP Inlay Hints" })
			end,
		})
	end,
}
