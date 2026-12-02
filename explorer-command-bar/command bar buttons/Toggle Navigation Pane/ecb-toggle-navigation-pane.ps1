# For use with Explorer Command Bar Windhawk mod (https://windhawk.net/mods/explorer-command-bar)
#
# Type: Single button
# Name: Toggle the Navigation Pane
# Command: powershell.exe
# Parameters: -ExecutionPolicy Bypass -NoProfile -File "C:\belfry\windhawk\ecb-toggle-navigation-pane.ps1"
# Window style: Hidden
# Icon: C:\icons\windows.navpane.alt.ico
#
# File Explorer does not have a mnemonic or keyboard accelerator to toggle the Navigation Pane
# Copilot and I had to fool around quite a bit to get this to work.
# 
# Native View button must be enabled for this one to work - grrr!
# Might break in a future Cumulative Update, time will tell

Add-Type -AssemblyName UIAutomationClient
Add-Type -AssemblyName UIAutomationTypes

Add-Type @'
using System;
using System.Runtime.InteropServices;

public static class ExplorerForegroundWindow
{
    [DllImport("user32.dll")]
    public static extern IntPtr GetForegroundWindow();
}
'@

$ErrorLog = Join-Path $env:TEMP 'Toggle-ExplorerNavigationPane-error.txt'

try {
    $hwnd = [ExplorerForegroundWindow]::GetForegroundWindow()
    $explorerRoot = [System.Windows.Automation.AutomationElement]::FromHandle($hwnd)
    $explorerPid = $explorerRoot.Current.ProcessId
    $process = Get-Process -Id $explorerPid

    if ($process.ProcessName -ne 'explorer') {
        throw 'The foreground window is not File Explorer.'
    }

    $desktop = [System.Windows.Automation.AutomationElement]::RootElement

    function Find-UiaElementByName {
        param([string]$Name, [int]$TimeoutMs = 3000)

        $condition = [System.Windows.Automation.PropertyCondition]::new(
            [System.Windows.Automation.AutomationElement]::NameProperty,
            $Name
        )
        $deadline = [DateTime]::UtcNow.AddMilliseconds($TimeoutMs)

        do {
            $element = $explorerRoot.FindFirst(
                [System.Windows.Automation.TreeScope]::Descendants,
                $condition
            )
            if ($null -ne $element) {
                return $element
            }

            # Menus can be exposed as separate popup windows.
            $matches = $desktop.FindAll(
                [System.Windows.Automation.TreeScope]::Descendants,
                $condition
            )
            foreach ($candidate in $matches) {
                if ($candidate.Current.ProcessId -eq $explorerPid) {
                    return $candidate
                }
            }

            Start-Sleep -Milliseconds 100
        } while ([DateTime]::UtcNow -lt $deadline)

        throw "Couldn't find the Explorer UI element '$Name'."
    }

    function Get-UiaPattern {
        param(
            [System.Windows.Automation.AutomationElement]$Element,
            [System.Windows.Automation.AutomationPattern]$Pattern
        )

        $result = $null
        if ($Element.TryGetCurrentPattern($Pattern, [ref]$result)) {
            return $result
        }

        return $null
    }

    function Open-UiaElement {
        param([System.Windows.Automation.AutomationElement]$Element)

        $expand = Get-UiaPattern $Element `
            ([System.Windows.Automation.ExpandCollapsePattern]::Pattern)

        if ($null -ne $expand) {
            if ($expand.Current.ExpandCollapseState -ne
                [System.Windows.Automation.ExpandCollapseState]::Expanded) {
                $expand.Expand()
            }
            return
        }

        $invoke = Get-UiaPattern $Element `
            ([System.Windows.Automation.InvokePattern]::Pattern)

        if ($null -ne $invoke) {
            $invoke.Invoke()
            return
        }

        throw "The UI element '$($Element.Current.Name)' can't be opened."
    }

    $view = Find-UiaElementByName 'View'
    Open-UiaElement $view

    $show = Find-UiaElementByName 'Show'
    Open-UiaElement $show

    $navigationPane = Find-UiaElementByName 'Navigation pane'
    $toggle = Get-UiaPattern $navigationPane `
        ([System.Windows.Automation.TogglePattern]::Pattern)

    if ($null -ne $toggle) {
        $toggle.Toggle()
    }
    else {
        $invoke = Get-UiaPattern $navigationPane `
            ([System.Windows.Automation.InvokePattern]::Pattern)

        if ($null -eq $invoke) {
            throw 'The Navigation pane item has no Toggle or Invoke pattern.'
        }

        $invoke.Invoke()
    }
}
catch {
    $_ | Out-String | Set-Content -LiteralPath $ErrorLog
    throw
}

Start-Sleep -Milliseconds 100
$wshell = New-Object -ComObject WScript.Shell
$wshell.SendKeys('{ESC}{ESC}')
