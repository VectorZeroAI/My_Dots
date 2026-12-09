-- oracle sql by default.
-- Make postgres sql

vim.lsp.sqls = {
    config = {
        settings = {
            connections = {
                -- {
                --     alias = "postgresql",
                --     driver = "postgresql",
                --     dataSourceName = "host=127.0.0.1 db_name=''" 
                -- } TODO : Add a way for per project def of these connections
            }
        }
    }
}

-- vim.bo.makeprg = "cat % | psql " TODO: Add a way to configure test database
vim.opt_local.colorcolumn = "60"
