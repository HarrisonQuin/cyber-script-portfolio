Quintin, Harrison
@echo off

cd %USERPROFILE%\Desktop

mkdir regex


move C:\Users\student\Downloads\animals.txt C:\Users\student\Desktop\regex
        1 file(s) moved.

move C:\Users\student\Downloads\codes.txt C:\Users\student\Desktop\regex
        1 file(s) moved.

move C:\Users\student\Downloads\jokes.txt C:\Users\student\Desktop\regex
        1 file(s) moved.

dir C:\Users\student\Desktop\regex
 Volume in drive C is Windows
 Volume Serial Number is 1C9E-0F09

 Directory of C:\Users\student\Desktop\regex

09/29/2026  07:28 PM    <DIR>          .
09/29/2026  07:25 PM    <DIR>          ..
09/29/2026  07:27 PM               701 animals.txt
09/29/2026  07:27 PM               269 codes.txt
09/29/2026  07:27 PM               227 jokes.txt
               3 File(s)          1,197 bytes
               2 Dir(s)   6,187,720,704 bytes free

type C:\Users\student\Desktop\regex\animals.txt

type C:\Users\student\Desktop\regex\codes.txt

type C:\Users\student\Desktop\regex\jokes.txt

 findstr /r "^cat" C:\Users\student\Desktop\regex\animals.txt
cat

 findstr /r "dog$" C:\Users\student\Desktop\regex\animals.txt


 findstr /r "cat$" C:\Users\student\Desktop\regex\animals.txt

findstr /r "[0-9]" C:\Users\student\Desktop\regex\codes.txt

findstr /r "^[abcd]" C:\Users\student\Desktop\regex\codes.txt

findstr /r "000$" C:\Users\student\Desktop\regex\codes.txt
wolf000


findstr /r "[0-9][0-9][0-9]" C:\Users\student\Desktop\regex\codes.txt

cd regex

findstr /r "\<dog\> \<cat\>" jokes.txt


findstr /r "\<ha\> + " jokes.txt

findstr /r "ing$" jokes.txt