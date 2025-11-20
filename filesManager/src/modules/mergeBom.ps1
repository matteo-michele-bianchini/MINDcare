param(
    [Parameter(Mandatory = $True, Position = 0, ValueFromPipeline = $false)]
    [System.String]
    $VeaTempFilePath,

    [Parameter(Mandatory = $True, Position = 1, ValueFromPipeline = $false)]
    [System.String]
    $bomFilePath,

    [Parameter(Mandatory = $True, Position = 0, ValueFromPipeline = $false)]
    [System.String]
    $OutputFilePath
)

& (".\modules\logger.ps1") -InputString "Vea Import File Path:`t`t$($OutputFilePath)"


$VeaFile = Import-Csv $VeaTempFilePath -Delimiter '|'
$bomFile = Import-Csv $bomFilePath -Header "id", "ItDescription", "EnDescription" -Delimiter '|'

$rowsNumber = $($VeaFile | measure-object).count
$rowsExecutedCounter = 1

$VeaFile | ForEach-Object {
    $completedPercentage = [math]::round($rowsExecutedCounter / $rowsNumber * 100, 0)
    Write-Progress -Activity "Merging Bom" -Status "$rowsExecutedCounter/$rowsNumber ($completedPercentage%) - Current row: $($_."New name (blank will not rename)")" -PercentComplete $completedPercentage

    foreach ($row in $bomFile) {
        if ($row.id -eq "$($_."New name (blank will not rename)")") {
            $_."CADMetadata/Titolo" = $row.ItDescription
            $_."CADMetadata/Title" = $row.EnDescription
            break
        }
    }

    $rowsExecutedCounter++

    $_
} | Export-Csv $OutputFilePath -NoTypeInformation -UseQuotes Never -Delimiter ';' -Encoding "windows-1252"
