param(
    [Parameter(Mandatory = $True, Position = 0, ValueFromPipeline = $false)]
    [System.String]
    $InputString,

    [Parameter(Mandatory = $False, Position = 1, ValueFromPipeline = $false)]
    [System.String]
    [ValidateSet('medium', 'high')]
    $Level
)

switch ($Level) {
    'high' {
        $ForegroundColor = "darkred"
        $BackgroundColor = "white"
        break
    }
    'medium' {
        $ForegroundColor = "darkgreen"
        $BackgroundColor = "white"
        break
    }
    default {
        $ForegroundColor = "green"
        $BackgroundColor = "black"
    }
}
        
Write-Host "$($InputString)`n" -ForegroundColor $ForegroundColor -BackgroundColor $BackgroundColor