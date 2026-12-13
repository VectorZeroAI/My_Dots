return {
    "stevearc/conform.nvim",
    event = { "BufReadPre", "BufNewFile" },
    cmd = { "ConformInfo" },
    opts = {
        formatters_by_ft = {
            python = {
                "ruff_fix",
                "ruff_format",
                "ruff_organize_imports",
            },

            lua = {
                "stylua",
            },
        },

        format_on_save = {
            timeout_ms = 1000,
            lsp_format = "never",
        }
    },
}
