return {
    'Wansmer/treesj',
    event = { "BufReadPre" },
    dependencies = { 'nvim-treesitter/nvim-treesitter' },
    config = function()
        require('treesj').setup({
            use_default_keymaps = false
        })
        vim.keymap.set("n", "<leader>z", "<cmd>TSJToggle<CR>")
    end,
}
