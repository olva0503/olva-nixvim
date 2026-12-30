local config = require('config')
local utils = require('utils')

local treesitter = require('nvim-treesitter')
local parsers = {
    'bash', 'json', 'lua', 'make', 'markdown', 'markdown_inline', 'nix', 'rust',
    'java', 'clojure', 'elixir', 'html', 'javascript', 'typescript', 'go', 'regex',
    'toml', 'vim', 'vimdoc', 'xml', 'helm', 'http', 'yaml',
}

local function install_parsers()
    return treesitter.install(parsers)
end

vim.api.nvim_create_user_command('Parsers', function()
    install_parsers():wait(300000)
end, { desc = 'Install missing Tree-sitter parsers and wait for completion' })

if config.interactive then
    if utils.available('tree-sitter') then
        install_parsers()
    else
        utils.warn('Install tree-sitter-cli and a C compiler, then run :Parsers')
    end
end

utils.autocmd('FileType', {
    callback = function(ev)
        local lang = vim.treesitter.language.get_lang(ev.match)
        if lang and vim.treesitter.language.add(lang) then
            vim.treesitter.start(ev.buf, lang)
        end
    end,
})
require('treesitter-context').setup()
