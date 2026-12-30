local utils = require('utils')

-- Formatting. Use a single synchronous write hook, preferring none-ls when
-- its tools are present. Rust is formatted by rust-analyzer via rustfmt.
local null_ls = require('null-ls')
local formatters = {
    nix = { 'alejandra' }, go = { 'goimports', 'gofumpt' }, sql = { 'sqlfluff' }, lua = { 'stylua' },
}
local sources = {}
for _, names in pairs(formatters) do
    for _, name in ipairs(names) do
        table.insert(sources, null_ls.builtins.formatting[name].with({
            runtime_condition = function() return utils.available(name) end,
        }))
    end
end
null_ls.setup({ sources = sources })

utils.autocmd('BufWritePre', {
    callback = function(ev)
        local ft = vim.bo[ev.buf].filetype
        local clients = vim.lsp.get_clients({ bufnr = ev.buf, method = 'textDocument/formatting' })
        local selected
        for _, client in ipairs(clients) do
            if client.name == 'null-ls' then
                if vim.iter(formatters[ft] or {}):any(utils.available) then
                    selected = client
                    break
                end
            elseif client.name ~= 'harper_ls' then
                selected = selected or client
            end
        end
        if selected then
            vim.lsp.buf.format({ bufnr = ev.buf, id = selected.id, timeout_ms = 3000 })
        end
    end,
})
