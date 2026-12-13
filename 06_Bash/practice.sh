# Make sure you are in ~/Downloads before running
cd ~/Downloads
# unzip bash_practical_lab_package.zip -d bash_practical_labs
cd bash_practical_labs

# Searching Logs
cat auth.log
grep Failed auth.log
grep Failed auth.log | wc -l

# Collecting a System Snapshot
echo "System Triage Report" > report.txt
date >> report.txt
uname -a >> report.txt
df -h >> report.txt
ps aux >> report.txt
who >> report.txt

# Investigating and Organizing Files
cd practice_files
ls
grep -l "keyword" *
cat file0.txt
ls -lt

# Building and Running the Triage Script
cd ..
ls
cat triage_starter.sh
chmod +x triage_starter.sh
ls -l triage_starter.sh

# Run the script in the terminal, then save its output to Week14_report.txt
./triage_starter.sh
./triage_starter.sh > Week14_report.txt
cat Week14_report.txt