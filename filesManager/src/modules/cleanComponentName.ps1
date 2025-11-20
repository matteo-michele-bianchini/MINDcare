param(
    [Parameter(Mandatory = $True, Position = 0, ValueFromPipeline = $false)]
    [System.String]
    $InputString
)

$toBeRemovedRegexs = @(
    '\[(.*?)\]',
    '[<]*[>]*[/]*[\\]*',
    '[ ]+$',
    '(Copia di )'
)

Foreach ($regex in $toBeRemovedRegexs) {
    $InputString = $InputString -replace $regex, ''
}

$toBeKeptRegexs = @(
    '^(AA|AR|AV)\d{6}-\d+', 
    '^[GA]\d{7}-\d+', 
    '^[AGLPRS]\d{7}', 
    '^(MA)\d{6}', 
    '^(FTO)\d{4}'
)

Foreach ($regex in $toBeKeptRegexs) {
    $regexMatches = $InputString -match $regex

    if ($regexMatches) {
        $InputString = $matches[0]
        break
    }
}

$InputString
