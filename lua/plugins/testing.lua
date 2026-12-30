local map = require('utils').map

local neotest = require('neotest')
neotest.setup({
    adapters = {
        require('neotest-golang')({ dap_mode = 'dap-go' }),
        require('neotest-java')({ junit_jar = vim.env.JUNIT_JAR }),
        require('neotest-rust')({ dap_adapter = 'codelldb', args = { '--no-capture' } }),
    },
    log_level = vim.log.levels.DEBUG,
    diagnostic = { severity = vim.diagnostic.severity.INFO },
    output = { enabled = true },
    output_panel = { enabled = true, open = 'botright split | resize 15' },
    quickfix = { enabled = false },
})

map('<leader>tt', function() neotest.run.run(vim.fn.expand('%')) end, 'Run file')
map('<leader>tT', function() neotest.run.run(vim.uv.cwd()) end, 'Run all tests')
map('<leader>tr', function() neotest.run.run() end, 'Run nearest test')
map('<leader>td', function() neotest.run.run({ strategy = 'dap' }) end, 'Debug nearest test')
map('<leader>ts', neotest.summary.toggle, 'Toggle test summary')
map('<leader>to', function() neotest.output.open({ enter = true, auto_close = true }) end, 'Test output')
map('<leader>tO', neotest.output_panel.toggle, 'Toggle test output panel')
map('<leader>tS', neotest.run.stop, 'Stop test')
