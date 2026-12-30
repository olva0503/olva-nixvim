local utils = require('utils')
local map = utils.map

local telescope = require('telescope')
telescope.setup({
    defaults = {
        layout_config = { horizontal = { prompt_position = 'top' } },
        sorting_strategy = 'ascending',
    },
    pickers = {
        colorscheme = { enable_preview = true },
        live_grep = { additional_args = function() return { '--hidden' } end },
    },
})
for _, extension in ipairs({ 'file_browser', 'ui-select', 'git_worktree' }) do
    telescope.load_extension(extension)
end
if not pcall(telescope.load_extension, 'fzf') then
    utils.warn('Telescope is using its default sorter. Run make in telescope-fzf-native.nvim and restart.')
end

local pick = require('telescope.builtin')
map('<leader>sh', pick.help_tags, 'Help tags')
map('<leader>sk', pick.keymaps, 'Keymaps')
map('<leader>ss', pick.builtin, 'Telescope pickers')
map('<leader>sw', pick.grep_string, 'Search current word')
map('<leader>sg', pick.live_grep, 'Live grep')
map('<leader>sd', pick.diagnostics, 'Diagnostics')
map('<leader>sr', pick.resume, 'Resume search')
map('<leader>sf', pick.oldfiles, 'Recent files')
map('<leader><leader>', pick.buffers, 'Find buffers')
map('<leader>:', pick.command_history, 'Command history')
map('<leader>b', pick.buffers, 'Buffers')
map('<leader>ff', pick.find_files, 'Find project files')
map('<C-p>', pick.git_files, 'Search Git files')
map('<leader>gc', pick.git_commits, 'Commits')
map('<leader>gs', pick.git_status, 'Git status')
map('<leader>sa', pick.autocommands, 'Autocommands')
map('<leader>sb', pick.current_buffer_fuzzy_find, 'Search current buffer')
map('<leader>sC', pick.commands, 'Commands')
map('<leader>sD', pick.diagnostics, 'Workspace diagnostics')
map('<leader>sH', pick.highlights, 'Highlight groups')
map('<leader>sM', pick.man_pages, 'Man pages')
map('<leader>sm', pick.marks, 'Jump to mark')
map('<leader>so', pick.vim_options, 'Options')
map('<leader>sR', pick.resume, 'Resume search')
map('<leader>uC', pick.colorscheme, 'Preview colorscheme')
map('<C-t>', function()
    pick.live_grep({ default_text = 'TODO', initial_mode = 'normal' })
end, 'Search TODOs')
