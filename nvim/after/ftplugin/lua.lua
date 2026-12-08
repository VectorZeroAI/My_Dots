EnableCompletionSymbolPerFiletype["lua"] = {
    ["."] = true,
    [":"] = true
}

vim.opt_local.makeprg = "so %"

vim.lsp.inlay_hint.enable(false)

vim.bo.colorcolumn = 100
