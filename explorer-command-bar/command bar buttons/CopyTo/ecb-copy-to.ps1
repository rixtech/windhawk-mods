# For use with Explorer Command Bar Windhawk mod (https://windhawk.net/mods/explorer-command-bar)
#
# Invokes the Windows 10 (and earlier) "Copy Items" dialogue
#
# --------------------------------------------------------------------------------------
#
# WORK IN PROGRESS
# 
# ONLY WORKS NICELY FOR SINGLE FILE OR FOLDER
# MULTIPLE SELECTIONS INVOKE "COPY ITEMS" FOR EACH ITEM
# MUST RUN AS "NORMAL" STYLE, IF NOT THE "COPY ITEMS" DIALOGUE IS NOT VISIBLE
# REQUIRES REGISTRY UPDATE TO EXPOSE "Copy to Folder..." IN CONTEXT MENU
#
# Just ugly all around really. CopyTo and MoveTo would probably work better
# as internal commands in the mod.
#
# The mod already has the key pieces: GetShellContextMenu gets the menu for
# the active selection, and InvokeShellContextMenuCommand invokes a queried command.
#
# Need to investigate at another time.  
#
# --------------------------------------------------------------------------------------
#
# Type: Single button
# Name: Copy To Folder
# Command: powershell.exe
# Parameters: -STA -ExecutionPolicy Bypass -NoProfile -File "C:\belfry\windhawk\ecb-copy-to.ps1" "%1%"
# Window style: Normal
# Icon: windows.copyto.ico


param([Parameter(Mandatory = $true)][string]$path)
Write-Output "Received parameter: $path"

$shell = New-Object -ComObject Shell.Application

$folder = $shell.Namespace([System.IO.Path]::GetDirectoryName($path))
if (-not $folder) { throw "Couldn't open the parent folder for: $path" }

$item = $folder.ParseName([System.IO.Path]::GetFileName($path))
if (-not $item) { throw "Couldn't find the item: $path" }

# Uncomment for debugging
# Write-Output 'These verbs are exposed in the Context Menu (Shift+F10)'
# $item.Verbs() | ForEach-Object { $_.Name }

$verb = $item.Verbs() |
    Where-Object { $_.Name -match '^Copy To .*folder' } |
    Select-Object -First 1

if (-not $verb) { throw 'Copy To Folder verb not found.' }
$verb.DoIt()