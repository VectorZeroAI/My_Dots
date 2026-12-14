return {
	"williamboman/mason.nvim",
	opts = function(_, opts)
		opts = {}
		local ensure_installed = {
			"html",
			"lua_ls",
			"stylua",
			"jsonls",
			"bashls",
			"gopls",
			"gofmt",
			"ruff",
			"ty",
			"tinymist",
			"taplo",
			"yamlls",
			-- "sqls",
		}

		vim.api.nvim_create_autocmd("VimEnter", {
			once = true,
			callback = function()
				local registry = require("mason-registry")

				registry.refresh(function(success)
					if not success then
						return
					end

					local missing = vim.tbl_filter(function(package)
						return not registry.is_installed(package)
					end, opts.ensure_installed)

					if #missing > 0 then
						vim.cmd("MasonInstall " .. table.concat(missing, " "))
					end
				end)
			end,
		})
	end,
}
