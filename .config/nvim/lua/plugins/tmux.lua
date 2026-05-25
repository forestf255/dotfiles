return {
	"christoomey/vim-tmux-navigator",
	cmd = {
		"TmuxNavigateLeft",
		"TmuxNavigateDown",
		"TmuxNavigateUp",
		"TmuxNavigateRight",
		"TmuxNavigatePrevious",
	},
	keys = {
		{ "<C-h>", "<cmd>TmuxNavigateLeft<cr>",  desc = "Nav left (nvim/tmux)" },
		{ "<C-j>", "<cmd>TmuxNavigateDown<cr>",  desc = "Nav down (nvim/tmux)" },
		{ "<C-k>", "<cmd>TmuxNavigateUp<cr>",    desc = "Nav up (nvim/tmux)" },
		{ "<C-l>", "<cmd>TmuxNavigateRight<cr>", desc = "Nav right (nvim/tmux)" },
	},
}
