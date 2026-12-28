-- about: Print each margin type and width.
---
-- Enumerates the margins to get the information.
-- Comments are based on the default Notepad++ margins.


do
    npp.ClearConsole()

    -- Margin type constant names.
    local types = {'SC_MARGIN_SYMBOL',
                   'SC_MARGIN_NUMBER',
                   'SC_MARGIN_BACK',
                   'SC_MARGIN_FORE',
                   'SC_MARGIN_TEXT',
                   'SC_MARGIN_RTEXT',
                   'SC_MARGIN_COLOUR'}

    -- Comments to describe each margin.
    local comments = {'line numbers',
                      'bookmarks',
                      'changes',
                      'folds'}

    for i = 0, editor.Margins - 1 do
        local marginType = editor.MarginTypeN[i]
        local marginWidth = editor.MarginWidthN[i]

        print("comment:", comments[i + 1] or '...')
        print("marginType:", marginType, types[marginType + 1])
        print("marginWidth:", marginWidth)
        print()
    end
end
