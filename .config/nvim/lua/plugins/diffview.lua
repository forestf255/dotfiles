return {
	"sindrets/diffview.nvim",
	cmd = { "DiffviewOpen", "DiffviewFileHistory", "DiffviewClose" },
	keys = {
		{
			"<leader>gd",
			function()
				if require("diffview.lib").get_current_view() then
					vim.cmd("DiffviewClose")
				else
					vim.cmd("DiffviewOpen")
				end
			end,
			desc = "Toggle diffview",
		},
		{ "<leader>gf", "<cmd>DiffviewFileHistory %<cr>", desc = "File history" },
		{
			"<leader>gD",
			function()
				local rev = vim.fn.input("Diffview range: ", "origin/main...HEAD")
				if rev ~= "" then
					vim.cmd("DiffviewOpen " .. rev)
				end
			end,
			desc = "Diff range",
		},
	},
	opts = {
		enhanced_diff_hl = true,
		default_args = {
			-- LSP only attaches to files on disk, so use them for the HEAD side of a range
			DiffviewOpen = { "--imply-local" },
		},
		keymaps = {
			view = {
				{ "n", "<C-n>", "]czz", { desc = "Next change" } },
				{ "n", "<C-p>", "[czz", { desc = "Previous change" } },
			},
		},
	},
}
