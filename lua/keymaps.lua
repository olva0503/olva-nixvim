local map = require('utils').map

map('L', '$', 'End of line', { 'n', 'v' })
map('H', '^', 'First non-blank character', { 'n', 'v' })
map('<C-s>', '<Cmd>write<CR>', 'Save buffer')
map('<C-[>', '<Esc>', 'Leave insert mode', 'i')

map('<leader>uid', function()
    -- Generate a UUIDv4 using libuv on all platforms.
    local bytes = { vim.uv.random(16):byte(1, 16) }
    bytes[7] = bytes[7] % 16 + 64
    bytes[9] = bytes[9] % 64 + 128
    for i, byte in ipairs(bytes) do
        bytes[i] = string.format('%02x', byte)
    end
    local uuid = table.concat(bytes):gsub('^(........)(....)(....)(....)', '%1-%2-%3-%4-')
    vim.api.nvim_put({ uuid }, 'c', true, true)
end, 'Put UUID')
