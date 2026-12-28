-- about: Bookmark duplicate lines.
---
-- Lines with only space will not be bookmarked.
-- A case-sensitive string comparison is done
-- which includes the original EOL.
--
-- Stores unique lines in a table so may
-- consume more memory. Avoid use on large files.
--
-- The line range can be a selection.


do
    local title = 'BookmarkDuplicateLines'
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
    local processed = {}

    for line = startLine, endLine do
        local text = editor:GetLine(line)

        if not text then
            break
        end

        if string.match(text, '%S') then
            if processed[text] then
                editor:MarkerAdd(line, bookmark)
            else
                processed[text] = true
            end
        end
    end
end
