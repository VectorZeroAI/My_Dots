return {
    "DrKJeff16/project.nvim",
    lazy = false,
    dependencies = {
        "nvim-telescope/telescope.nvim"
    },
    config = function ()
        require("project").setup({
            manual_mode = false,
            scope_chdir = "global",
            detection_methods = { "lsp", "pattern" },
            patterns = { ".git", "MakeFile", "package.json", "pyproject.toml", ".luarc.json" },
            silent_chdir = true
        })

        require("telescope").load_extension("projects")
    end
}
