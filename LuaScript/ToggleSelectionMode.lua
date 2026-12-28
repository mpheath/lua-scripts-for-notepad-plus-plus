-- about: Change selection mode with toggling stream and rectangle.
---
-- Notepad++ statusbar `Sel` shows like:
--   `3x0 = 0` for rectangle
--   `3 : 0|3` for stream
-- for a 3 line zero-width selection.


do
    if editor.SelectionMode == SC_SEL_RECTANGLE then
        for _ = 0, 1 do
            editor.SelectionMode = SC_SEL_STREAM
        end
    elseif editor.SelectionMode == SC_SEL_STREAM then
        editor.SelectionMode = SC_SEL_RECTANGLE
    end
end
