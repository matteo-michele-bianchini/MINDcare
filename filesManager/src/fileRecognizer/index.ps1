& (".\modules\logger.ps1") -InputString "Files recognition" "medium"


$numOfArgs = $args.Length

$output = [pscustomobject]@{
    veaExportFilePath = $null
    bomFilePath       = $null
    diagramsTitlesIT  = $null
    diagramsTitlesEN  = $null
}

for ($i = 0; $i -lt $numOfArgs; $i++) {
    $currentArg = $args[$i]

    switch -regex ($currentArg) {
        '\s' {
            throw "File with whitespace not allowed: $($currentArg)"
        }
        '(Export)(.+|)(.xls)' {
            $output.veaExportFilePath = $currentArg
            break
        }
        '(distinta)(.+|)(.csv)' {
            $output.bomFilePath = $currentArg
            break
        }
        '(TitlesIT)(.+|)(.csv)' {
            $output.diagramsTitlesIT = $currentArg
            break
        }
        '(TitlesEN)(.+|)(.csv)' {
            $output.diagramsTitlesEN = $currentArg
            break
        }
        default {
            Write-Warning "
                            Files not recognized. Expected filenames regex match are:
                            (Export)(.+|)(.xls)
                            (distinta)(.+|)(.csv)
                            (TitlesIT)(.+|)(.csv)
                            (TitlesEN)(.+|)(.csv)
                        "
            throw "File not recognized: $($currentArg)"
        }
    }

    & ("..\src\modules\logger.ps1") -InputString "File recognized:`t`t$currentArg" 
}

$output