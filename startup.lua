-- Startup script
-- Changes will take effect once Notepad++ is restarted


do
    -- If toggle_view set to true, then the
    -- menu, toolbar and tabbar may hide or show
    -- if a script does this action.
    -- Use Alt key to show the menu for access.
    -- The state will restore with FilterRestoreLines.
    GlobalSettings = {['toggle_view'] = false}

    -- Insert filename and hotkey values to update.
    local values = {
        {'BookmarkConsecutiveDuplicateLines', ''},
        {'BookmarkDuplicateLines', ''},
        {'CopyWithAsciiReplacements', ''},
        {'FilterBookmarkLines', ''},
        {'FilterChangeLines', ''},
        {'FilterRestoreLines', ''},
        {'FilterSelectLines', ''},
        {'MoveCaretsToEnd', ''},
        {'MoveCaretsToIndent', ''},
        {'MoveCaretsToStart', ''},
        {'PrintLuaInfo', ''},
        {'PrintMarginInfo', ''},
        {'PrintSelectionInfo', ''},
        {'PrintStylesByChar', ''},
        {'PrintStylesByRange', ''},
        {'ToggleSelectionMode', ''}}

    -- Set testing to true if developing new scripts.
    local testing = false
    local configDir = npp:GetPluginsConfigDir()

    if testing then
        -- Load on demand so editor does not need restart.
        for _, v in ipairs(values) do
            npp.AddShortcut(v[1], v[2], function()
                local f, e = loadfile(configDir .. '\\LuaScript\\' ..
                                      v[1] .. '.lua')
                if f then
                    f()
                else
                    npp.WriteError(e)
                end
            end)
        end
    else
        -- Load on startup.
        for _, v in ipairs(values) do
            local f, e = loadfile(configDir .. '\\LuaScript\\' ..
                                  v[1] .. '.lua')
            if f then
                npp.AddShortcut(v[1], v[2], f)
            else
                npp.WriteError(e)
            end
        end
    end
end
