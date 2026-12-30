local config = require('config')
local map = require('utils').map

local dap = require('dap')
local dapui = require('dapui')
for name, text in pairs({ DapBreakpoint = '●', DapBreakpointCondition = '●', DapLogPoint = '◆' }) do
    vim.fn.sign_define(name, { text = text, texthl = name })
end
require('dap-go').setup()
require('nvim-dap-virtual-text').setup()
dapui.setup({
    icons = { expanded = '▾', collapsed = '▸', current_frame = '*' },
    controls = {
        icons = {
            pause = '⏸', play = '▶', step_into = '⏎', step_over = '⏭', step_out = '⏮',
            step_back = 'b', run_last = '▶▶', terminate = '⏹', disconnect = '⏏',
        },
    },
})
dap.listeners.after.event_initialized.dapui_config = function() dapui.open() end
dap.listeners.before.event_terminated.dapui_config = function() dapui.close() end
dap.listeners.before.event_exited.dapui_config = function() dapui.close() end

local codelldb = {
    type = 'server',
    port = '${port}',
    executable = {
        command = vim.env.CODELLDB_PATH or 'codelldb',
        args = { '--port', '${port}' },
        detached = not config.windows,
    },
}
dap.adapters.codelldb = codelldb
vim.g.rustaceanvim = { dap = { adapter = codelldb } }
for _, ft in ipairs({ 'c', 'cpp', 'rust' }) do
    dap.configurations[ft] = {
        {
            name = 'Launch executable',
            type = 'codelldb',
            request = 'launch',
            cwd = '${workspaceFolder}',
            program = function()
                return vim.fn.input('Executable: ', vim.fn.getcwd() .. '/', 'file')
            end,
        },
    }
end

map('<leader>dB', function()
    dap.set_breakpoint(vim.fn.input('Breakpoint condition: '))
end, 'Conditional breakpoint')
map('<leader>db', dap.toggle_breakpoint, 'Toggle breakpoint')
map('<leader>dc', dap.continue, 'Continue')
map('<leader>da', function()
    dap.continue({
        before = function(config)
            local copy = vim.deepcopy(config)
            copy.args = require('dap.utils').splitstr(vim.fn.input('Arguments: '))
            return copy
        end,
    })
end, 'Run with arguments')
map('<leader>dC', dap.run_to_cursor, 'Run to cursor')
map('<leader>dg', dap.goto_, 'Go to line without executing')
map('<leader>di', dap.step_into, 'Step into')
map('<leader>dj', dap.down, 'Down')
map('<leader>dk', dap.up, 'Up')
map('<leader>dl', dap.run_last, 'Run last')
map('<leader>do', dap.step_out, 'Step out')
map('<leader>dO', dap.step_over, 'Step over')
map('<leader>dp', dap.pause, 'Pause')
map('<leader>dr', dap.repl.toggle, 'Toggle REPL')
map('<leader>ds', function()
    local session = dap.session()
    print(session and session.config.name or 'No session')
end, 'Session')
map('<leader>dt', dap.terminate, 'Terminate')
map('<leader>du', dapui.toggle, 'Toggle debugger UI')
map('<leader>dw', function() require('dap.ui.widgets').hover() end, 'Debug hover')
map('<leader>de', function() dapui.eval() end, 'Evaluate', { 'n', 'v' })
