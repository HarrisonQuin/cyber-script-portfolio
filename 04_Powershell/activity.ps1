#PowerShell Activity
#Set the Location
Set-Location 04_PowerShell #Location can be changed as a working directory

#Want to write Hello! PowerShell!
Write-Output "Hello, PowerShell!"
Get-Date

$computer = $env:COMPUTERNAME
$checkedAt = Get-Date
Write-Output "This script was run on $computer at $checkedAt"

Get-Process | Where-Object{$_.CPU -gt 10} | Select-Object ProcessName, Id, CPU
Get-Process | -property ProcessName, Id, CPU | Export-Csv -Path .\processes.csv -No