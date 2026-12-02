Add-Type @'
using System;
using System.Runtime.InteropServices;

public static class ExplorerForegroundWindow
{
    [DllImport("user32.dll")]
    public static extern IntPtr GetForegroundWindow();
}
'@

$foregroundHwnd = [ExplorerForegroundWindow]::GetForegroundWindow().ToInt64()
$shell = New-Object -ComObject Shell.Application
$explorerWindow = $null

foreach ($window in $shell.Windows()) {
    $windowHwnd = [long]$window.HWND
    $exeName = [System.IO.Path]::GetFileName([string]$window.FullName)

    if ($windowHwnd -eq $foregroundHwnd -and $exeName -ieq 'explorer.exe') {
        $explorerWindow = $window
        break
    }
}

if ($null -eq $explorerWindow) {
    throw 'The foreground window is not a File Explorer window.'
}

$view = $explorerWindow.Document
$items = $view.Folder.Items()
$itemCount = [int]$items.Count

if ($itemCount -gt 0) {
    $view.SelectItem($items.Item(0), 5) # 1 (select) + 4 (deselect others)

    for ($i = 1; $i -lt $itemCount; $i++) {
        $view.SelectItem($items.Item($i), 1)
    }
}