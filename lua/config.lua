local M = {
    enable_jdtls = false,
    windows = vim.fn.has('win32') == 1,
    interactive = #vim.api.nvim_list_uis() > 0,
}

M.servers = {
    protols = 'protols',
    helm_ls = 'helm_ls',
    elixirls = 'elixir-ls',
    sqls = 'sqls',
    ts_ls = 'typescript-language-server',
    gopls = 'gopls',
    golangci_lint_ls = 'golangci-lint-langserver',
    nixd = 'nixd',
    harper_ls = 'harper-ls',
    clojure_lsp = 'clojure-lsp',
    taplo = 'taplo',
    eslint = 'vscode-eslint-language-server',
    terraformls = 'terraform-ls',
    yamlls = 'yaml-language-server',
    jsonls = 'vscode-json-language-server',
    dockerls = 'docker-langserver',
    lemminx = 'lemminx',
}

if M.enable_jdtls then
    M.servers.jdtls = 'jdtls'
end

return M
