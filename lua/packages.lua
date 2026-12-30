local config = require('config')
local utils = require('utils')

-- Register build hooks before the first vim.pack call, including lockfile installs.
local function build(dir, cmd)
    local ok, result = pcall(function()
        return vim.system(cmd, { cwd = dir, text = true }):wait()
    end)
    if not ok or result.code ~= 0 then
        utils.warn(('Build failed in %s. Run %s there to retry.\n%s'):format(
            dir, table.concat(cmd, ' '), ok and result.stderr or result
        ))
    end
end

utils.autocmd('PackChanged', {
    callback = function(ev)
        local data = ev.data
        if data.kind == 'delete' then return end
        local name = data.spec.name
        if name == 'telescope-fzf-native.nvim' then
            build(data.path, { 'make' })
        elseif name == 'markdown-preview.nvim' then
            build(data.path .. '/app', {
                'npm', 'install', '--ignore-scripts', '--no-package-lock', '--no-audit', '--no-fund',
            })
        elseif name == 'nvim-treesitter' and data.kind == 'update' then
            require('nvim-treesitter').update()
        end
    end,
})

-- Packages
local function gh(repo, version, name)
    return { src = 'https://github.com/' .. repo, version = version, name = name }
end

vim.pack.add({
    gh('nvim-lua/plenary.nvim'),
    gh('nvim-neotest/nvim-nio'),
    gh('nvim-tree/nvim-web-devicons'),
    gh('catppuccin/nvim', nil, 'catppuccin'),
    gh('itchyny/lightline.vim'),
    gh('romgrk/barbar.nvim'),
    gh('folke/which-key.nvim'),
    gh('folke/flash.nvim'),
    gh('mbbill/undotree'),
    gh('rmagatti/auto-session'),
    gh('nvim-mini/mini.nvim'),
    gh('windwp/nvim-autopairs'),
    gh('gelguy/wilder.nvim'),
    gh('stevearc/oil.nvim'),
    gh('ThePrimeagen/harpoon', 'harpoon2'),
    gh('iamcco/markdown-preview.nvim'),
    gh('lewis6991/gitsigns.nvim'),
    gh('kdheepak/lazygit.nvim'),
    gh('tpope/vim-fugitive'),
    gh('akinsho/git-conflict.nvim'),
    gh('ThePrimeagen/git-worktree.nvim'),
    gh('nvim-telescope/telescope.nvim'),
    gh('nvim-telescope/telescope-fzf-native.nvim'),
    gh('nvim-telescope/telescope-file-browser.nvim'),
    gh('nvim-telescope/telescope-ui-select.nvim'),
    gh('nvim-treesitter/nvim-treesitter', 'main'),
    gh('nvim-treesitter/nvim-treesitter-context'),
    gh('HiPhish/rainbow-delimiters.nvim'),
    gh('towolf/vim-helm'),
    gh('saghen/blink.cmp', vim.version.range('1.*')),
    gh('mason-org/mason.nvim'),
    gh('mason-org/mason-lspconfig.nvim'),
    gh('WhoIsSethDaniel/mason-tool-installer.nvim'),
    gh('neovim/nvim-lspconfig'),
    gh('mrcjkb/rustaceanvim'),
    gh('jmbuhr/otter.nvim'),
    gh('nvimdev/lspsaga.nvim'),
    gh('mfussenegger/nvim-lint'),
    gh('nvimtools/none-ls.nvim'),
    gh('mfussenegger/nvim-dap'),
    gh('theHamsta/nvim-dap-virtual-text'),
    gh('leoluz/nvim-dap-go'),
    gh('rcarriga/nvim-dap-ui'),
    gh('nvim-neotest/neotest'),
    gh('fredrikaverpil/neotest-golang'),
    gh('rcasia/neotest-java'),
    gh('rouge8/neotest-rust'),
}, { confirm = false })
if config.enable_jdtls then
    vim.pack.add({ gh('mfussenegger/nvim-jdtls') }, { confirm = false })
end
