# Bash Scripting and Log Triage

This folder practices Bash commands and basic security triage on a Linux-style command line. The exercises search authentication logs, inspect files and system information, and save a system triage report.

## Files

- `practice.sh` records the commands used in the lab: searching `auth.log`, collecting system details, inspecting `practice_files`, and running the triage script.
- `triage_starter.sh` prints the date, disk usage, logged-in users, kernel information, and up to ten recent failed-password entries from `auth.log`.
- `auth.log` and the files in `practice_files/` are sample input for the exercises.
- `report.txt`, `Week14_report.txt`, `report_vscode.txt`, and the dated report are saved report outputs from the exercises.

Run the scripts in Bash from this folder or an environment with the expected input files in the current directory. For example, use `bash triage_starter.sh`; redirect output to a file with `bash triage_starter.sh > Week14_report.txt`.

## Use of AI

Little AI was used in the creation of the Bash lab. VS Code autofill/helping tools and Grammarly were used to support the work and rephrase or format the Analysis Report. GeeksforGeeks.com was also used as a resource. AI assistance was used to draft and format this README.
