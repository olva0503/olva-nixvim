local config = require('config')
local available = require('utils').available

-- External tools. Mason's bin directory takes precedence over system tools.
require('mason').setup()
require('mason-lspconfig').setup({ automatic_enable = false })

-- mason-tool-installer resolves LSP names via mason-lspconfig. Rustaceanvim
-- owns the rust-analyzer client, and nixd is supplied by the Nix environment.
local tools = {
    'rust_analyzer', 'gofumpt', 'goimports', 'sqlfluff', 'stylua', 'alejandra',
    'buf', 'jsonlint', 'golangci-lint', 'selene', 'delve', 'codelldb',
}
for name in pairs(config.servers) do
    if name == 'jdtls' then
        -- Allow a system JDTLS when Eclipse has retired Mason's snapshot.
        table.insert(tools, { name, condition = function()
            return not available('jdtls') or require('mason-registry').is_installed('jdtls')
        end })
    elseif name ~= 'nixd' then
        table.insert(tools, name)
    end
end
require('mason-tool-installer').setup({
    ensure_installed = tools,
    run_on_start = config.interactive,
    start_delay = 1000,
})
