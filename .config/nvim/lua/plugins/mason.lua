return {
	{
		"mason-org/mason.nvim",
		cmd = "Mason",
		event = "VeryLazy",
		opts = {},
		config = function(_, opts)
			require("mason").setup(opts)
			-- mason has no ensure_installed option, and mason-lspconfig's only covers language servers
			local registry = require("mason-registry")
			registry.refresh(function()
				for _, name in ipairs({ "clang-format", "stylua", "buildifier", "prettier" }) do
					local pkg = registry.get_package(name)
					if not pkg:is_installed() then
						pkg:install()
					end
				end
			end)
		end,
	},
	{
		"mason-org/mason-lspconfig.nvim",
		event = "VeryLazy",
		opts = {
			ensure_installed = {
				"clangd",
				"rust_analyzer",
				"lua_ls",
				"ruff",
				"pyright",
				"bazelrc_lsp",
				"ts_ls",
				"gopls",
			},
		},
		dependencies = {
			"mason-org/mason.nvim",
			"neovim/nvim-lspconfig",
		},
	},
}
