return {
    "williamboman/mason-lspconfig.nvim",
    opts = {
        ensure_installed = {
            "basedpyright",
            "jsonls",
            "gopls",
            "html",
            "lua_ls",
            "ruff"
        },
    },
}
