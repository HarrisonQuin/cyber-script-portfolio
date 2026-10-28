#This is an inclass activity

#Question 5
$PSVersionTable.PSVersion #Major 7, Minor 6, Patch 6

#Questio 6
Set-Location  C:\Users\student\downloads #Location can be changed as a working directory

Expand-Archive -Path "C:\Users\student\downloads" -DestinationPath "C:\Users\student\downloads

#Question 7
$relativeZipPath = "$PSScriptRoot\04_PowerShell\Lab_Files_PS.zip"
$zipFile = (Get-Item $relativeZipPath).FullName

$extractTo = "C:\Users\student\downloads"
Expand-Archive -Path $zipFile -DestinationPath $extractTo -Force

#Question 8: Not Case Sensitive

#Question 9: Create a Folder

NEW-ITEM -Path "C:\Users\student\Desktop" -Name "PowerShell" -ItemType Directory

New-Item -Path "C:\Users\student\Desktop\PowerShell\Documents" -ItemType Directory
New-Item -Path "C:\Users\student\Desktop\PowerShell\Downloads" -ItemType Directory
New-Item -Path "C:\Users\student\Desktop\PowerShell\Backup" -ItemType Directory

#Question 11
Set-Location "C:\Users\student\Desktop\PowerShell"
Get-ChildItem
(Get-ChildItem).Count

#Question 12

#$DownloadFiles = "C:\Users\student\Desktop\PowerShell\Downloads"
#$DestinationFolder = "C:\Users\student\Desktop\PowerShell"
#Move-Item -Path $DownloadFiles -Destination $DestinationFolder

Move-Item -Path "C:\Users\student\Downloads\Lab_Files_PS\finance.xlsx" -Destination "C:\Users\student\Desktop\PowerShell\Documents"
Move-Item -Path "C:\Users\student\Downloads\Lab_Files_PS\meeting_notes.txt" -Destination "C:\Users\student\Desktop\PowerShell\Documents"
Move-Item -Path "C:\Users\student\Downloads\Lab_Files_PS\policy.docx" -Destination "C:\Users\student\Desktop\PowerShell\Documents"

Move-Item -Path "C:\Users\student\Downloads\Lab_Files_PS\invoice.pdf" -Destination "C:\Users\student\Desktop\PowerShell\Downloads"
Move-Item -Path "C:\Users\student\Downloads\Lab_Files_PS\setup.exe" -Destination "C:\Users\student\Desktop\PowerShell\Downloads"
Move-Item -Path "C:\Users\student\Downloads\Lab_Files_PS\suspicious_link.url" -Destination "C:\Users\student\Desktop\PowerShell\Downloads"
Move-Item -Path "C:\Users\student\Downloads\Lab_Files_PS\NetworkConnections.csv" -Destination "C:\Users\student\Desktop\PowerShell\Downloads"

Move-Item -Path "C:\Users\student\Downloads\Lab_Files_PS\backup1.zip" -Destination "C:\Users\student\Desktop\PowerShell\Backup"

Move-Item -Path "C:\Users\student\Downloads\Lab_Files_PS\backup2.zip" -Destination "C:\Users\student\Desktop\PowerShell\Pictures"
Move-Item -Path "C:\Users\student\Downloads\Lab_Files_PS\backup3.zip" -Destination "C:\Users\student\Desktop\PowerShell\Pictures"

Move-Item -Path "C:\Users\student\Downloads\Lab_Files_PS\backup4.zip" -Destination "C:\Users\student\Desktop\PowerShell\Temps"
Move-Item -Path "C:\Users\student\Downloads\Lab_Files_PS\backup5.zip" -Destination "C:\Users\student\Desktop\PowerShell\Temps"

Move-Item -Path "C:\Users\student\Downloads\Lab_Files_PS\backup6.zip" -Destination "C:\Users\student\Desktop\PowerShell\Output"