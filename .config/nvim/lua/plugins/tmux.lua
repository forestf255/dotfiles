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
	config = function()
		-- The plugin only forwards to tmux, so redefine its commands to forward to Rex.
		-- tmux running inside Rex keeps the plugin's own behavior.
		if vim.env.TMUX or not vim.env.REX_BLOCK then
			return
		end
		for name, dir in pairs({
			Left = { "h", "left" },
			Down = { "j", "down" },
			Up = { "k", "up" },
			Right = { "l", "right" },
		}) do
			vim.api.nvim_create_user_command("TmuxNavigate" .. name, function()
				local win = vim.api.nvim_get_current_win()
				vim.cmd.wincmd(dir[1])
				if vim.api.nvim_get_current_win() == win then
					vim.system({ "rex", "focus", dir[2], "--wrap" })
				end
			end, { force = true })
		end
	end,
}
