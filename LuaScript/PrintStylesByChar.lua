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
        local ch = editor.CharAt[startPos]

        if ch < 0 then
            ch = ch + 256
        end

        local character = string.char(ch)
        local styleId = editor.StyleAt[startPos]

        if styleId < 0 then
            styleId = styleId + 256
        end

        if styleId ~= prevId then
            text = text .. '{' .. tostring(styleId) .. '}'
        end

        text = text .. character
        prevId = styleId
        startPos = startPos + 1
    end

    -- Output the reformatted text.
    if text ~= '' then
        npp.ClearConsole()
        print(text)
    end
end
