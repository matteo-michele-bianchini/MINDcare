Clear-Host

$currentLocation = $pwd.path

Set-Location "$PSScriptRoot\..\src"

Invoke-Pester ..\test\importCreator.Tests.ps1

Set-Location $currentLocation
