param(
    [Parameter(Mandatory = $True, Position = 0, ValueFromPipeline = $false)]
    [System.String]
    $InputFilePath,

    [Parameter(Mandatory = $True, Position = 1, ValueFromPipeline = $false)]
    [System.String]
    $OutputFilePath
)

& (".\modules\logger.ps1") -InputString "Converting to csv format:`t$($InputFilePath)"

$E = New-Object -ComObject Excel.Application
$E.Visible = $false
$E.DisplayAlerts = $false
$wb = $E.Workbooks.Open($InputFilePath)

$wb.Worksheets[1].SaveAs($OutputFilePath, 62)

$E.Quit()