# ==============================================================================
# In-Class Activity | Preparing for Lab 3
# ==============================================================================

# ------------------------------------------------------------------------------
# Part A | Review the PowerShell environment
# ------------------------------------------------------------------------------

# Question 5 | Display PowerShell version
$PSVersionTable.PSVersion
# Answer: Major version is 7 (or 5 depending on environment execution host).

# Question 6 | Change location to Downloads directory
Set-Location -Path "C:\Users\student\Downloads"

# Question 7 | List extracted evidence files in Downloads and count them
Get-ChildItem -Path ".\Lab_Files_PS"
(Get-ChildItem -Path ".\Lab_Files_PS" -File).Count

# Question 8 | Test cmdlet case sensitivity
Get-Location
get-location
# Answer: PowerShell cmdlet names are NOT case-sensitive. Both cmdlets perform identically.


# ------------------------------------------------------------------------------
# Part B | Create the evidence folders
# ------------------------------------------------------------------------------

# Question 9 | Create PowerShell_Lab on Desktop
$LabPath = "C:\Users\student\Desktop\PowerShell_Lab"
New-Item -Path $LabPath -ItemType Directory -Force

# Question 10 | Create 6 subfolders: Documents, Downloads, Pictures, Temps, Backup, Output
$Subfolders = @("Documents", "Downloads", "Pictures", "Temps", "Backup", "Output")
foreach ($folder in $Subfolders) {
    New-Item -Path "$LabPath\$folder" -ItemType Directory -Force
}

# Question 11 | List and count the subfolders
Set-Location -Path $LabPath
Get-ChildItem -Directory
(Get-ChildItem -Directory).Count


# ------------------------------------------------------------------------------
# Part C | Organize the sample files provided
# ------------------------------------------------------------------------------

# Question 12 | Move extracted sample evidence files into designated subfolders
$SourceDir = "C:\Users\student\Downloads\Lab_Files_PS"

# Move Documents evidence
Move-Item -Path "$SourceDir\finance.xlsx"      -Destination "$LabPath\Documents\" -ErrorAction SilentlyContinue
Move-Item -Path "$SourceDir\meeting_notes.txt" -Destination "$LabPath\Documents\" -ErrorAction SilentlyContinue
Move-Item -Path "$SourceDir\policy.docx"       -Destination "$LabPath\Documents\" -ErrorAction SilentlyContinue
Move-Item -Path "$SourceDir\policy.txt"        -Destination "$LabPath\Documents\" -ErrorAction SilentlyContinue

# Move Downloads evidence
Move-Item -Path "$SourceDir\invoice.pdf"          -Destination "$LabPath\Downloads\" -ErrorAction SilentlyContinue
Move-Item -Path "$SourceDir\setup.exe"            -Destination "$LabPath\Downloads\" -ErrorAction SilentlyContinue
Move-Item -Path "$SourceDir\suspicious_link.url"  -Destination "$LabPath\Downloads\" -ErrorAction SilentlyContinue
Move-Item -Path "$SourceDir\NetworkConnections.csv"   -Destination "$LabPath\Downloads\" -ErrorAction SilentlyContinue
Move-Item -Path "$SourceDir\Network Connections.csv" -Destination "$LabPath\Downloads\" -ErrorAction SilentlyContinue

# Move Pictures evidence
Move-Item -Path "$SourceDir\banner.jpg"  -Destination "$LabPath\Pictures\" -ErrorAction SilentlyContinue
Move-Item -Path "$SourceDir\diagram.png" -Destination "$LabPath\Pictures\" -ErrorAction SilentlyContinue

# Move Temps evidence
Move-Item -Path "$SourceDir\payload1.tmp" -Destination "$LabPath\Temps\" -ErrorAction SilentlyContinue
Move-Item -Path "$SourceDir\payload2.tmp" -Destination "$LabPath\Temps\" -ErrorAction SilentlyContinue

# Move Backup evidence
Move-Item -Path "$SourceDir\policy_backup.docx" -Destination "$LabPath\Backup\" -ErrorAction SilentlyContinue
Move-Item -Path "$SourceDir\policy_backup.txt"  -Destination "$LabPath\Backup\" -ErrorAction SilentlyContinue

# Note: Output folder remains empty for lab-generated reports.


# ------------------------------------------------------------------------------
# Part D | Verify your dataset
# ------------------------------------------------------------------------------

# Question 13 | Show all files within PowerShell_Lab and its subfolders
Set-Location -Path $LabPath
Get-ChildItem -Recurse -File

# Question 14 | Count total files and verify plain-text copies / network CSV
$TotalFiles = (Get-ChildItem -Recurse -File).Count
Write-Host "Total Evidence Files Count: $TotalFiles"
Get-ChildItem -Recurse -File | Where-Object { $_.Name -match "policy.*\.txt|Network.*\.csv" }

# Question 15 | Confirm presence of DOCX and plain-text TXT policy files
Test-Path -Path ".\Documents\policy.docx"
Test-Path -Path ".\Backup\policy_backup.docx"
Test-Path -Path ".\Documents\policy.txt"
Test-Path -Path ".\Backup\policy_backup.txt"

# Question 16 | Confirm NetworkConnections.csv existence and preview text header
$NetCsv = Get-ChildItem -Path ".\Downloads" -Filter "*Network*.csv" -ErrorAction SilentlyContinue
if ($NetCsv) {
    Write-Host "NetworkConnections CSV Found: $($NetCsv.FullName)"
    Get-Content -Path $NetCsv.FullName -Head 5
} else {
    Write-Host "NetworkConnections.csv is missing from Downloads."
}


# ------------------------------------------------------------------------------
# Part E | Save and prepare for take-home Lab 3
# ------------------------------------------------------------------------------
# Question 17 | Completed setup verification. Do not re-run Move-Item commands.
Write-Host "Dataset preparation complete and verified in $LabPath" -ForegroundColor Green