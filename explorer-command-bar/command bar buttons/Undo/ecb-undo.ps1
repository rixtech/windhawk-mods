# For use with Explorer Command Bar Windhawk mod (https://windhawk.net/mods/explorer-command-bar)
#
# Sends Ctrl+Z (Undo) to file or folder pane
#
# Type: Single button
# Name: Undo
# Command: powershell.exe
# Parameters: -ExecutionPolicy Bypass -NoProfile -File "C:\belfry\windhawk\ecb-undo.ps1"
# Window style: Hidden
# Icon: C:\icons\windows.undo.ico

Add-Type -AssemblyName System.Windows.Forms
[System.Windows.Forms.SendKeys]::SendWait("^{z}")