-- about: Print selection information.
---
-- Prints selection mode and number of selections.
-- Prints id number, start pos, end pos and
-- range of text for each selection.


local function console(label, ...)

    local pattern = '%-15s'

    for _ = 1, #{...} do
        pattern = pattern .. '  %-15s'
    end

    local s = string.format(pattern, label .. ':', ...)
    print(s)
end


local function escapeEol(m)

    if m == '\r\n' then
        return '\\r\\n\n'
    elseif m == '\n' then
        return '\\n\n'
    end

    return m
end


do
    npp.ClearConsole()

    print('-- SelectionInfo\n')
    local selCount = editor.Selections

    do
        local selMode = editor.SelectionMode

        local selType = ({'SC_SEL_STREAM',
                          'SC_SEL_RECTANGLE',
                          'SC_SEL_LINES',
                          'SC_SEL_THIN'})[selMode + 1]

        console('selMode', selMode, selType)
        console('selections', selCount)
    end

    print('\n-- Main selection')

    do
        print()

        local startPos = editor.SelectionStart
        console('startPos', startPos)

        local endPos = editor.SelectionEnd
        console('endPos', endPos)

        local text = editor:textrange(startPos, endPos)

        if text then
            console('textLength', string.len(text))
            text = string.gsub(text, '\r?\n', escapeEol)
            console('textRange', '"' .. text .. '"')
        end
    end

    print('\n-- Multiple selections')

    for i = 0, selCount - 1 do
        print()
        console('selectionN', i)

        local startPos = editor.SelectionNStart[i]
        console('startPos', startPos)

        local endPos = editor.SelectionNEnd[i]
        console('endPos', endPos)

        local text = editor:textrange(startPos, endPos)

        if text then
            console('textLength', string.len(text))
            text = string.gsub(text, '\r?\n', escapeEol)
            console('textRange', '"' .. text .. '"')
        end
    end
end
