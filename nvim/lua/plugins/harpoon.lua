return {
    "ThePrimeagen/harpoon",
    branch = "harpoon2",
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = {
        settings = {
            key = function ()
                return vim.fn.getcwd()
            end
        }
    }
}
