<# 

USAGE EXAMPLE 
.\electroPneumaticalDiagramsTitleMerge.ps1 .\test\workingPath with space\4037-TIT-IT.csv .\test\workingPath with space\4037-TIT-EN.csv .\test\

#>

param(
    [Parameter(Mandatory = $True, Position = 0, ValueFromPipeline = $false)]
    [System.String]
    $FilePath1,

    [Parameter(Mandatory = $True, Position = 1, ValueFromPipeline = $false)]
    [System.String]
    $FilePath2,

    [Parameter(Mandatory = $False, Position = 2, ValueFromPipeline = $false)]
    [System.String]
    $OutputFilePath
)

& (".\modules\logger.ps1") -InputString "Diagram Titles Creation" "medium"

$File1 = Get-Content $FilePath1 -Encoding windows-1252
$File2 = Get-Content $FilePath2 -Encoding windows-1252
$OutputFile = @()

if ($File1.count -ne $File2.count) {
    Write-Warning "FILES LINES NUMBER DO NOT MATCH!`n`nPress any key to continue..."
    $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
    Exit
}

For ($a = 0; $a -lt $File1.count; $a++) {
    $secondFileCurrentSubline = $File2[$a] -replace '.*(?=\|)', ''

    $OutputFile += $File1[$a].trim() + $secondFileCurrentSubline.trim()
}

$OutputFile | Out-File -Encoding "UTF-8" $OutputFilePath
