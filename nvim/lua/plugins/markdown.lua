return {
    "tadmccorkle/markdown.nvim",
    ft = "markdown",
    opts = {
        -- Disable all keymaps by setting mappings field to 'false'.
        -- Selectively disable keymaps by setting corresponding field to 'false'.
        mappings = {
            inline_surround_toggle = "gs", -- (string|boolean) toggle inline style
            inline_surround_toggle_line = false, -- (string|boolean) line-wise toggle inline style
            inline_surround_delete = false, -- (string|boolean) delete emphasis surrounding cursor
            inline_surround_change = false, -- (string|boolean) change emphasis surrounding cursor
            link_add = false, -- (string|boolean) add link
            link_follow = false, -- its default in nvim
            go_curr_heading = false, -- (string|boolean) set cursor to current section heading
            go_parent_heading = false, -- (string|boolean) set cursor to parent section heading
            go_next_heading = false, -- (string|boolean) set cursor to next section heading
            go_prev_heading = false, -- (string|boolean) set cursor to previous section heading
        },
        inline_surround = {
            -- For the emphasis, strong, strikethrough, and code fields:
            -- * 'key': used to specify an inline style in toggle, delete, and change operations
            -- * 'txt': text inserted when toggling or changing to the corresponding inline style
            emphasis = {
                key = "i",
                txt = "*",
            },
            strong = {
                key = "b",
                txt = "**",
            },
            strikethrough = {
                key = "s",
                txt = "~~",
            },
            code = {
                key = "c",
                txt = "`",
            },
        },
        link = {
            paste = {
                enable = true, -- whether to convert URIs to links on paste
            },
        },

        on_attach = nil, -- (fun(bufnr: integer)) callback when plugin attaches to a buffer

        -- Hook functions allow for overriding or extending default behavior.
        -- Called with a table of options and a fallback function with default behavior.
        -- Signature: fun(opts: table, fallback: fun())
        hooks = {
            -- Called when following links with resolved context; see "Link follow hook" below.
            follow_link = nil,
        },
    },
}
