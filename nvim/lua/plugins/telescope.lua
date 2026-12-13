return {
    'nvim-telescope/telescope.nvim',
    lazy = false,
    dependencies = {
        'nvim-lua/plenary.nvim',
        { 'nvim-telescope/telescope-fzf-native.nvim', build = "make" },
        "nvim-telescope/telescope-ui-select.nvim"
    },
    cmd = 'Telescope',
    keys = {
        {
            '<leader>sf',
            function ()
                local _, err = pcall(require("telescope.builtin").git_files)
                if err ~= nil then require("telescope.builtin").find_files() end
            end,
            {desc = "[S]earch [F]iles , only in your current repo, but thats the default, if doesnt work fall back to all files."}
        },

        {
            '<leader>saf',
            function () require("telescope.builtin").find_files() end,
            { desc = "[S]earch [a]ll [f]iles" },
        },

        {
            '<leader>sw',
            function () require("telescope.builtin").live_grep() end,
            { desc = " [s]earch for [w]ord across everything"},
        },

        {
            '<leader>sp',
            "<cmd>Telescope projects<CR>",
            { desc = " [s]earch for [w]ord across everything"},
        },

        {
            '<leader>/',
            '<cmd>Telescope current_buffer_fuzzy_find<cr>',
            { desc = 'Search buffer' },
        },

    },
    config = function ()
        local telescope = require("telescope")

        telescope.setup({
            defaults = {
                layout_strategy = 'horizontal',
                layout_config = { prompt_position = 'top' },
                sorting_strategy = 'ascending',
            },
            extensions = {
                ["ui-select"] = {
                    require("telescope.themes").get_dropdown()
                }
            }
        })

        telescope.load_extension("fzf")
        telescope.load_extension("ui-select")
    end
}
