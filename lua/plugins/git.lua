local map = require('utils').map

local signs = require('gitsigns')
signs.setup({
    signs = {
        add = { text = ' ' }, change = { text = ' ' }, delete = { text = ' ' },
        untracked = { text = '' }, topdelete = { text = '󱂥 ' }, changedelete = { text = '󱂧 ' },
    },
})
require('git-conflict').setup()
map('<leader>gg', '<Cmd>LazyGit<CR>', 'LazyGit')
map('<leader>glb', signs.toggle_current_line_blame, 'Toggle current line blame')
map('<leader>gb', '<Cmd>Git blame<CR>', 'Git blame')
map('<leader>hs', signs.stage_hunk, 'Stage hunk')
map('<leader>hr', signs.reset_hunk, 'Reset hunk')
map('<leader>ph', signs.preview_hunk, 'Preview hunk')
map(']h', function() signs.nav_hunk('next') end, 'Next hunk')
map('[h', function() signs.nav_hunk('prev') end, 'Previous hunk')
map('<leader>hdt', '<Cmd>Gvdiffsplit!<CR>', 'Diff this')
map('ga', '<Cmd>diffget //2<CR>', 'Accept left')
map('gl', '<Cmd>diffget //3<CR>', 'Accept right')
map('<leader>gwt', '<Cmd>Telescope git_worktree git_worktree<CR>', 'Switch worktree')
map('<leader>gwc', '<Cmd>Telescope git_worktree create_git_worktree<CR>', 'Create worktree')
map(']c', '<Cmd>GitConflictNextConflict<CR>', 'Next conflict')
map('[c', '<Cmd>GitConflictPrevConflict<CR>', 'Previous conflict')
