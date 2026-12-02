@echo off

rem -- File Explorer compact view goes silly after a few tabs are opened and
rem -- the vertical spacing in the Navigation Pane gets smaller and smaller.
rem
rem -- Run this batch file from and OpenShell Custom Toolbar button or 
rem -- Windhawk Explorer Command Bar button. Toggles compact mode on and off
rem -- to reset the Navigation Pane spacing


reg delete HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced /v UseCompactMode /f >nul
reg add HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced /v UseCompactMode /t REG_DWORD /d 1 >nul
