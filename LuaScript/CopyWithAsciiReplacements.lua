-- about: Copy selected text with unicode symbols converted to ASCII.
---
-- Uses a map to convert recognized utf-8 characters to ASCII.


local map = {
    ['\u{00AB}'] = '"',    -- Left-pointing double angle quotation mark
    ['\u{00AD}'] = '-',    -- Soft hyphen
    ['\u{00B4}'] = "'",    -- Acute accent
    ['\u{00BB}'] = '"',    -- Right-pointing double angle quotation mark
    ['\u{00F7}'] = '/',    -- Division sign
    ['\u{01C0}'] = '|',    -- Latin letter dental click
    ['\u{01C3}'] = '!',    -- Latin letter retroflex click
    ['\u{02B9}'] = "'",    -- Modifier letter prime
    ['\u{02BA}'] = '"',    -- Modifier letter double prime
    ['\u{02BC}'] = "'",    -- Modifier letter apostrophe
    ['\u{02C4}'] = '^',    -- Modifier letter up arrowhead
    ['\u{02C6}'] = '^',    -- Modifier letter circumflex accent
    ['\u{02C8}'] = "'",    -- Modifier letter vertical line
    ['\u{02CB}'] = '`',    -- Modifier letter grave accent
    ['\u{02CD}'] = '_',    -- Modifier letter low macron
    ['\u{02DC}'] = '~',    -- Small tilde
    ['\u{0300}'] = '`',    -- Combining grave accent
    ['\u{0301}'] = "'",    -- Combining acute accent
    ['\u{0302}'] = '^',    -- Combining circumflex accent
    ['\u{0303}'] = '~',    -- Combining tilde
    ['\u{030B}'] = '"',    -- Combining double acute accent
    ['\u{030E}'] = '"',    -- Combining double vertical line above
    ['\u{0331}'] = '_',    -- Combining macron below
    ['\u{0332}'] = '_',    -- Combining low line
    ['\u{0338}'] = '/',    -- Combining long solidus overlay
    ['\u{0589}'] = ':',    -- Armenian full stop
    ['\u{05C0}'] = '|',    -- Hebrew punctuation paseq
    ['\u{05C3}'] = ':',    -- Hebrew punctuation sof pasuq
    ['\u{066A}'] = '%',    -- Arabic percent sign
    ['\u{066D}'] = '*',    -- Arabic five pointed star
    ['\u{200B}'] = '',     -- Zero width space
    ['\u{2010}'] = '-',    -- Hyphen
    ['\u{2011}'] = '-',    -- Non-breaking hyphen
    ['\u{2012}'] = '-',    -- Figure dash
    ['\u{2013}'] = '-',    -- En dash
    ['\u{2014}'] = '-',    -- Em dash
    ['\u{2015}'] = '--',   -- Horizontal bar
    ['\u{2016}'] = '||',   -- Double vertical line
    ['\u{2017}'] = '_',    -- Double low line
    ['\u{2018}'] = "'",    -- Left single quotation mark
    ['\u{2019}'] = "'",    -- Right single quotation mark
    ['\u{201A}'] = ',',    -- Single low-9 quotation mark
    ['\u{201B}'] = "'",    -- Single high-reversed-9 quotation mark
    ['\u{201C}'] = '"',    -- Left double quotation mark
    ['\u{201D}'] = '"',    -- Right double quotation mark
    ['\u{201E}'] = '"',    -- Double low-9 quotation mark
    ['\u{201F}'] = '"',    -- Double high-reversed-9 quotation mark
    ['\u{2032}'] = "'",    -- Prime
    ['\u{2033}'] = '"',    -- Double prime
    ['\u{2034}'] = "'''",  -- Triple prime
    ['\u{2035}'] = '`',    -- Reversed prime
    ['\u{2036}'] = '"',    -- Reversed double prime
    ['\u{2037}'] = "'''",  -- Reversed triple prime
    ['\u{2038}'] = '^',    -- Caret
    ['\u{2039}'] = '<',    -- Single left-pointing angle quotation mark
    ['\u{203A}'] = '>',    -- Single right-pointing angle quotation mark
    ['\u{203D}'] = '?',    -- Interrobang
    ['\u{2044}'] = '/',    -- Fraction slash
    ['\u{204E}'] = '*',    -- Low asterisk
    ['\u{2052}'] = '%',    -- Commercial minus sign
    ['\u{2053}'] = '~',    -- Swung dash
    ['\u{2060}'] = '',     -- Word joiner
    ['\u{20E5}'] = '\\',   -- Combining reverse solidus overlay
    ['\u{2212}'] = '-',    -- Minus sign
    ['\u{2215}'] = '/',    -- Division slash
    ['\u{2216}'] = '\\',   -- Set minus
    ['\u{2217}'] = '*',    -- Asterisk operator
    ['\u{2223}'] = '|',    -- Divides
    ['\u{2236}'] = ':',    -- Ratio
    ['\u{223C}'] = '~',    -- Tilde operator
    ['\u{2264}'] = '<=',   -- Less-than or equal to
    ['\u{2265}'] = '>=',   -- Greater-than or equal to
    ['\u{2266}'] = '<=',   -- Less-than over equal to
    ['\u{2267}'] = '>=',   -- Greater-than over equal to
    ['\u{2303}'] = '^',    -- Up arrowhead
    ['\u{2329}'] = '<',    -- Left-pointing angle bracket
    ['\u{232A}'] = '>',    -- Right-pointing angle bracket
    ['\u{266F}'] = '#',    -- Music sharp sign
    ['\u{2731}'] = '*',    -- Heavy asterisk
    ['\u{2758}'] = '|',    -- Light vertical bar
    ['\u{2762}'] = '!',    -- Heavy exclamation mark ornament
    ['\u{27E6}'] = '[',    -- Mathematical left white square bracket
    ['\u{27E8}'] = '<',    -- Mathematical left angle bracket
    ['\u{27E9}'] = '>',    -- Mathematical right angle bracket
    ['\u{2983}'] = '{',    -- Left white curly bracket
    ['\u{2984}'] = '}',    -- Right white curly bracket
    ['\u{3003}'] = '"',    -- Ditto mark
    ['\u{3008}'] = '<',    -- Left angle bracket
    ['\u{3009}'] = '>',    -- Right angle bracket
    ['\u{301B}'] = ']',    -- Right white square bracket
    ['\u{301C}'] = '~',    -- Wave dash
    ['\u{301D}'] = '"',    -- Reversed double prime quotation mark
    ['\u{301E}'] = '"',    -- Double prime quotation mark
    ['\u{FEFF}'] = '',     -- Zero width no-break space

    -- More symbols.
    ['\u{00A0}'] = ' ',    -- No-break space
    ['\u{00A9}'] = '(c)',  -- Copyright symbol
    ['\u{00AE}'] = '(r)',  -- Registered trademark symbol
    ['\u{2007}'] = ' ',    -- Figure space
    ['\u{2026}'] = '...',  -- Horizontal ellipsis
    ['\u{202F}'] = ' ',    -- Narrow no-break space
}


do
    local title = 'CopyWithAsciiReplacements'

    -- Get selected text.
    local text = editor:GetSelText()

    if not text then
        editor:CopyText('')
        npp.WriteError(title .. ': No text selected')
        return
    end

    -- Replace using a character table.
    text = string.gsub(text, utf8.charpattern, map)
    editor:CopyText(text)
end
