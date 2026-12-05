-- lspconfig
return {
    {
        "neovim/nvim-lspconfig",
        dependencies = {
            {
                "b0o/SchemaStore.nvim",
                ft = { "toml", "json", "yaml" },
                config = function ()
                    -- Nothing needs doing
                end
            },
        },
        config = function()
            -- Lua
            vim.lsp.config.lua_ls = {
                settings = {
                    Lua = {
                        runtime = { version = "LuaJIT" },
                        diagnostics = { globals = { "vim", "hl" } },
                        workspace = {
                            library = vim.api.nvim_get_runtime_file("", true),
                            checkThirdParty = false
                        },
                        telemetry = { enable = false },
                    },
                },
            }

            -- -- Go
            -- vim.lsp.config.gopls = {
            --     default_config = {
            --         cmd = { "gopls" },
            --         filetypes = { "go", "gomod", "gowork", "gotmpl" },
            --         root_dir = util.root_pattern("go.work", "go.mod", ".git"),
            --         settings = {
            --             gopls = {
            --                 analyses = {
            --                     unusedparams = true,
            --                     unusedwrite = true,
            --                 },
            --                 staticcheck = true,
            --                 gofumpt = false,
            --             },
            --         },
            --     },
            -- }
            -- TODO: Check the differense to LSPCONFIG and only use the differenses, dont define literaly everything

            vim.lsp.config.tinymist = {
                config = {
                    settings = {
                        formatterMode = "typstyle",
                        formatterProseWrap = "sentence",
                        formatterPrintWidth = 80,
                        formatterIndentSize = 4, -- TODO: Figure out what is wrong and fix the formatter thingy
                        semanticTokens = "enable",
                        exportPdf = "onSave",
                    }
                }
            }

            vim.lsp.config.basedpyright = {
                config = {
                    settings = {
                        basedpyright = {
                            analysis = {
                                useLibraryCodeForTypes = false,
                            },
                        },
                    },
                },
            }

            vim.lsp.config.jsonls = {
                config = {
                    settings = {
                        json = {
                            schemas = require("schemastore").json.schemas(),
                            validate = { enable = true },
                        },
                    },
                },
            }

            -- Enable all servers
            vim.lsp.enable("basedpyright")
            vim.lsp.enable("ruff")
            vim.lsp.enable("jsonls")
            vim.lsp.enable("sqls")
            vim.lsp.enable("lua_ls")
            vim.lsp.enable("gopls")
            vim.lsp.enable("html")
            vim.lsp.enable("tinymist")
            vim.lsp.enable("ocamllsp")
            vim.lsp.enable("yamlls")
            vim.lsp.enable("tablo")
        end,
    },
}

