-- about: Show only lines with select text.
---
-- State is lost if switch tabs. Use `FilterRestoreLines`
-- to show all lines and restore contracted folds.


if not GlobalSettings then
    GlobalSettings = {}
end


local function getSelectLines()
    -- Use editor:match() to find select text.

    local text = editor:GetSelText()
    local lines = {}
    local extraLines = 0

    if not text then
        return lines
    end

    for _ in string.gmatch(text, '\n') do
        extraLines = extraLines + 1
    end

    if extraLines > 0 then
        if string.match(text, '\n$') then
            extraLines = extraLines - 1
        end
    end

    for m in editor:match(text) do
        local line = editor:LineFromPosition(m.pos)
        table.insert(lines, line)

        for i = 1,  extraLines do
            line = line + 1
            table.insert(lines, line)
        end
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
    -- Filter select lines.

    local title = 'FilterSelectLines'
    local lines = getSelectLines()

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
