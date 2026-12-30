local config = require('config')
local utils = require('utils')
local map = utils.map

-- LSP. Blink supplies completion capabilities through vim.lsp.config('*').
require('lspsaga').setup({
    lightbulb = { debounce = 500, sign = false },
    rename = { auto_save = false },
})
require('otter').setup({ handle_leading_whitespace = true })

vim.lsp.config('gopls', {
    settings = {
        gopls = {
            gofumpt = true,
            codelenses = {
                gc_details = true, fieldalignment = true, run_govulncheck = true,
                generate = true, test = true, tidy = true, upgrade_dependency = true,
            },
            analyses = { nilness = true, unusedparams = true, unusedwrite = true, useany = true },
            hints = {
                compositeLiteralFields = true, compositeLiteralTypes = true,
                constantValues = true, rangeVariableTypes = true,
            },
            completeUnimported = true,
            staticcheck = true,
        },
    },
})

local java_style = vim.fn.expand('~/.config/java/Default.xml')
if config.enable_jdtls and vim.fn.filereadable(java_style) == 1 then
    vim.lsp.config('jdtls', {
        settings = {
            java = { format = { settings = { url = vim.uri_from_fname(java_style), profile = 'custom' } } },
        },
    })
end

local pick = require('telescope.builtin')
map('<leader>cd', vim.diagnostic.open_float, 'Line diagnostics')
map('grt', pick.lsp_definitions, 'LSP definition')
map('grr', pick.lsp_references, 'LSP references')
map('gri', pick.lsp_implementations, 'LSP implementation')
map('grT', pick.lsp_type_definitions, 'LSP type definition')
map('<leader>ld', pick.lsp_document_symbols, 'LSP document symbols')
map('<leader>lw', pick.lsp_dynamic_workspace_symbols, 'LSP workspace symbols')
map('gra', '<Cmd>Lspsaga code_action<CR>', 'LSP code action', { 'n', 'v' })
map('grn', '<Cmd>Lspsaga rename<CR>', 'LSP rename', { 'n', 'v' })
map(']d', '<Cmd>Lspsaga diagnostic_jump_next<CR>', 'Next diagnostic')
map('[d', '<Cmd>Lspsaga diagnostic_jump_prev<CR>', 'Previous diagnostic')

local highlights = vim.api.nvim_create_augroup('LspDocumentReferences', { clear = true })
local highlight_method = 'textDocument/documentHighlight'
utils.autocmd('LspAttach', {
    callback = function(ev)
        local client = vim.lsp.get_client_by_id(ev.data.client_id)
        if not client then return end
        local buf = ev.buf
        if client:supports_method(highlight_method, buf) then
            vim.api.nvim_clear_autocmds({ group = highlights, buffer = buf })
            vim.api.nvim_create_autocmd({ 'CursorHold', 'CursorHoldI' }, {
                buffer = buf, group = highlights, callback = vim.lsp.buf.document_highlight,
            })
            vim.api.nvim_create_autocmd({ 'CursorMoved', 'CursorMovedI' }, {
                buffer = buf, group = highlights, callback = vim.lsp.buf.clear_references,
            })
        end
        if client:supports_method('textDocument/inlayHint', buf) then
            vim.keymap.set('n', '<leader>th', function()
                local filter = { bufnr = buf }
                vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled(filter), filter)
            end, { buffer = buf, desc = 'Toggle inlay hints' })
        end
    end,
})

utils.autocmd('LspDetach', {
    callback = function(ev)
        for _, client in ipairs(vim.lsp.get_clients({ bufnr = ev.buf, method = highlight_method })) do
            if client.id ~= ev.data.client_id then return end
        end
        vim.api.nvim_clear_autocmds({ group = highlights, buffer = ev.buf })
        vim.api.nvim_buf_call(ev.buf, vim.lsp.buf.clear_references)
    end,
})

local function enable_servers()
    for name, cmd in pairs(config.servers) do
        if utils.available(cmd) and (name ~= 'golangci_lint_ls' or utils.available('golangci-lint')) then
            vim.lsp.enable(name)
        end
    end
end

enable_servers()
utils.autocmd('User', { pattern = 'MasonToolsUpdateCompleted', callback = enable_servers })
