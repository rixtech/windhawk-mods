# CopyTo

`Copy To Folder...` and `Move To Folder...` are not shown in Windows 11 File Explorer as they were in Windows 10 and earlier.

They can be added back to the context menu with Registry commands, see <https://www.elevenforum.com/t/add-or-remove-copy-to-folder-and-move-to-folder-context-menu-in-windows-11.1339/>.

Open-Shell Classic Explorer Toolbar supports them irrespective of whether they are exposed in the context menu.

The script [ecb-copy-to.ps1](windows.copyto.ico) here is basic and not very nice. It has a reminder for the next time I am looking at it 😜.

```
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
```

