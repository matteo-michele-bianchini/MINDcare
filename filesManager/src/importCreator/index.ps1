param(
    [Parameter(Mandatory = $True, Position = 0, ValueFromPipeline = $false)]
    [System.String]
    $veaExportFilePath,

    [Parameter(Mandatory = $True, Position = 1, ValueFromPipeline = $false)]
    [System.String]
    $bomFilePath,

    [Parameter(Mandatory = $True, Position = 2, ValueFromPipeline = $false)]
    [System.String]
    $outputFolderPath,

    [Parameter(Mandatory = $True, Position = 3, ValueFromPipeline = $false)]
    [System.String]
    $tempFolderPath
)

$veaExportFilePath_ABSOLUTE = $(resolve-path $veaExportFilePath).Path

$bomFilePath_ABSOLUTE = $(resolve-path $bomFilePath).Path

$veaExportFilename = $($(Split-Path -Path $veaExportFilePath -Leaf))

$CsvVeaExportFilename = $veaExportFilename.Replace('xls', 'csv')

$CsvveaExportFilePath_ABSOLUTE = $tempFolderPath + "\" + $CsvVeaExportFilename

& (".\modules\convertXlsToCsv.ps1") -InputFilePath $veaExportFilePath_ABSOLUTE -OutputFilePath $CsvveaExportFilePath_ABSOLUTE

$VeaTempFilePath = $CsvveaExportFilePath_ABSOLUTE.Replace('Export', 'Temp')
$VeaImportFilePath = $CsvveaExportFilePath_ABSOLUTE.Replace('Export', 'Import')

$VeaImportOutputFilePath = $outputFolderPath + "\" + $veaExportFilename.Replace('Export', 'Import')

& (".\modules\cleanFile.ps1") -InputFilePath $CsvveaExportFilePath_ABSOLUTE -OutputFilePath $VeaTempFilePath

& (".\modules\mergeBom.ps1") -VeaTempFilePath $VeaTempFilePath -bomFilePath $bomFilePath_ABSOLUTE -OutputFilePath $VeaImportFilePath

& (".\modules\convertCsvToXls.ps1") -InputFilePath $VeaImportFilePath -OutputFilePath $VeaImportOutputFilePath
