return {
	{
		"mason-org/mason.nvim",
		opts = {},
	},
	{
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		dependencies = {
			"mason-org/mason.nvim",
		},
		opts = {
			ensure_installed = {
				"jsonls",
				"gopls",
				"gofmt",
				"luals",
				"stylua",
				"ruff",
				"ty",
				"tinymist",
				"yamlls",
				"taplo",
				-- "sqls"
			},
		},
	},
}
