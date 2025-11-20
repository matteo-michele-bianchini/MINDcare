<# 

USAGE EXAMPLE 

Il seguente comando funziona solo se non ci sono spazi nei percorsi:

.\bomCreator.ps1 .\test\Export.xls .\test\DistintaIT-EN.csv .\test\

#>


######################
# INITIAL OPERATIONS #
######################
Clear-Host

$currentLocation = $pwd.path

Set-Location $PSScriptRoot

& (".\modules\preRun.ps1")

$firstFileLocation = $($(resolve-path $args[0]).Path | Split-Path)

$outputFolderPath = "$firstFileLocation\filesManagerOutput"
$tempFolderPath = "$firstFileLocation\filesManagerTemp"

& (".\modules\logger.ps1") -InputString "Output folder path is:`t`t$($outputFolderPath)" "high"

New-Item -ItemType Directory -Force -Path $outputFolderPath | Out-Null

Remove-Item -Recurse -ErrorAction Ignore  $tempFolderPath
New-Item -ItemType Directory -Force -Path $tempFolderPath | Out-Null

# FILE RECOGNITION
$recognizedFiles = Invoke-Expression "& ('fileRecognizer\index.ps1') $args"

# IMPORT CREATION

if (!($null -eq $recognizedFiles.veaExportFilePath) -AND !($null -eq $recognizedFiles.bomFilePath)) {
   
    & (".\importCreator\index.ps1") $recognizedFiles.veaExportFilePath $recognizedFiles.bomFilePath $outputFolderPath $tempFolderPath
    
}

# DIAGRAM TITLES

if (!($null -eq $recognizedFiles.diagramsTitlesIT) -AND !($null -eq $recognizedFiles.diagramsTitlesEN)) {

    $diagramsTitleOutputFilePath = "$($outputFolderPath)\titoli.csv"

    & (".\diagramsTitlesMerge\index.ps1") $recognizedFiles.diagramsTitlesIT  $recognizedFiles.diagramsTitlesEN $diagramsTitleOutputFilePath
}

####################
# FINAL OPERATIONS #
####################

& (".\modules\logger.ps1") -InputString "Process completed!" "medium"

Invoke-Item $outputFolderPath

Remove-Item -Recurse -ErrorAction Ignore  $tempFolderPath

Set-Location $currentLocation