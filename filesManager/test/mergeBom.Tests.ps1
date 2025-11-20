Describe "Bom Merge"  {
    BeforeAll { $outputFilePath = '..\test\mock\mergeBom\Import.csv' }

    Context "Check values" -ForEach @(
        @{ name = 'A0017203 [Default]'; newName = 'A0017203'; titolo = 'TUBO FORMAT 140X080 H1336,5'; title = 'BAG FORMING TUBE'  }
        @{ name = 'AA014311-3 [MOTORE RUOTATO 90�]' ; newName = 'AA014311-3'; titolo = 'ALT TR POST MOT ROCKWELL'; title = 'ALTERNATE' }
        @{ name = 'P0057208_H35,5 [DEFAULT]' ; newName = 'P0057208'; titolo = 'MOLLA COMPRESSIONE'; title = 'SPRING' }
    ) {
        It "Correctly merge bom and handle comma ," {

            if (Test-Path $outputFilePath) {
                Remove-Item $outputFilePath -verbose
            } 
            
            & (".\modules\mergeBom.ps1") -VeaTempFilePath '..\test\mock\mergeBom\Temp.csv' -bomFilePath '..\test\mock\mergeBom\DistintaIT-EN.csv' -OutputFilePath $outputFilePath
            
            $outputFile = Import-Csv $outputFilePath -Delimiter ';' 


            $formingTubeObject = $outputFile | Where-Object { $_."New name (blank will not rename)" -eq $newName } | Select-Object -First 1
            $formingTubeObject.'Name' | Should -Be $name 
            $formingTubeObject.'CADMetadata/Titolo' | Should -Be $titolo
            $formingTubeObject.'CADMetadata/Title' | Should -Be $title

        }
    }

    Context "Bom Merge" {
        It "Rows number is correct" {
            $outputFile = Import-Csv $outputFilePath -Delimiter ';' 
            $rowsNumber = $($outputFile | measure-object).count
            $rowsNumber | Should -Be 3
        }
    }
}