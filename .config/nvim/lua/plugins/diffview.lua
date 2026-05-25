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
	},
	opts = {
		enhanced_diff_hl = true,
	},
}
