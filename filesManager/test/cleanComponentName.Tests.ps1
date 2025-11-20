Describe "cleancleanComponentName" -ForEach @(
  @{ Name = '2.2.033 (ZB1)_8086600 CPX-AP-I-8DI-M8-3P [Default<A macchina>]'; Expected = '2.2.033 (ZB1)_8086600 CPX-AP-I-8DI-M8-3P' }
  @{ Name = 'A0008043-21 [Default]'; Expected = 'A0008043-21' }
  @{ Name = 'A0008043-21'; Expected = 'A0008043-21' }
  @{ Name = 'A0013408 [Default]'; Expected = 'A0013408' }
  @{ Name = 'A0013408'; Expected = 'A0013408' }
  @{ Name = 'A0014155-1 [APERTO]'; Expected = 'A0014155-1' }
  @{ Name = 'A0014155-1'; Expected = 'A0014155-1' }
  @{ Name = 'A0017131_MetalP [Default<A macchina>]'; Expected = 'A0017131' }
  @{ Name = 'A0017157 [Default]\!<<>>'; Expected = 'A0017157' }
  @{ Name = 'AA017078-4 [CIP SCOLLEGATO]'; Expected = 'AA017078-4' }
  @{ Name = 'AV017110-1 [Default]'; Expected = 'AV017110-1' }
  @{ Name = 'AV017110-2 [Default]'; Expected = 'AV017110-2' }
  @{ Name = 'AV017110-2_abc'; Expected = 'AV017110-2' }
  @{ Name = 'FTO4059 [Default]'; Expected = 'FTO4059' }
  @{ Name = 'G0002290 [Default]'; Expected = 'G0002290' }
  @{ Name = 'GL15031M4059-18 [Default]'; Expected = 'GL15031M4059-18' }
  @{ Name = 'GL15031M4059-18 [DEFAULT]'; Expected = 'GL15031M4059-18' }
  @{ Name = 'L0028552_NX [Default<A macchina>]'; Expected = 'L0028552' }
  @{ Name = 'L0030222 [Default<A macchina>]'; Expected = 'L0030222' }
  @{ Name = 'P0002693_OLD [Default<A macchina>]'; Expected = 'P0002693' }
  @{ Name = 'P0017125 [Default<A macchina>]'; Expected = 'P0017125' }
  @{ Name = 'Pompa soffietto [Default<A macchina>]'; Expected = 'Pompa soffietto' }
  @{ Name = 'PRT_0008049 [Default<A macchina>]'; Expected = 'PRT_0008049' }
  @{ Name = 'PRT_0015299 [Default<A macchina>]'; Expected = 'PRT_0015299' }
  @{ Name = 'R0003359 [Default<A macchina>]'; Expected = 'R0003359' }
  @{ Name = 'R0003465-L280 [Default<Saldato>]'; Expected = 'R0003465' }
  @{ Name = 'R0003512_NX [Default<A macchina>]'; Expected = 'R0003512' }
  @{ Name = 'R0031674 [Senza dado di fissaggio<A macchina>]'; Expected = 'R0031674' }
  @{ Name = 'R0031883 L1100 [Default<A macchina>]'; Expected = 'R0031883' }
  @{ Name = 'S0051450 [Default<A macchina>]'; Expected = 'S0051450' }
  @{ Name = 'S0003759_NX [Default<A macchina>]'; Expected = 'S0003759' }
  @{ Name = 'trim '; Expected = 'trim' }
  @{ Name = 'part\\<<>>//'; Expected = 'part' }
  @{ Name = 'nothing to clean here'; Expected = 'nothing to clean here' }
  @{ Name = 'Copia di P0123456'; Expected = 'P0123456' }
) {

  Context "Cleaning name" {
    It "Correctly clean name" {
      & ("$PSScriptRoot\..\src\modules\cleanComponentName.ps1") -InputString $Name | Should -Be $Expected
    }

  }
}
