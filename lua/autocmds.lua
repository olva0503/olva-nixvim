local autocmd = require('utils').autocmd

autocmd({ 'BufEnter', 'BufWinEnter' }, {
    pattern = '*.feature',
    callback = function()
        vim.opt_local.tabstop = 2
        vim.opt_local.shiftwidth = 2
    end,
})
