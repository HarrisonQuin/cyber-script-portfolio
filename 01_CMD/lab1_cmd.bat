@echo

:: Navigate to Desktop, create folder, and enter it
cd /d "C:\Users\zambo\Desktop"
mkdir cmd_lab
cd cmd_lab

:: Display help page for the DIR command (listing directory contents)
help 
dir /?

:: Reads directory in terminal and in text file
dir
dir > inventory.txt

:: Create notes.txt with initial line, then append a second line without overwriting
echo This is the firstLine > notes.txt
echo Now this... is the secondLine >> notes.txt

:: Display contents of notes.txt using page-by-page output
more notes.txt

:: Create nwe folder inside base folder named 'backup' and copy notes.txt into it
mkdir backup
copy notes.txt backup\

:: Create new folder inside base folder named 'archive', move backup file into archive, and rename it
mkdir archive
move backup\notes.txt archive\
ren archive\notes.txt notes_day1.txt

:: Search original notes.txt for a specific word, ignoring case
findstr /i "this" notes.txt

:: Create a temporary file, delete it, and remove the empty extra folder entirely
echo temporary content > temp.txt
del temp.txt
rmdir backup

:: Update inventory.txt to show new final folder contents. Using the > means we override it instead of appending
dir > inventory.txt

:: Append final sentence to notes.txt describing what was learned
echo In this lab I learned how to run CMD commands automatically via batch scripting which I had not done before. >> notes.txt

echo If you are reading this it didn't crash! Enjoy your new folder.
