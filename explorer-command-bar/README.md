# Fork notes

`explorer-command-bar.wh.cpp` is my local fork of <https://windhawk.net/mods/explorer-command-bar>

Currently the mod adds internal commands for extra-large, large, medium, and small icon views. Maybe the [author](https://github.com/DanRotaru) will accept my [PR](https://github.com/DanRotaru/windhawk-mods/pull/14). (At the time I thought it better to submit a PR rather than asking for a feature).

## Note to self

Sending keystrokes from buttons for `Ctrl+Shift+1`, `Ctrl+Shift+2` etc was problematic, i.e. the focus moved to the Command Bar and selecting the File Pane with Powershell is brittle and likely to break in a future Cumulative Update. Adding internal commands seemed more robust. We'll see what the author says.

# Button Notes

The folder [command bar buttons](./command%20bar%20buttons/) contains a sub-folder for each `single button` configuration where the button is not a simple command or otherwise non-obvious when future me is wanting to remind myself. Powershell scripts contain configuration notes in the comments at the top of the file.

## File Explorer default button images
Most button images are found in `C:\Windows\SystemApps\MicrosoftWindows.Client.FileExp_cw5n1h2txyewy\FileExplorerExtensions\Assets\images\contrast-standard\theme-light`.


Convert from `.svg` to `.ico` at [convertico.com](https://convertico.com/image-to-ico/) and select "All sizes". My preference is to save as `.ico` files so that I don't get surprises when Microsoft change the look of File Explorer again.

For fooling around with `.svg` files I've been using [Inkscape](https://inkscape.org/).

## Button spacing

By default File Explorer Command Bar Buttons are widely spaced for fat-fingers using touch screens with no supported way to reduce the wasted space. `explorer-command-bar` can set the spacing to 0 pixels but that doesn't help much because the AppBarButton rectangle is 40x48 which is just way too big for 24x24 icons.

It is simplest to use [Windows 11 File Explorer Styler](https://windhawk.net/mods/windows-11-file-explorer-styler) to reduce the width of the AppBarButton rectangle, see the [notes](../windows-11-file-explorer-styler/README.md).

# Other Icons

The folder [other icons](./other%20icons/) is just a collection of converted or created icons that look a little nicer than the [Segoe Fluent](https://learn.microsoft.com/en-us/windows/apps/design/iconography/segoe-fluent-icons-font) glyphs, generally preserving the look but with a touch more colour.

# Identifying File Explorer control elements

<https://ramensoftware.com/uwpspy>

See also: Notes in [Windows 11 File Explorer Styler](https://windhawk.net/mods/windows-11-file-explorer-styler) mod