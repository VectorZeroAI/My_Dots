local accept_and_add_str = function (str)
    return function (cmp)
        if not cmp.is_menu_visible() or cmp.get_selected_item() == nil then
            return false
        end

        if EnableCompletionSymbolPerFiletype[vim.bo.filetype] ~= nil then
            if EnableCompletionSymbolPerFiletype[vim.bo.filetype][str] == true then
                return cmp.accept({
                    callback = function ()
                        vim.api.nvim_feedkeys(str, "i", false)
                    end
                })
            else
                return false
            end
        else
            return false
        end
    end
end

-- default
local config = {
    keymap = {
        preset = "default",

        ["<CR>"] = { "accept", "fallback" },

        ["."] = { accept_and_add_str("."), "fallback" },

        ["::"] = { accept_and_add_str("::"), "fallback" },

        [":"] = { accept_and_add_str(":"), "fallback" },

        ["("] = { accept_and_add_str("("), "fallback" },

        ["<Tab>"] = {
            "snippet_forward",
            "select_next",
            "fallback",
        },

        ["<S-Tab>"] = {
            "snippet_backward",
            "select_prev",
            "fallback",
        },
    },

    appearance = {
        use_nvim_cmp_as_default = true,
        nerd_font_variant = "mono",
    },

    sources = {
        default = { "lsp", "snippets", "path", "spell" },
        providers = {
            spell = {
                score_offset = -30,
                name = "Spell",
                module = "blink-cmp-spell",
                opts = { max_entries = 2 },
                min_keyword_length = 3,
            },
            snippets = {
                score_offset = -15,
                opts = { max_entries = 3 },
                min_keyword_length = 3,
            },
            path = {
                score_offset = -5,
                opts = { max_entries = 3 },
                min_keyword_length = 3,
            },
            lsp = {
                 score_offset = 0,
                 opts = { max_entries = nil }
            }
        },
    },

    signature = { enabled = true },
}

return {
    "saghen/blink.cmp",
    version = "*",
    dependencies = {
        "L3MON4D3/LuaSnip",
        "rafamadriz/friendly-snippets",
        "ribru17/blink-cmp-spell",
        'saghen/blink.lib',
    },
    opts = config,
    opts_extend = { "sources.default", "sources.providers" },
}
