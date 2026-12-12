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
    },
    keys = {
        { '<leader>a', function () require("harpoon"):list():add() end, { desc = "add current file to harpoon" } },

        { '<leader>1', function () require("harpoon"):list():select(1) end },

        { '<leader>2', function () require("harpoon"):list():select(2) end },

        { '<leader>3', function () require("harpoon"):list():select(3) end },

        { '<leader>4', function () require("harpoon"):list():select(4) end },

        { '<leader>5', function () require("harpoon"):list():select(5) end },

        { "<leader>H", ":Harpoon<CR>", {desc="Faster way to open Harpoon"}}
    },
    config = function (_, opts)
        require("harpoon").setup(opts)

        vim.api.nvim_create_user_command('Harpoon', function ()
            require("harpoon").ui:toggle_quick_menu(require("harpoon"):list())
        end, {})

        vim.api.nvim_create_user_command('ClearHarpoon', function ()
            require("harpoon"):list():clear()
        end, {})

    end
}


