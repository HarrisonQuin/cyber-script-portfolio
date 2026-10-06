@echo off

cd %USERPROFILE%\Desktop

mkdir regex


move C:\Users\student\Downloads\animals.txt C:\Users\student\Desktop\regex
    

move C:\Users\student\Downloads\codes.txt C:\Users\student\Desktop\regex
      

move C:\Users\student\Downloads\jokes.txt C:\Users\student\Desktop\regex
       

dir C:\Users\student\Desktop\regex


type C:\Users\student\Desktop\regex\animals.txt

type C:\Users\student\Desktop\regex\codes.txt

type C:\Users\student\Desktop\regex\jokes.txt

findstr /r "^cat" C:\Users\student\Desktop\regex\animals.txt


findstr /r "dog$" C:\Users\student\Desktop\regex\animals.txt


findstr /r "cat$" C:\Users\student\Desktop\regex\animals.txt

findstr /r "[0-9]" C:\Users\student\Desktop\regex\codes.txt

findstr /r "^[abcd]" C:\Users\student\Desktop\regex\codes.txt

findstr /r "000$" C:\Users\student\Desktop\regex\codes.txt


findstr /r "[0-9][0-9][0-9]" C:\Users\student\Desktop\regex\codes.txt

cd regex

findstr /r "\<dog\> \<cat\>" jokes.txt


findstr /r "\<ha\> + " jokes.txt

findstr /r "ing$" jokes.txt