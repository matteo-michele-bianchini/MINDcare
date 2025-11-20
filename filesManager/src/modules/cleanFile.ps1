param(
    [Parameter(Mandatory = $True, Position = 0, ValueFromPipeline = $false)]
    [System.String]
    $InputFilePath,

    [Parameter(Mandatory = $True, Position = 0, ValueFromPipeline = $false)]
    [System.String]
    $OutputFilePath
)

& (".\modules\logger.ps1") -InputString "Vea Import Creation" "medium"

& (".\modules\logger.ps1") -InputString "Cleaning file:`t`t`t$($InputFilePath)"

$CsvImportFile = Import-Csv $InputFilePath

$rowsNumber = $($CsvImportFile | measure-object).count
$rowsExecutedCounter = 1

$headers = @('CADMetadata/Numero documento', 'CADMetadata/Titolo', 'CADMetadata/Title', 'CADMetadata/Revisione')
		
Foreach ($header in $headers) {
    $CsvImportFile | Add-Member -MemberType NoteProperty -Name $header -Value $null
}

$CsvImportFile | ForEach-Object {
    $newName = & (".\modules\cleanComponentName.ps1") -InputString $_.Name
    
    $completedPercentage = [math]::round($rowsExecutedCounter / $rowsNumber * 100, 0)

    Write-Progress -Activity "Cleaning rows" -Status "$rowsExecutedCounter/$rowsNumber ($completedPercentage%) - Current row: $newName" -PercentComplete $completedPercentage

    $_."New name (blank will not rename)" = $newName
    $_."CADMetadata/Numero documento" = $newName
    $_."CADMetadata/Revisione" = 0

    $rowsExecutedCounter++

    $_
} | Export-Csv $OutputFilePath -NoTypeInformation -UseQuotes Never -Delimiter '|'

