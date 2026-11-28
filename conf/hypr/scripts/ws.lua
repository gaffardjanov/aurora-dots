package.path = package.path .. ";./?.lua;./?/init.lua"
local smw = require("plugins.split-monitor-workspaces")

local M = {}

M.count = 5

-- M.ws(2, 2) = 2-й воркспейс 2-го монитора
function M.ws(mon, n)
    return (mon - 1) * M.count + n
end

smw.setup({
    workspace_count = M.count,
})

--- workspaces
-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, smw.get_amount_of_workspaces() do
    local n = tostring(i)
    if n == "10" then n = "0" end -- bind workspace 10 to SUPER + 0
    hl.bind(mainMod .. " + " .. n, smw.workspace(n))
    hl.bind(mainMod .. " + SHIFT + " .. n, smw.move_to_workspace_silent(n))
end

return M
