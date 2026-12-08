-- markdown specific rules here
vim.opt_local.wrap = true
vim.opt_local.linebreak = true

_G.BoldOperation = function (motion_type) -- TODO: make this higher order function

    -- The affected range is marked by '[ (start) and '] (end).
    local start = vim.api.nvim_buf_get_mark(0, '[')
    local finish = vim.api.nvim_buf_get_mark(0, ']')

    -- Get the lines in the range.
    local lines = vim.api.nvim_buf_get_lines(0, start[1] - 1, finish[1], false)

    -- Apply the transformation (uppercase each line).
    for i, line in ipairs(lines) do
        line[i] = "**"..line[i].."**"
    end

    -- Write the modified lines back.
    vim.api.nvim_buf_set_lines(0, start[1] - 1, finish[1], false, lines)
end

_G.StartOperation = function ()
    vim.o.operatorfunc = "v:lua.BoldOperation"
    return "g@"
end

vim.keymap.set("n", "<leader>b", _G.StartOperation,
    { expr=true, desc = "[b]old the markdown text with a motion after" })

vim.keymap.set("v", "<leader>b", "'<^i**'>$a**",
    { desc = "[b]old the markdown text visual selection" })

-- spellcheck
vim.opt_local.spell = true
vim.opt_local.spelllang = { "en_us", "de" }
vim.opt_local.spellfile = vim.fn.stdpath("config") .. "/any.utf-8.add"

vim.keymap.set("n", "<leader>tc",
    [=[:s/\v(^|\s)["'([{“‘]*\zs\w/\u&/ge<CR>]=],
    { desc = "Title case line" })

vim.keymap.set("x", "<leader>tc",
    [=[:s/\v(^|\s)["'([{“‘]*\zs%V\w/\u&/ge<CR>]=],
    { desc = "Title case selection" })

local remap_with_g = {"j", "k", "0", "$", "^"}

for i in remap_with_g do
    vim.keymap.set(
        {"n", "v"}, i, "g"..i,
        {remap=false, desc="Making movement on wrapped text usable."}
    )
end
