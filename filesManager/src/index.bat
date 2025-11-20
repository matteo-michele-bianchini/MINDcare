SET scriptPath=%~dp0

pwsh.exe -noprofile -nologo -command "& {%scriptPath%index.ps1 %*}"

pause