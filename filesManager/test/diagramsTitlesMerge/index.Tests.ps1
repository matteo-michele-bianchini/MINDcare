BeforeAll {
    $outputFilePath = '..\test\mock\diagramsTitlesMerge\filesManagerOutput\titoli.csv'

    if (Test-Path $outputFilePath) {
        Remove-Item $outputFilePath -verbose
    }

    
    & ("..\src\diagramsTitlesMerge\index.ps1") '..\test\mock\diagramsTitlesMerge\TitlesIT.csv' '..\test\mock\diagramsTitlesMerge\TitlesEN.csv' $outputFilePath
    
    
    $csvImportFile = Import-Csv $outputFilePath -Delimiter '|' -Header 'id', 'ITtitle', 'ENTitle'

}


Describe "match values" -ForEach @(
    @{ id = '+Q/200'; ITtitle = 'Lista degli elementi funzionali:+Q-+<>+Q-B3380'; ENtitle = 'Lista de medios de explotación:+Q-+<>+Q-B3380';  }
    @{ id = '+Q/26'; ITtitle = 'BALLERINO'; ENtitle = 'DANZARIN'; }
    @{ id = '+Q/0A'; ITtitle = 'Sommario delle pagine:'; ENtitle = 'Índice de páginas:'; }
) {
    Context "matchValues" {
        It "matchValues" {

            $foundObject = $csvImportFile | Where-Object { $_."id" -eq $id } | Select-Object -First 1
            $foundObject.'ITtitle' | Should -Be $ITtitle
            $foundObject.'ENtitle' | Should -Be $ENtitle

        } 
    }
}
