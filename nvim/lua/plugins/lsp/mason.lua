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
				"gopls",
				"gofmt",
				"luals",
				"stylua",
				"ruff",
				"ty",
				"tinymist",
				"html-lsp",
				"json-lsp",
				"yamlls",
				"taplo",
				-- "sqls"
			},
		},
	},
}
