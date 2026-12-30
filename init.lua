if vim.fn.has('nvim-0.13') == 0 then
    error('Neovim 0.13 or newer is required')
end

local config = require('config')
local available = require('utils').available

-- Escaped bytecode cache paths can exceed MAX_PATH on Windows.
if not config.windows then
    vim.loader.enable()
elseif not vim.env.CC and not available('cl') and available('gcc') then
    -- tree-sitter-cli otherwise defaults to MSVC even on a MinGW toolchain.
    vim.env.CC = 'gcc'
end

require('options')
require('autocmds')
require('packages')

require('plugins.mason')
require('plugins.treesitter')
require('plugins.appearance')
require('plugins.editing')
require('plugins.completion')
require('keymaps')

require('plugins.navigation')
require('plugins.telescope')
require('plugins.git')

require('plugins.lsp')
require('plugins.formatting')
require('plugins.linting')
require('plugins.dap')
require('plugins.testing')
