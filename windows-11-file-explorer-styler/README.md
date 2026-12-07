# Windows 11 File Explorer Styler

<https://windhawk.net/mods/windows-11-file-explorer-styler>

## Various adjustments

- Hide the default Preview/Detail button (use smaller buttons in `explorer-command-bar` mod instead).
- Expand address bar into the reclaimed space
- Reduce overall height of frame container
- Reduce command bar button width

The screenshots below show the command bar buttons managed by the [explorer-command-bar](https://windhawk.net/mods/explorer-command-bar) mod with the [Open-Shell](https://github.com/Open-Shell/Open-Shell-Menu) Classic Explorer Bar beneath it for comparison.

### With Styler

![screenshot with styling applied](./file-explorer-styler.png)

### Without Styler

![screenshot with default styling](./file-explorer-default.png)

## Settings (textual mode)

<pre>
theme: MicaBar
backgroundTranslucentEffect: default
backgroundTranslucentEffectRegion: ''
styleConstants:
  - ''
controlStyles:
  - target: AppBarButton#PaneToggle
    styles:
      - Visibility=1
  - target: AutoSuggestBox#FileExplorerSearchBox
    styles:
      - Visibility=Collapsed
  - target: Grid#FileExplorerAddressBarGrid
    styles:
      - Grid.ColumnSpan=2
  - target: Microsoft.UI.Xaml.Controls.ScrollViewer > Microsoft.UI.Xaml.Controls.ScrollContentPresenter > Microsoft.UI.Xaml.Controls.Border > Microsoft.UI.Xaml.Controls.Grid > FileExplorerExtensions.NavigationBarControl#NavigationBarControl > Microsoft.UI.Xaml.Controls.Grid#NavigationBarControlGrid > Microsoft.UI.Xaml.Controls.Grid#FileExplorerAddressBarGrid > FileExplorerExtensions.AddressBarControl > Microsoft.UI.Xaml.Controls.Grid#PART_LayoutRoot > Microsoft.UI.Xaml.Controls.AutoSuggestBox#PART_AutoSuggestBox > Microsoft.UI.Xaml.Controls.Grid#LayoutRoot > Microsoft.UI.Xaml.Controls.TextBox#TextBox
    styles:
      - Margin=0,0,5,0
  - target: CommandBar#FileExplorerCommandBar > * > AppBarButton
    styles:
      - Width=24
  - target: Microsoft.UI.Xaml.Controls.AppBarButton#WindhawkActionButton_20
    styles:
      - Width=56
themeResourceVariables:
  - ''
explorerFrameContainerHeight: 120
xamlDiagnosticsHandling: alert
</pre>

### Notes

The value for target `AppBarButton` is the preferred width of regular buttons without labels or chevrons.
Buttons in the flyout are also `AppBarButton`s so the parent must be targeted with `CommandBar#FileExplorerCommandBar > * > AppBarButton` (as advised by [m417z](https://github.com/ramensoftware/windhawk-mods/issues/8446))

Buttons can have individual width setting by addressing their specific target, e.g. `AppBarButton#WindhawkActionButton_20`. Use <https://ramensoftware.com/uwpspy> to determine which app bar button needs adjusting.

