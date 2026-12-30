local autocmd = require('utils').autocmd

local lint = require('lint')
lint.linters_by_ft = { proto = { 'buf_lint' }, lua = { 'selene' }, json = { 'jsonlint' }, go = { 'golangcilint' } }
lint.linters.buf_lint.append_fname = false
vim.list_extend(lint.linters.buf_lint.args, { '--exclude-path', '.idea' })

autocmd('BufWritePost', {
    callback = function(ev)
        local ft = vim.bo[ev.buf].filetype
        if not lint.linters_by_ft[ft] then return end
        if ft == 'go' and #vim.lsp.get_clients({ bufnr = ev.buf, name = 'golangci_lint_ls' }) > 0 then
            return
        end
        vim.api.nvim_buf_call(ev.buf, function()
            lint.try_lint(nil, { ignore_errors = true })
        end)
    end,
})
