Clear-Host

$currentLocation = $pwd.path

Set-Location "$PSScriptRoot\..\src"

Invoke-Pester ..\test\*

Set-Location $currentLocation