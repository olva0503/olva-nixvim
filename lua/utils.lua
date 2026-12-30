local M = {}
local group = vim.api.nvim_create_augroup('UserConfig', { clear = true })

function M.autocmd(event, opts)
    opts.group = group
    vim.api.nvim_create_autocmd(event, opts)
end

function M.map(lhs, rhs, desc, mode)
    vim.keymap.set(mode or 'n', lhs, rhs, { desc = desc, silent = true })
end

function M.warn(message)
    vim.notify_once(message, vim.log.levels.WARN)
end

function M.available(cmd)
    return vim.fn.executable(cmd) == 1
end

return M
