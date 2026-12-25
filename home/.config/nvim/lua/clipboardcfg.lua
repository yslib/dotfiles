local windows = vim.fn.has('win32') == 1
local bin = windows and (vim.env.USERPROFILE .. '\\.cmd\\') or vim.fn.expand('~/.cmd/')

local function command(name)
    local path = bin .. name
    if windows then
        -- Batch files need cmd.exe. Neovim sends the clipboard text on stdin.
        path = path .. '.cmd'
        if vim.fn.filereadable(path) == 1 then
            return { vim.env.COMSPEC or 'cmd.exe', '/d', '/c', path }
        end
    elseif vim.fn.executable(path) == 1 then
        return { path }
    end
end

local copy, paste = command('clipwrite'), command('clipread')
if not copy or not paste then
    return
end

if not windows and vim.trim(vim.fn.system({ copy[1], '--backend' })) == 'osc52' then
    -- Provider subprocesses may have no controlling tty. Send through the UI.
    copy = require('vim.ui.clipboard.osc52').copy('+')
end

vim.g.clipboard = {
    name = 'clipwrite / clipread',
    copy = { ['+'] = copy, ['*'] = copy },
    paste = { ['+'] = paste, ['*'] = paste },
    cache_enabled = 0,
}
