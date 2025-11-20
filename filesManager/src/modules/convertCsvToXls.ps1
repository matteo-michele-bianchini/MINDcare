param(
    [Parameter(Mandatory = $True, Position = 0, ValueFromPipeline = $false)]
    [System.String]
    $InputFilePath,

    [Parameter(Mandatory = $True, Position = 1, ValueFromPipeline = $false)]
    [System.String]
    $OutputFilePath
)

$xl = new-object -comobject excel.application
$xl.visible = $false

$Workbook = $xl.workbooks.open($InputFilePath)
$Workbook.SaveAs($OutputFilePath, 56)

$xl.Quit()