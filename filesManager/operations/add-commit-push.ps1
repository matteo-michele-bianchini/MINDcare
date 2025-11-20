param(
    [Parameter(Mandatory = $False, Position = 0, ValueFromPipeline = $false)]
    [System.String]
    $commitMessage
)

$currentLocation = $pwd.path

Set-Location "$($PSScriptRoot)\..\src"

$message = $commitMessage ? $commitMessage : 'auto push'

$failedTestsCount = $(Invoke-Pester -Path "$($PSScriptRoot)\..\test\*" -PassThru).FailedCount

If ($failedTestsCount -ne 0) {
    throw "Tests are not passing"
}

Set-Location "$($PSScriptRoot)\..\.."


git add .
git commit -m $message
git push

Set-Location $currentLocation
