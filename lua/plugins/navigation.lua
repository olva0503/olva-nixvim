local map = require('utils').map

require('oil').setup({
    view_options = { show_hidden = true },
    skip_confirm_for_simple_edits = true,
    keymaps = {
        ['<C-r>'] = 'actions.refresh',
        ['y.'] = 'actions.copy_entry_path',
        ['g?'] = 'actions.show_help',
        ['<CR>'] = 'actions.select',
        ['<C-p>'] = 'actions.preview',
        ['<C-c>'] = 'actions.close',
        ['g.'] = 'actions.toggle_hidden',
        ['-'] = 'actions.parent',
        ['_'] = 'actions.open_cwd',
        ['`'] = 'actions.cd',
    },
})
map('<leader>e', '<Cmd>Oil<CR>', 'Open file browser')

local flash = require('flash')
flash.setup()
map('s', function() flash.jump() end, 'Flash', { 'n', 'x', 'o' })
map('S', function() flash.treesitter() end, 'Flash Treesitter', { 'n', 'x', 'o' })
map('r', function() flash.remote() end, 'Remote Flash', 'o')
map('R', function() flash.treesitter_search() end, 'Treesitter search', { 'o', 'x' })
map('<C-s>', function() flash.toggle() end, 'Toggle Flash search', 'c')

local harpoon = require('harpoon')
harpoon:setup()
map('<leader>ha', function() harpoon:list():add() end, 'Add file to Harpoon')
map('<C-e>', function() harpoon.ui:toggle_quick_menu(harpoon:list()) end, 'Harpoon menu')
for i = 1, 5 do
    map('<leader>' .. i, function() harpoon:list():select(i) end, 'Harpoon file ' .. i)
end
