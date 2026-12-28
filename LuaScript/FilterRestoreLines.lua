-- about: Show all lines and restore contracted folds.
---
-- Use after `FilterBookmarkLines`, `FilterChangeLines`
-- or `FilterSelectLines` has changed the view.


if not GlobalSettings then
    GlobalSettings = {}
end


do
    -- Filter restore lines.

    local saved

    if not editor.CaretLineVisible then
        if editor.CurrentPos == editor.Length then
            saved = GlobalSettings['line_filter_saved']
        end
    end

    GlobalSettings['line_filter_saved'] = nil
    editor:ShowLines(0, editor.LineCount - 1)
    local folds = GlobalSettings['contracted_folds']

    if folds then
        for _, line in ipairs(folds) do
            editor:FoldLine(line, SC_FOLDACTION_CONTRACT)
        end

        GlobalSettings['contracted_folds'] = nil
    end

    if saved then
        if type(saved) == 'table' and #saved == 2 then
            local pos = editor:PositionFromLine(saved[1])
            pos = pos + saved[2]
            editor:GotoPos(pos)
        end
    end

    editor:ScrollCaret()

    if GlobalSettings['toggle_view'] then
        npp:HideMenu(false)
        npp:HideTabBar(false)
        npp:HideToolBar(false)
    end
end
