echo off
set arg1=%1
set arg2=%2
SET scriptPath=%~dp0

Powershell.exe -noprofile -nologo -command "& {%scriptPath%electroPneumaticalDiagramsTitleMerge.ps1 '%arg1%' '%arg2%'}"