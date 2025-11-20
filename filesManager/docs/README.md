**Prerequisites:**
- Run [packagesSetup.ps1](../packagesSetup.ps1) on powershell as admin (right click on powershell icon and run as admin)

**For devs, run ALSO this:**
- Run [dev/packagesSetup.ps1](../dev/packagesSetup.ps1) on powershell as admin (right click on powershell icon and run as admin)


# USAGE EXAMPLE

Il seguente comando funziona solo se non ci sono spazi nei percorsi:

```bash
.\index.ps1 .\test\Export.xls .\test\DistintaIT-EN.csv .\test\
```

# Troubleshooting

.\filesManager\src\index.ps1
cannot be loaded because running scripts is disabled on this system. For more information, see about_Execution_Policies
at https:/go.microsoft.com/fwlink/?LinkID=135170.

Works for current session only

```bash
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
```