local utils = require('utils')
local map = utils.map

require('catppuccin').setup({ flavour = 'mocha' })
utils.autocmd('ColorScheme', {
    callback = function()
        vim.api.nvim_set_hl(0, 'Todo', { fg = 'Blue', bg = 'Yellow' })
    end,
})
vim.cmd.colorscheme('catppuccin')
utils.autocmd('BufWinEnter', {
    callback = function()
        if not vim.w.todo_match_id then
            vim.w.todo_match_id = vim.fn.matchadd('Todo', 'TODO')
        end
    end,
})

require('nvim-web-devicons').setup()
require('barbar').setup()
map(']b', '<Cmd>BufferNext<CR>', 'Next buffer')
map('[b', '<Cmd>BufferPrevious<CR>', 'Previous buffer')
map('d<Tab>', '<Cmd>BufferClose!<CR>', 'Close buffer')
map('D<Tab>', '<Cmd>BufferCloseAllButCurrent<CR>', 'Close other buffers')
