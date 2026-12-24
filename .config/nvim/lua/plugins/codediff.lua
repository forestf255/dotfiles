return {
	"esmuellert/codediff.nvim",
	cmd = "CodeDiff",
	keys = {
		{ "<leader>gd", "<cmd>CodeDiff<cr>", desc = "Toggle diff" },
		{ "<leader>gf", "<cmd>CodeDiff history %<cr>", desc = "File history" },
		{
			"<leader>gD",
			function()
				-- Ending in "..." compares with the working tree, which LSP needs
				local rev = vim.fn.input("Diff range: ", "origin/main...")
				if rev ~= "" then
					vim.cmd("CodeDiff " .. rev)
				end
			end,
			desc = "Diff range",
		},
	},
	opts = {
		diff = {
			cycle_hunks_across_files = true,
			compute_moves = true,
		},
		explorer = {
			position = "bottom",
			height = 12,
			line_stats = { enabled = true, count_untracked = true },
		},
		keymaps = {
			view = {
				next_hunk = { "<C-n>", "]c" },
				prev_hunk = { "<C-p>", "[c" },
				next_file = { "<Tab>", "]f" },
				prev_file = { "<S-Tab>", "[f" },
			},
		},
	},
}
