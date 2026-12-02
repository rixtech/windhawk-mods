# For use with Explorer Command Bar Windhawk mod (https://windhawk.net/mods/explorer-command-bar)
#
# Sends Alt+Enter for file or folder properties
#
# Type: Single button
# Name: Properties
# Command: powershell.exe
# Parameters: -ExecutionPolicy Bypass -NoProfile -File "C:\belfry\windhawk\ecb-properties.ps1"
# Window style: Hidden
# Icon: C:\icons\windows.properties.ico

Add-Type -AssemblyName System.Windows.Forms
[System.Windows.Forms.SendKeys]::SendWait("%{ENTER}")