-- python config

EnableCompletionSymbolPerFiletype["python"] = {
    ["."] = false,
    ["("] = false, -- TODO: Find a way to stop the bullshit completions, else this doesnt work.
} -- my own per filetype completion setup


-- Python auto format
vim.api.nvim_create_autocmd("BufWritePre", {
    callback = function (args)
        vim.lsp.buf.format({
            bufnr = args.buf,
            timeout_ms = 3000,
            filter = function (client)
                return client.name == "ruff"
            end
        })
    end
}) -- TODO : Consider actually making everything autoformat


vim.opt_local.makeprg = "python3 %"
vim.opt_local.colorcolumn = "80"
