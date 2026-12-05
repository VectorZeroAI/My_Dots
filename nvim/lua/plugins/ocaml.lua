return {
    "tarides/ocaml.nvim",
    ft = { "ocaml", "dune" },
    opts = {
        params = {
            client = "ocamllsp"
        },
        keymaps = {
            jump_next_hole = "<leader>on"
        }
    }
}
