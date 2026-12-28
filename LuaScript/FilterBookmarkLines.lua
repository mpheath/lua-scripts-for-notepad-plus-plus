-- about: Show only lines with bookmarks.
---
-- State is lost if switch tabs. Use `FilterRestoreLines`
-- to show all lines and restore contracted folds.


if not GlobalSettings then
    GlobalSettings = {}
end


local function getBookmarkLines()
    -- Use editor:MarkerNext() to find bookmark markers.

    local bookmark = 20
    local mask = 1 << bookmark
    local lines = {}
    local marked = editor:MarkerNext(0, mask)

    while marked ~= -1 do
        table.insert(lines, marked)
        marked = editor:MarkerNext(marked + 1, mask)
    end

    return lines
end


local function getContractedFolds()
    -- Get contracted folds and insert into Buffer table.

    local folds = {}
    local folded = editor:ContractedFoldNext(0)

    while folded ~= -1 do
        table.insert(folds, folded)
        folded = editor:ContractedFoldNext(folded + 1)
    end

    GlobalSettings['contracted_folds'] = folds
end


local function groupConsecutive(seq)
    -- Get consecutive line pairs for editor:ShowLines().

    local paired = {}
    local i = 1

    while i <= #seq do
        local j = i

        while j < #seq and seq[j + 1] == seq[j] + 1 do
            j = j + 1
        end

        table.insert(paired, {seq[i], seq[j]})
        i = j + 1
    end

    return paired
end


local function showLines(lines)
    -- Save and expand folds, hide all lines then show certain lines.

    if not GlobalSettings['contracted_folds'] then
        getContractedFolds()
    end

    if GlobalSettings['contracted_folds'] then
        editor:FoldAll(SC_FOLDACTION_EXPAND)
    end

    editor:HideLines(0, editor.LineCount - 1)
    local paired = groupConsecutive(lines)

    for _, seq in ipairs(paired) do
        editor:ShowLines(seq[1], seq[2])
    end
end


do
    -- Filter bookmark lines.

    local title = 'FilterBookmarkLines'
    local lines = getBookmarkLines()

    if #lines > 0 then
        if editor.CurrentPos ~= editor.Length then
            local line = editor:LineFromPosition(editor.CurrentPos)
            local col = editor.Column[editor.CurrentPos]
            GlobalSettings['line_filter_saved'] = {line, col}
        end

        showLines(lines)

        if GlobalSettings['toggle_view'] then
            npp:HideMenu(true)
            npp:HideTabBar(true)
            npp:HideToolBar(true)
        end
    else
        npp.WriteError(title .. ': No lines found')
    end
end
