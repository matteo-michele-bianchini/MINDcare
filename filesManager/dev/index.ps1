Clear-Host

$currentLocation = $pwd.path

Set-Location $PSScriptRoot

& ("..\src\modules\logger.ps1") -InputString "`n`n********`nfilesManager dev routine launched...`n********"

..\src\index.ps1 ..\dev\demo\input\Export.xls ..\dev\demo\input\distinta.csv
Set-Location $currentLocation
