return {
    "folke/todo-comments.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    event = { "BufReadPre" },
    opts = {
        keywords = {
            TODO    = { icon = " ", color = "info" },
            FIXME = { icon = " ", color = "error" },
            NOTE    = { icon = " ", color = "hint" },
        },
    },
}
