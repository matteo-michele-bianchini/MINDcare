param(
    [Parameter(Mandatory = $True, Position = 0, ValueFromPipeline = $false)]
    [System.String]
    $InputFilePath,

    [Parameter(Mandatory = $True, Position = 0, ValueFromPipeline = $false)]
    [System.String]
    $OutputFilePath
)

& (".\modules\logger.ps1") -InputString "Converting to csv format:`t$($InputFilePath)"

Import-Excel -Path $InputFilePath -WorksheetName * -Raw | Export-Csv $OutputFilePath -NoTypeInformation -UseQuotes Never -Delimiter ';'
