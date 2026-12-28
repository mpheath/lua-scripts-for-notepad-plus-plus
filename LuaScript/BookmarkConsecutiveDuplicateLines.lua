-- about: Bookmark consecutive duplicate lines.
---
-- Lines with only space will not be bookmarked.
-- A case-sensitive string comparison is done
-- which includes the original EOL.
--
-- Consecutive compares the previous line with
-- the next line so consumes very little memory.
--
-- The line range can be a selection.


do
    local title = 'BookmarkConsecutiveDuplicateLines'
    local bookmark = 20
    local mask = 1 << bookmark

    -- Ensure no bookmarks are set.
    if editor:MarkerNext(0, mask) ~= -1 then
        npp.WriteError(title .. ': Bookmarks already exist')
        return
    end

    -- Get the start line and the end line.
    local startLine = editor:LineFromPosition(editor.SelectionStart)
    local endLine = editor:LineFromPosition(editor.SelectionEnd)

    if startLine == endLine then
        startLine = 0
        endLine = editor.LineCount - 1
    end

    -- Process each line.
    local prev = editor:GetLine(startLine)

    for line = startLine + 1, endLine do
        local text = editor:GetLine(line)

        if not text then
            break
        end

        if text == prev then
            if string.match(text, '%S')
            and string.match(prev, '%S') then
                editor:MarkerAdd(line, bookmark)
            end
        end

        prev = text
    end
end
