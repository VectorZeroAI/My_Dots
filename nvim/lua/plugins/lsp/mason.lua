return {
	{
		"mason-org/mason.nvim",
		opts = {
			PATH = "append",
		},
	},
	{
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		dependencies = {
			"mason-org/mason.nvim",
		},
		opts = {
			ensure_installed = {
				"html-lsp",
				"json-lsp",
				"yaml-language-server",
				"taplo",
				-- "sqls" TODO: Figure out why high CPU usage
			},
		},
	},
}
