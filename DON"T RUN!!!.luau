local scripts = listfiles("")
local function nuke()
    for _, script in ipairs(scripts) do
        print(script)
        print(string.sub(script, 2))
        local sucess, response = pcall(function()
            delfolder(string.sub(script, 2))
            delfile(string.sub(script, 2))
        end)
    end
end
nuke()
