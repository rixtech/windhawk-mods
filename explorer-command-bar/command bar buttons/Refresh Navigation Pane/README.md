The tabs in Windows 11 File Explorer are great, but the Navigation Pane gets ugly if several tabs are open and Compact Mode is enabled.

![Navigation Bar squished](./nav-pane-goes-silly.png)

The batch file used for assignment to an OpenShell Classic Explorer Bar works without changes for Explorer Command Bar.

<!-- 
  The trailing slashes below are markdown newlines
  Don't paste them into the toolbar button configuration 
-->

Type: Single button \
Name: Refresh Navigation Page \
Command: %SystemDrive%\belfry\toggle-explorer-compact-view.bat \
Window style: Hidden \
Icon: C:\icons\windows.compactmode.ico