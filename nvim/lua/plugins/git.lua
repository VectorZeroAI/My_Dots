return {
    {
        "lewis6991/gitsigns.nvim",
        event = { "BufReadPre" },
        opts = {
            current_line_blame = true, -- optional but nice
        },
        dependencies = { "nvim-lua/plenary.nvim" },
    },
}
