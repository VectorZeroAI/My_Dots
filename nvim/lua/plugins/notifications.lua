return {
    "nvim-mini/mini.notify",
    lazy = false,
    opts = {
        window = {
            config = function()
                local width = 50
                local height = 4

                return {
                    anchor = "SW",
                    relative = "editor",
                    width = width,
                    height = height,
                    row = vim.o.lines - height + 4,
                    col = vim.o.columns - width,
                    border = "none",
                }
            end,
        },
    }
}
