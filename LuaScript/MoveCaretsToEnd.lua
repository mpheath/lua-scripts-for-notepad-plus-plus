-- about: Move carets to line end.
---
-- Make a zero width rectangle selection and then
-- run this script to move the carets to the line end.


do
    local selCount = editor.Selections

    -- Set to stream mode with multiple carets.
    if selCount > 1 then
        if editor.SelectionMode == SC_SEL_RECTANGLE then
            for _ = 0, 1 do
                editor.SelectionMode = SC_SEL_STREAM
            end
        end
    end

    -- Move carets to the line end.
    for i = 0, selCount - 1 do
        local startPos = editor.SelectionNStart[i]
        local line = editor:LineFromPosition(startPos)
        local endPos = editor.LineEndPosition[line]

        editor.SelectionNStart[i] = endPos
        editor.SelectionNEnd[i] = endPos
    end
end
