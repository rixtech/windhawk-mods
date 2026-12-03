# For use with Explorer Command Bar Windhawk mod (https://windhawk.net/mods/explorer-command-bar)
#
# Sends Ctrl+Y (Redo) to file or folder pane
#
# Type: Single button
# Name: Redo
# Command: powershell.exe
# Parameters: -ExecutionPolicy Bypass -NoProfile -File "C:\belfry\windhawk\ecb-redo.ps1"
# Window style: Hidden
# Icon: C:\icons\windows.redo.ico

Add-Type -AssemblyName System.Windows.Forms
[System.Windows.Forms.SendKeys]::SendWait("^{y}")