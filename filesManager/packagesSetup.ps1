
$powerShellVersion = $(Get-Variable PSVersionTable -ValueOnly).PSVersion

If ($powerShellVersion.Major -le 6) {
  throw "Your powershell version is $($powerShellVersion). Please install powershell version 7 o higher. https://github.com/PowerShell/PowerShell/releases/download/v7.2.5/PowerShell-7.2.5-win-x86.msi"
}

Install-Module -Name ImportExcel
Install-Module -Name JoinModule
