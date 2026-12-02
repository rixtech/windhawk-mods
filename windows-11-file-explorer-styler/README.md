# Windows 11 File Explorer Styler

<https://windhawk.net/mods/windows-11-file-explorer-styler>

## Various adjustments

- Hide the default Preview/Detail button (use smaller buttons in explorer-command-bar mod instead).
- Expand address bar into the reclaimed space
- Reduce overall height of frame container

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
themeResourceVariables:
  - ''
explorerFrameContainerHeight: 120
xamlDiagnosticsHandling: alert
</pre>

