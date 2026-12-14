return {
    "williamboman/mason-lspconfig.nvim",
    opts = {
        ensure_installed = {
            "jsonls",
            "gopls",
            "gofmt",
            "html",
            "lua_ls",
            "ruff",
            "stylua",
            "ty",
            "tinymist",
            "ocamllsp",
            "yamlls",
            "tablo",
            -- "sqls"
        },
    },
}
