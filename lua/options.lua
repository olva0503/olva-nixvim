vim.g.mapleader = ' '
vim.g.maplocalleader = ' '
vim.g.barbar_auto_setup = false
vim.g.mkdp_theme = 'light'
vim.g.lightline = {
    active = {
        left = { { 'mode', 'paste' }, { 'readonly', 'filename', 'modified', 'gitbranch' } },
        right = { { 'lineinfo' }, { 'percent' }, { 'fileformat', 'fileencoding', 'filetype' } },
    },
    component_function = { gitbranch = 'FugitiveHead' },
}

-- Editor defaults
local options = {
    clipboard = 'unnamedplus',
    updatetime = 10,
    completeopt = 'menu,menuone,noselect',
    number = true,
    relativenumber = true,
    wrap = true,
    cursorline = true,
    smartindent = true,
    swapfile = false,
    breakindent = true,
    undofile = true,
    incsearch = true,
    ignorecase = true,
    colorcolumn = '135',
    tabstop = 4,
    shiftwidth = 4,
    expandtab = true,
    foldcolumn = '0',
    autoindent = true,
    foldlevel = 99,
    hlsearch = true,
    foldlevelstart = 99,
    foldenable = true,
    scrolloff = 8,
    list = true,
    spell = true,
    spelllang = 'en_us',
    spelloptions = 'camel',
}
for name, value in pairs(options) do
    vim.opt[name] = value
end
vim.diagnostic.config({ virtual_lines = { current_line = true }, virtual_text = false })
