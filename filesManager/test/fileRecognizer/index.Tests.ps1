# bomFilePath
# veaExportFilePath
Describe "fileRecognizer success cases" -ForEach @(
    @{ bomFilePath = '.\test\distinta.csv'; veaExportFilePath = '..\test\mock\mergeBom\Export.xls' }
    @{ bomFilePath = '.\test\distinta4079.csv'; veaExportFilePath = '..\test\mock\mergeBom\Export4079.xls' }
    @{ bomFilePath = '.\test\4079distinta.csv'; veaExportFilePath = '..\test\mock\mergeBom\4079Export.xls' }
) {
    Context "Finds bomFilePath and veaExportFilePath" {
        It "with valid names" {

            $output = & ("$PSScriptRoot\..\..\src\fileRecognizer\index.ps1")  $bomFilePath $veaExportFilePath
        
            $output.bomFilePath | Should -Be $bomFilePath
            $output.veaExportFilePath | Should -Be $veaExportFilePath
        }
    }
}

Describe "fileRecognizer error cases" -ForEach @(
    @{ notRecongnizedFilePath = '.\test\not_recognized.txt'; }
) {
    Context "throw error" {
        It "when not recognizing" {
            { & ("$PSScriptRoot\..\..\src\fileRecognizer\index.ps1")  $notRecongnizedFilePath } | Should -Throw
            { & ("$PSScriptRoot\..\..\src\fileRecognizer\index.ps1")  $notRecongnizedFilePath } | Should -Throw -ExpectedMessage "File not recognized: $($notRecongnizedFilePath)"
        }
    }
}

Context "throw error" {
    It "when there is whitespace in path" {
        $whitespaceFilePath = '.\test\whitespace path.txt'
        { & ("$PSScriptRoot\..\..\src\fileRecognizer\index.ps1") $whitespaceFilePath } | Should -Throw
        { & ("$PSScriptRoot\..\..\src\fileRecognizer\index.ps1") $whitespaceFilePath } | Should -Throw -ExpectedMessage "File with whitespace not allowed: $($whitespaceFilePath)"
    }
}

Describe "fileRecognizer success cases" -ForEach @(
    @{ diagramsTitlesIT = '.\test\eTitlesIT.csv'; diagramsTitlesEN = '.\test\eTitlesEN.csv' }
    @{ diagramsTitlesIT = '.\test\eTitlesIT4079.csv'; diagramsTitlesEN = '.\test\eTitlesEN4079.csv' }
    @{ diagramsTitlesIT = '.\test\4079eTitlesIT.csv'; diagramsTitlesEN = '.\test\4079eTitlesEN.csv' }
    @{ diagramsTitlesIT = '.\test\4079etitlesIT.csv'; diagramsTitlesEN = '.\test\4079etitlesEN.csv' }
) {
    Context "Finds Electric Tables Title" {
        It "with valid names" {
            $output = & ("$PSScriptRoot\..\..\src\fileRecognizer\index.ps1")  $diagramsTitlesIT $diagramsTitlesEN
        
            $output.diagramsTitlesIT | Should -Be $diagramsTitlesIT
            $output.diagramsTitlesEN | Should -Be $diagramsTitlesEN
        }
    }
}