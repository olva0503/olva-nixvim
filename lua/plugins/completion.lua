require('wilder').setup({ modes = { ':', '/', '?' } })

require('blink.cmp').setup({
    fuzzy = { implementation = 'lua' },
    snippets = { preset = 'default' },
    signature = { enabled = true },
    completion = {
        ghost_text = { enabled = true },
        documentation = { auto_show = true },
    },
    sources = {
        default = { 'lsp', 'path', 'snippets', 'buffer' },
        providers = { lsp = { score_offset = 100 } },
    },
    keymap = {
        ['<C-b>'] = { 'scroll_documentation_up', 'fallback' },
        ['<C-e>'] = { 'hide' },
        ['<C-f>'] = { 'scroll_documentation_down', 'fallback' },
        ['<Tab>'] = { 'select_next', 'fallback' },
        ['<S-Tab>'] = { 'select_prev', 'fallback' },
        ['<Down>'] = { 'select_next', 'fallback' },
        ['<Up>'] = { 'select_prev', 'fallback' },
        ['<C-space>'] = { 'show', 'show_documentation', 'hide_documentation' },
        ['<CR>'] = { 'select_and_accept', 'fallback' },
        ['<C-p>'] = { 'snippet_backward', 'fallback' },
        ['<C-n>'] = { 'snippet_forward', 'fallback' },
    },
})
