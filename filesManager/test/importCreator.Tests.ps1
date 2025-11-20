BeforeAll {
    $outputPath = $(resolve-path '..\test\mock\importCreator\filesManagerOutput').Path
    $tempPath = $(resolve-path '..\test\mock\importCreator\filesManagerTemp').Path

    Remove-Item -Recurse -ErrorAction Ignore  $outputPath
    New-Item -ItemType Directory -Force -Path $outputPath | Out-Null

    Remove-Item -Recurse -ErrorAction Ignore  $tempPath
    New-Item -ItemType Directory -Force -Path $tempPath | Out-Null

    & (".\importCreator\index.ps1") '..\test\mock\importCreator\Export.xls' '..\test\mock\importCreator\distinta.csv' $outputPath $tempPath
    
    $xlsImportPath = "$($outputPath)\Import.xls"
    $csvImportPath = "$($outputPath)\Import.csv"

    & (".\modules\convertXlsToCsv.ps1") $xlsImportPath $csvImportPath
    
    
    $csvImportFile = Import-Csv $csvImportPath
}

Context "importCreator" {
    It "match rows number" {
        $rowsNumber = $($csvImportFile | measure-object).count
        $rowsNumber | Should -Be 100
    }
}

Describe "match values" -ForEach @(
    @{ level = '0'; name = 'GL02021M4079-21 [Default]'; newName = 'GL02021M4079-21'; docNumber = 'GL02021M4079-21'; titolo = ''; title = '' }
    @{ level = '1'; name = 'FTO4079 [Default]'; newName = 'FTO4079'; docNumber = 'FTO4079'; titolo = 'VAR ROASTAR PLC'; title = 'BAG SIZE CHANGE PART GROUP' }
    @{ level = '2'; name = 'AA014311-3 [MOTORE RUOTATO 90°]'; newName = 'AA014311-3'; docNumber = 'AA014311-3'; titolo = 'ALT TR POST MOT ROCKWELL'; title = 'ALTERNATE' }
    @{ level = '1'; name = 'P0057208_H35,5 [DEFAULT]'; newName = 'P0057208'; docNumber = 'P0057208'; titolo = 'MOLLA COMPRESSIONE'; title = 'SPRING' }
) {
    Context "matchValues" {
        It "matchValues" {
            $foundObject = $csvImportFile | Where-Object { $_."New name (blank will not rename)" -eq $newName } | Select-Object -First 1
            $foundObject.'Name' | Should -Be $name
            $foundObject.'Level' | Should -Be $level
            $foundObject.'CADMetadata/Numero documento' | Should -Be $docNumber
            $foundObject.'CADMetadata/Titolo' | Should -Be $titolo
            $foundObject.'CADMetadata/Title' | Should -Be $title
        }
    }
}

