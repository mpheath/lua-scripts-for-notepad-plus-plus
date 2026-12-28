-- about: Print basic information for the current Lua environment.


npp.ClearConsole()

-- Basic path info.
do
    local function getScriptPath()
        local info = debug.getinfo(1)

        if info and info.source then
            return string.gsub(info.source, '^@', '')
        end
    end

    local t = {
        {'BufferDir:', npp:GetCurrentDirectory()},
        {'BufferFile:', npp:GetFullCurrentPath()},
        {'ConfigDir:', npp:GetPluginsConfigDir()},
        {'ScriptFile:', getScriptPath()}}

    for _, v1 in ipairs(t) do
        if v1[2] and v1[2] ~= '' then
            print(v1[1], v1[2])
        end
    end
end

-- Search path for libs and dlls.
do
    local t = {
        {'C Package Paths:', package.cpath},
        {'Lua Package Paths:', package.path}}

    for _, v1 in ipairs(t) do
        local paths = {}

        for path in string.gmatch(v1[2], '[^;]+') do
            table.insert(paths, path)
        end

        if #paths > 0 then
            print('\n' .. v1[1])

            for _, v2 in ipairs(paths) do
                print('\t' .. v2)
            end
        end
    end
end

-- GlobalSettings as declared in startup.lua.
if GlobalSettings then
    print('\nGlobalSettings:')

    for k, v in pairs(GlobalSettings) do
        print('', k, v)
    end
end
