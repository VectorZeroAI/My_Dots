-- python config

EnableCompletionSymbolPerFiletype["python"] = {
	["."] = true,
	["("] = false, -- TODO: Remove because this is already handled
}

-- Python auto format
-- vim.api.nvim_create_autocmd("BufWritePre", {
--     pattern = "python",
--     callback = function (args)
--         vim.lsp.buf.format({
--             bufnr = args.buf,
--             timeout_ms = 3000,
--             filter = function (client)
--                 return client.name == "ruff"
--             end
--         })
--     end
-- }) -- TODO : Consider actually making everything autoformat

vim.opt_local.makeprg = "python3 %"
vim.opt_local.colorcolumn = "100"
