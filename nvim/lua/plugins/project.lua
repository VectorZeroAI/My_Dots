---@type CdProject.Config
local opts = {
    -- this json file is acting like a database to update and read the projects in real time.
    -- So because it's just a json file, you can edit directly to add more paths you want manually
    projects_config_filepath = vim.fs.normalize(vim.fn.stdpath("config") .. "/cd-project.nvim.json"),
    -- this controls the behaviour of `CdProjectAdd` command about how to get the project directory
    project_dir_pattern = {
        ".git",
        ".gitignore",
        "Cargo.toml",
        "package.json",
        "go.mod",
        "pyproject.toml",
    },
    auto_register_project = true,    -- optional, toggle on/off the auto add project behaviour
    hooks = { }
}

local dependencies = { }
if IsAndroid then
    opts.hooks[0] = {
        callback = function(dir)
            -- TODO: Check if filetype is python, else ignore
            require("venv-selector").activate_from_path(dir.."/.venv/bin/python")
        end,
    }
    dependencies[0] = {
        "linux-cultist/venv-selector.nvim",
    }
end

return {
    {
        "linux-cultist/venv-selector.nvim",
        ft = "python",
        opts = {},
    },
    {
        "LintaoAmons/cd-project.nvim",
        dependencies = dependencies,
        init = function()
            require("cd-project").setup(opts)
        end,
    }
}

