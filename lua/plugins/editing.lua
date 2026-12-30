local config = require('config')
local map = require('utils').map

if config.interactive then
    require('auto-session').setup({ auto_restore = true, auto_save = true })
end

require('which-key').setup({
    spec = {
        { '<leader>c', group = 'Code' },
        { '<leader>d', group = 'Debug' },
        { '<leader>r', group = 'Rename' },
        { '<leader>t', group = 'Test' },
        { '<leader>s', group = 'Search' },
    },
})

require('mini.indentscope').setup({ symbol = '│', options = { try_as_border = true } })
require('mini.surround').setup({
    mappings = {
        add = 'gsa', delete = 'gsd', find = 'gsf', find_left = 'gsF',
        highlight = 'gsh', replace = 'gsr', update_n_lines = 'gsn',
    },
})
require('nvim-autopairs').setup({ fast_wrap = { chars = { '{', '[', '(', "'", '"' } } })

map('<leader>cp', '<Cmd>MarkdownPreview<CR>', 'Markdown preview')
map('<leader>ut', '<Cmd>UndotreeToggle<CR>', 'Toggle undo tree')
