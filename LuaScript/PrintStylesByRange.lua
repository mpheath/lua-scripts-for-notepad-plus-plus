-- about: Print Style IDs for the current document.
---
-- The text range can be a selection.


do
    local prevId = -1
    local text = ''
    local startPos = 0
    local endPos = editor.Length

    -- Set to selection positions.
    if editor.SelectionEnd > editor.SelectionStart then
        startPos = editor.SelectionStart
        endPos = editor.SelectionEnd
    end

    -- Process each character.
    while startPos < endPos do
        local afterPos = editor:PositionAfter(startPos)
        local character = editor:textrange(startPos, afterPos)
        local styleId = editor.StyleAt[startPos]

        if styleId < 0 then
            styleId = styleId + 256
        end

        if styleId ~= prevId then
            text = text .. '{' .. tostring(styleId) .. '}'
        end

        text = text .. character
        prevId = styleId
        startPos = afterPos
    end

    -- Output the reformatted text.
    if text ~= '' then
        npp.ClearConsole()
        print(text)
    end
end
